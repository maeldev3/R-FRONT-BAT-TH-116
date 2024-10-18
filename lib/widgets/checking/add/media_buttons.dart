import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../models/checking/checking.dart';

class MediaButtons extends StatelessWidget {
  final Checking checking;
  final ImagePicker picker;

  MediaButtons({required this.checking, required this.picker});

  Future<void> _addMediaFile() async {
    final pickedFiles = await picker.pickMultiImage();
    if (pickedFiles != null) {
      for (var file in pickedFiles) {
        checking.addMediaFile(File(file.path));
      }
    }
  }

  Future<void> _captureImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      checking.addMediaFile(File(pickedFile.path));
    }
  }

  Future<void> _captureVideo() async {
    final pickedFile = await picker.pickVideo(source: ImageSource.camera);
    if (pickedFile != null) {
      checking.addMediaFile(File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Médias :', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 4.0),
        if (checking.mediaFiles != null && checking.mediaFiles!.isNotEmpty)
          Wrap(
            spacing: 8.0,
            children: checking.mediaFiles!.map((file) {
              return Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: FileImage(file),
                    fit: BoxFit.cover,
                  ),
                  border: Border.all(color: Colors.grey),
                ),
              );
            }).toList(),
          ),
        SizedBox(height: 8.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Icon(Icons.photo_library, color: Colors.white),
              onPressed: _addMediaFile,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Icon(Icons.camera_alt, color: Colors.white),
              onPressed: _captureImage,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Icon(Icons.videocam, color: Colors.white),
              onPressed: _captureVideo,
            ),
          ],
        ),
      ],
    );
  }
}
