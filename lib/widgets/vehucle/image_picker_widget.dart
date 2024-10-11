import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerWidget extends StatelessWidget {
  final List<File> selectedImages;
  final Future<void> Function() pickImage;
  final Future<void> Function() captureImage;

  const ImagePickerWidget({
    Key? key,
    required this.selectedImages,
    required this.pickImage,
    required this.captureImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...selectedImages
            .map((image) =>
                Image.file(image, height: 200, width: 200, fit: BoxFit.cover))
            .toList(),
        if (selectedImages.isEmpty)
          Text('Aucune image sélectionnée.',
              style: TextStyle(color: Colors.grey)),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              icon: Icon(Icons.photo_library, color: Colors.white),
              label: Text('Galerie', style: TextStyle(color: Colors.white)),
              onPressed: pickImage,
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              icon: Icon(Icons.camera_alt, color: Colors.white),
              label: Text('Caméra', style: TextStyle(color: Colors.white)),
              onPressed: captureImage,
            ),
          ],
        ),
      ],
    );
  }
}
