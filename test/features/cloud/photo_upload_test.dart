import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:shop_app/core/money/money.dart';
import 'package:shop_app/features/cloud/data/photo_store.dart';
import 'package:shop_app/features/cloud/domain/cloud.dart';
import 'package:shop_app/features/items/domain/item.dart';

import '../../helpers/fakes.dart';

class FakeStore implements PhotoStore {
  final uploaded = <String>[];
  final deleted = <String>[];
  bool offline = false;

  @override
  Future<ItemPhoto> upload(String shopId, Uint8List jpeg) async {
    if (offline) throw const SocketException('no internet');
    final path = '$shopId/${uploaded.length + 1}.jpg';
    uploaded.add(path);
    return ItemPhoto(url: 'https://cdn.example/$path', path: path);
  }

  @override
  Future<void> delete(String path) async => deleted.add(path);
}

void main() {
  late Directory dir;
  late FakeItems items;
  late FakeStore store;
  late PhotoUploader uploader;
  CloudLink? link = const CloudLink(
    shopId: 'shop-1',
    shopName: 'Sadiya Fashion',
    deviceId: 'd',
    series: 'A',
  );

  setUp(() {
    dir = Directory.systemTemp.createTempSync('photos');
    items = FakeItems();
    store = FakeStore();
    uploader = PhotoUploader(items, store, () async => link);
  });
  tearDown(() => dir.deleteSync(recursive: true));

  String photo(String name) {
    final f = File('${dir.path}/$name.jpg')
      ..writeAsBytesSync(img.encodeJpg(img.Image(width: 8, height: 8)));
    return f.path;
  }

  test('waiting photos go up in order and become the item photos', () async {
    final kurti = await items.save(
      Item(
        name: 'Kurti',
        salePrice: const Money.rupees(899),
        photos: const [
          ItemPhoto(url: 'https://cdn.example/old.jpg', path: 'shop-1/old.jpg'),
        ],
        pendingPhotos: [photo('a'), photo('b')],
      ),
    );
    await uploader.uploadPending();
    final after = (await items.byId(kurti.id!))!;
    expect(after.pendingPhotos, isEmpty);
    expect(
      [for (final p in after.photos) p.path],
      [
        'shop-1/old.jpg', // the cover stays first
        'shop-1/1.jpg',
        'shop-1/2.jpg',
      ],
    );
  });

  test('offline: photos stay waiting, nothing is lost', () async {
    store.offline = true;
    final kurti = await items.save(
      Item(
        name: 'Kurti',
        salePrice: const Money.rupees(899),
        pendingPhotos: [photo('a')],
      ),
    );
    await expectLater(
      uploader.uploadPending(),
      throwsA(isA<SocketException>()),
    );
    expect((await items.byId(kurti.id!))!.pendingPhotos, hasLength(1));
    store.offline = false;
    await uploader.uploadPending();
    final after = (await items.byId(kurti.id!))!;
    expect(after.pendingPhotos, isEmpty);
    expect(after.photos, hasLength(1));
  });

  test('not in the cloud yet: nothing is sent', () async {
    link = null;
    await items.save(
      Item(
        name: 'Kurti',
        salePrice: const Money.rupees(899),
        pendingPhotos: [photo('a')],
      ),
    );
    await uploader.uploadPending();
    expect(store.uploaded, isEmpty);
    link = const CloudLink(
      shopId: 'shop-1',
      shopName: 'S',
      deviceId: 'd',
      series: 'A',
    );
  });

  test('photos are shrunk for the website', () {
    final big = img.encodeJpg(img.Image(width: 4000, height: 3000));
    final small = img.decodeJpg(shrinkPhoto(big)!)!;
    expect((small.width, small.height), (1600, 1200));
    expect(shrinkPhoto(Uint8List.fromList([1, 2, 3])), isNull);
  });

  test('photo list round-trips through its column', () {
    const photos = [ItemPhoto(url: 'https://x/a.jpg', path: 's/a.jpg')];
    expect(ItemPhoto.decodeList(ItemPhoto.encodeList(photos)), photos);
    expect(ItemPhoto.decodeList('nonsense'), isEmpty);
    expect(ItemPhoto.encodeList(const []), isNull);
  });
}
