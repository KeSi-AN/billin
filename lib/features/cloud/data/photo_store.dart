import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:shop_app/features/cloud/domain/cloud.dart';
import 'package:shop_app/features/items/domain/item.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Where product photos live in the cloud.
abstract interface class PhotoStore {
  /// Stores [jpeg] for [shopId]; returns its public link and path.
  Future<ItemPhoto> upload(String shopId, Uint8List jpeg);

  Future<void> delete(String path);
}

/// The public `item-photos` bucket in the shop's Supabase project (see
/// supabase/migrations/0003_item_photos.sql). Files go under the shop's id,
/// and only members of the shop may add or remove them.
class SupabasePhotoStore implements PhotoStore {
  const SupabasePhotoStore();

  static const bucket = 'item-photos';

  StorageFileApi get _files => Supabase.instance.client.storage.from(bucket);

  @override
  Future<ItemPhoto> upload(String shopId, Uint8List jpeg) async {
    final path = '$shopId/${_randomName()}.jpg';
    await _files.uploadBinary(
      path,
      jpeg,
      fileOptions: const FileOptions(
        contentType: 'image/jpeg',
        // Names are never reused, so browsers may keep them a year.
        cacheControl: '31536000',
      ),
    );
    return ItemPhoto(url: _files.getPublicUrl(path), path: path);
  }

  @override
  Future<void> delete(String path) async {
    await _files.remove([path]);
  }

  static String _randomName() {
    final r = Random.secure();
    return List.generate(
      16,
      (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }
}

/// Shrinks a photo for the shop's website: at most [maxSide] pixels on the
/// long side, JPEG at [quality] (about 150–300 KB, so the free 1 GB holds
/// thousands). `null` if it isn't a picture.
Uint8List? shrinkPhoto(
  Uint8List bytes, {
  int maxSide = 1600,
  int quality = 80,
}) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return null;
  final oriented = img.bakeOrientation(decoded);
  final long = max(oriented.width, oriented.height);
  final scaled = long <= maxSide
      ? oriented
      : img.copyResize(
          oriented,
          width: oriented.width >= oriented.height ? maxSide : null,
          height: oriented.height > oriented.width ? maxSide : null,
          interpolation: img.Interpolation.average,
        );
  return img.encodeJpg(scaled, quality: quality);
}

/// Sends photos waiting on this phone to the cloud, item by item: each one
/// that goes up moves from the item's pending list to its photos (cover
/// order kept). One that fails stays pending and is tried again next time.
class PhotoUploader {
  PhotoUploader(this._items, this._store, this._link);

  final ItemRepository _items;
  final PhotoStore _store;
  final Future<CloudLink?> Function() _link;

  bool _running = false;

  Future<void> uploadPending() async {
    if (_running) return;
    final link = await _link();
    if (link == null) return;
    _running = true;
    try {
      final waiting = (await _items.watchAll().first).where(
        (i) => i.pendingPhotos.isNotEmpty,
      );
      for (final item in waiting) {
        await _uploadFor(item, link.shopId);
      }
    } finally {
      _running = false;
    }
  }

  Future<void> _uploadFor(Item item, String shopId) async {
    var current = item;
    for (final path in item.pendingPhotos) {
      final file = File(path);
      if (!file.existsSync()) {
        // Gone from the phone: nothing to send.
        current = current.copyWith(
          pendingPhotos: [...current.pendingPhotos]..remove(path),
        );
        await _items.save(current);
        continue;
      }
      final photo = await _store.upload(shopId, await file.readAsBytes());
      // Re-read: the item may have been edited meanwhile.
      final fresh = await _items.byId(item.id!) ?? current;
      current = fresh.copyWith(
        photos: [...fresh.photos, photo],
        pendingPhotos: [...fresh.pendingPhotos]..remove(path),
      );
      await _items.save(current);
    }
  }

  /// Removes a photo the user took off an item (best effort: a failure
  /// only leaves an unused file in storage).
  Future<void> delete(ItemPhoto photo) async {
    try {
      await _store.delete(photo.path);
    } on Object catch (e) {
      debugPrint('Photo delete failed: $e');
    }
  }
}
