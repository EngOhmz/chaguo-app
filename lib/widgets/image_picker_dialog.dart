import 'package:flutter/material.dart';
import '../services/image_picker_service.dart';
import 'dart:io';

class ImagePickerDialog extends StatelessWidget {
  final Function(File?) onImageSelected;

  const ImagePickerDialog({
    super.key,
    required this.onImageSelected,
  });

  static Future<void> show(
    BuildContext context, {
    required Function(File?) onImageSelected,
  }) async {
    showModalBottomSheet(
      context: context,
      builder: (context) => ImagePickerDialog(onImageSelected: onImageSelected),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from Gallery'),
              onTap: () async {
                Navigator.pop(context);
                final file = await ImagePickerService.pickImageFromGallery();
                onImageSelected(file);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take a Photo'),
              onTap: () async {
                Navigator.pop(context);
                final file = await ImagePickerService.pickImageFromCamera();
                onImageSelected(file);
              },
            ),
            ListTile(
              leading: const Icon(Icons.cancel),
              title: const Text('Cancel'),
              onTap: () {
                Navigator.pop(context);
                onImageSelected(null);
              },
            ),
          ],
        ),
      ),
    );
  }
}



