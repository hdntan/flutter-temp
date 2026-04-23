import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AvatarPicker extends StatefulWidget {
  final String? avatarUrl;
  final ValueChanged<String> onImagePicked;
  const AvatarPicker({super.key, this.avatarUrl, required this.onImagePicked});

  @override
  State<AvatarPicker> createState() => _AvatarPickerState();
}

class _AvatarPickerState extends State<AvatarPicker> {
  File? _localFile;

  Future<void> _pick(ImageSource source) async {
    final picked = await ImagePicker().pickImage(
        source: source, maxWidth: 512, maxHeight: 512, imageQuality: 85);
    if (picked == null) return;
    setState(() => _localFile = File(picked.path));
    widget.onImagePicked(picked.path);
  }

  void _showOptions() {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () { Navigator.pop(context); _pick(ImageSource.camera); },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () { Navigator.pop(context); _pick(ImageSource.gallery); },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ImageProvider? bg;
    if (_localFile != null) {
      bg = FileImage(_localFile!);
    } else if (widget.avatarUrl != null) {
      bg = CachedNetworkImageProvider(widget.avatarUrl!);
    }

    return GestureDetector(
      onTap: _showOptions,
      child: Stack(
        children: [
          CircleAvatar(
            radius: 48,
            backgroundImage: bg,
            child: bg == null ? const Icon(Icons.person, size: 48) : null,
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.edit, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}
