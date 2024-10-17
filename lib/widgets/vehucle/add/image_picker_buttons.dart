import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerButtons extends StatelessWidget {
  final Function(File) onImageSelected;
  final ImagePicker _picker = ImagePicker();

  ImagePickerButtons({required this.onImageSelected});

  Future<void> _pickImageFromGallery() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      onImageSelected(File(pickedFile.path));
    }
  }

  Future<void> _captureImageFromCamera() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      onImageSelected(File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton.icon(
          onPressed: _pickImageFromGallery,
          icon: Icon(Icons.photo_library),
          label: Text('Galerie'),
        ),
        ElevatedButton.icon(
          onPressed: _captureImageFromCamera,
          icon: Icon(Icons.camera_alt),
          label: Text('Caméra'),
        ),
      ],
    );
  }
}
