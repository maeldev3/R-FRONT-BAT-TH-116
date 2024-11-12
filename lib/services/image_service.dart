// // image_service.dart
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';

// class ImageService {
//   final ImagePicker _picker = ImagePicker();

//   // Request permission for camera and storage
//   Future<void> requestPermissions() async {
//     final cameraStatus = await Permission.camera.status;
//     final storageStatus = await Permission.storage.status;

//     if (!cameraStatus.isGranted) {
//       await Permission.camera.request();
//     }

//     if (!storageStatus.isGranted) {
//       await Permission.storage.request();
//     }
//   }

//   // Pick an image from the gallery
//   Future<File?> pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       return File(pickedFile.path);
//     }
//     return null;
//   }

//   // Capture an image from the camera
//   Future<File?> captureImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       return File(pickedFile.path);
//     }
//     return null;
//   }
// // }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';

// class ImageService {
//   final ImagePicker _picker = ImagePicker();

//   // Request permission for camera and storage
//   Future<void> requestPermissions() async {
//     final cameraStatus = await Permission.camera.status;
//     final storageStatus = await Permission.storage.status;

//     if (!cameraStatus.isGranted) {
//       await Permission.camera.request();
//     }

//     if (!storageStatus.isGranted) {
//       await Permission.storage.request();
//     }
//   }

//   // Pick multiple images from the gallery
//   Future<List<File>?> pickImages() async {
//     final pickedFiles = await _picker.pickMultiImage();
//     if (pickedFiles != null) {
//       return pickedFiles.map((pickedFile) => File(pickedFile.path)).toList();
//     }
//     return null;
//   }

//   // Capture an image from the camera
//   Future<File?> captureImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       return File(pickedFile.path);
//     }
//     return null;
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb; // Import pour vérifier la plateforme

class ImageService {
  final ImagePicker _picker = ImagePicker();

  // Request permission for camera and storage
  Future<void> requestPermissions() async {
    if (!kIsWeb) {
      // Vérification que ce n'est pas le Web
      final cameraStatus = await Permission.camera.status;
      final storageStatus = await Permission.storage.status;

      if (!cameraStatus.isGranted) {
        await Permission.camera.request();
      }

      if (!storageStatus.isGranted) {
        await Permission.storage.request();
      }
    } else {
      // Gestion spécifique pour le Web (par exemple, pas de demande de permission pour le stockage)
      print("No permission handling required for web platform.");
    }
  }

  // Pick multiple images from the gallery
  Future<List<File>?> pickImages() async {
    final pickedFiles = await _picker.pickMultiImage();
    if (pickedFiles != null) {
      return pickedFiles.map((pickedFile) => File(pickedFile.path)).toList();
    }
    return null;
  }

  // Capture an image from the camera
  Future<File?> captureImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }
}
