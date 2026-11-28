import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:shop_app/features/items/domain/item.dart';
import 'package:shop_app/l10n/gen/app_localizations.dart';

/// The product's photos: the ones in the cloud (cover first), then the ones
/// waiting to upload from this phone, and a button to add more. Tap a photo
/// to make it the cover or remove it.
class PhotosEditor extends StatelessWidget {
  const PhotosEditor({
    required this.photos,
    required this.pending,
    required this.onAdd,
    required this.onRemove,
    required this.onRemovePending,
    required this.onMakeCover,
    super.key,
  });

  final List<ItemPhoto> photos;
  final List<String> pending;
  final VoidCallback onAdd;
  final ValueChanged<ItemPhoto> onRemove;
  final ValueChanged<String> onRemovePending;
  final ValueChanged<ItemPhoto> onMakeCover;

  Future<void> _actions(
    BuildContext context, {
    ItemPhoto? photo,
    String? local,
  }) async {
    final l10n = AppLocalizations.of(context);
    final cover = photo != null && photos.isNotEmpty && photos.first == photo;
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (photo != null && !cover)
              ListTile(
                key: const Key('makeCoverAction'),
                leading: const Icon(Icons.star_outline),
                title: Text(l10n.photoMakeCover),
                onTap: () => Navigator.pop(context, 'cover'),
              ),
            ListTile(
              key: const Key('removePhotoAction'),
              leading: const Icon(Icons.delete_outline),
              title: Text(l10n.itemPhotoRemove),
              onTap: () => Navigator.pop(context, 'remove'),
            ),
          ],
        ),
      ),
    );
    if (choice == 'cover' && photo != null) onMakeCover(photo);
    if (choice == 'remove') {
      if (photo != null) onRemove(photo);
      if (local != null) onRemovePending(local);
    }
  }

  Widget _tile({
    required Key key,
    required ImageProvider image,
    required VoidCallback onTap,
    String? badge,
  }) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: InkWell(
      key: key,
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image(
              image: image,
              width: 88,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 88,
                height: 110,
                color: Colors.black12,
                child: const Icon(Icons.image_not_supported_outlined),
              ),
            ),
          ),
          if (badge != null)
            Positioned(
              left: 4,
              bottom: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.photosTitle, style: text.titleSmall),
        Text(l10n.photosHelp, style: text.bodySmall),
        const SizedBox(height: 8),
        SizedBox(
          height: 110,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final (i, p) in photos.indexed)
                _tile(
                  key: Key('photo-$i'),
                  image: NetworkImage(p.url),
                  badge: i == 0 ? l10n.photoCover : null,
                  onTap: () => _actions(context, photo: p),
                ),
              for (final (i, path) in pending.indexed)
                _tile(
                  key: Key('pendingPhoto-$i'),
                  image: FileImage(File(path)),
                  badge: photos.isEmpty && i == 0
                      ? l10n.photoCover
                      : l10n.photoWaiting,
                  onTap: () => _actions(context, local: path),
                ),
              InkWell(
                key: const Key('addPhotosButton'),
                borderRadius: BorderRadius.circular(10),
                onTap: onAdd,
                child: Container(
                  width: 88,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.add_a_photo_outlined),
                      const SizedBox(height: 4),
                      Text(l10n.photosAdd, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Size range in words, with the usual ones a tap away.
class SizeRangeField extends StatelessWidget {
  const SizeRangeField({
    required this.controller,
    required this.onChanged,
    super.key,
  });

  final TextEditingController controller;
  final VoidCallback onChanged;

  static const presets = [
    'Free size',
    'S – XL',
    'S – XXL',
    'S – XXXL',
    '28 – 40',
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.sizesTitle, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 4,
          children: [
            for (final p in presets)
              ChoiceChip(
                key: Key('sizeRange-$p'),
                label: Text(p),
                selected: controller.text.trim() == p,
                onSelected: (_) {
                  controller.text = controller.text.trim() == p ? '' : p;
                  onChanged();
                },
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          key: const Key('sizeRangeField'),
          controller: controller,
          decoration: InputDecoration(
            labelText: l10n.sizeRangeField,
            hintText: l10n.sizeRangeHint,
          ),
          onChanged: (_) => onChanged(),
        ),
      ],
    );
  }
}
