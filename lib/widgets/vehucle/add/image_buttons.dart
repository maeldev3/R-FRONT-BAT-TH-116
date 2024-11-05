// image_buttons.dart
import 'package:flutter/material.dart';

class ImageButtons extends StatelessWidget {
  final VoidCallback onPickImage;
  final VoidCallback onCaptureImage;

  const ImageButtons({
    Key? key,
    required this.onPickImage,
    required this.onCaptureImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          icon: Icon(Icons.photo_library, color: Colors.white),
          label: Text('Galerie', style: TextStyle(color: Colors.white)),
          onPressed: onPickImage,
        ),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          icon: Icon(Icons.camera_alt, color: Colors.white),
          label: Text('Caméra', style: TextStyle(color: Colors.white)),
          onPressed: onCaptureImage,
        ),
      ],
    );
  }
}
