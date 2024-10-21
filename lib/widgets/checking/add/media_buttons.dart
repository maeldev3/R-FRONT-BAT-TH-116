// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import '../../../models/checking/checking.dart';

// class MediaButtons extends StatelessWidget {
//   final Checking checking;
//   final ImagePicker picker;

//   MediaButtons({required this.checking, required this.picker});

//   final List<String> videoExtensions = ['.mp4', '.mov', '.avi', '.mkv', '.wmv'];
//   final List<String> imageExtensions = [
//     '.jpg',
//     '.jpeg',
//     '.png',
//     '.gif',
//     '.bmp',
//     '.webp'
//   ];

//   String getMediaType(String path) {
//     final extension = path.split('.').last.toLowerCase();
//     if (videoExtensions.contains('.$extension')) {
//       return 'video';
//     } else if (imageExtensions.contains('.$extension')) {
//       return 'image';
//     }
//     return 'unknown';
//   }

//   Future<void> _addMediaFile() async {
//     final pickedFiles = await picker.pickMultiImage();
//     if (pickedFiles != null) {
//       for (var file in pickedFiles) {
//         checking.addMediaFile(File(file.path));
//       }
//     }
//   }

//   Future<void> _captureImage() async {
//     final pickedFile = await picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       checking.addMediaFile(File(pickedFile.path));
//     }
//   }

//   Future<void> _captureVideo() async {
//     final pickedFile = await picker.pickVideo(source: ImageSource.camera);
//     if (pickedFile != null) {
//       checking.addMediaFile(File(pickedFile.path));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Médias :', style: TextStyle(fontWeight: FontWeight.bold)),
//         SizedBox(height: 4.0),
//         if (checking.mediaFiles != null && checking.mediaFiles!.isNotEmpty)
//           Wrap(
//             spacing: 8.0,
//             children: checking.mediaFiles!.map((file) {
//               String mediaType = getMediaType(file.path);
//               if (mediaType == 'image') {
//                 return Container(
//                   width: 100,
//                   height: 100,
//                   decoration: BoxDecoration(
//                     image: DecorationImage(
//                       image: FileImage(file),
//                       fit: BoxFit.cover,
//                     ),
//                     border: Border.all(color: Colors.grey),
//                   ),
//                 );
//               } else if (mediaType == 'video') {
//                 return Container(
//                   width: 100,
//                   height: 100,
//                   child: Icon(Icons.videocam, size: 50, color: Colors.grey),
//                 );
//               }
//               return Container(); // Pour les types inconnus
//             }).toList(),
//           ),
//         SizedBox(height: 8.0),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.black,
//                 // shape: RoundedRectangleBorder(
//                 //   borderRadius: BorderRadius.circular(8),
//                 // ),
//               ),
//               child: Icon(Icons.photo_library, color: Colors.white),
//               onPressed: _addMediaFile,
//             ),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.black,
//                 // shape: RoundedRectangleBorder(
//                 //   borderRadius: BorderRadius.circular(8),
//                 // ),
//               ),
//               child: Icon(Icons.camera_alt, color: Colors.white),
//               onPressed: _captureImage,
//             ),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.black,
//                 // shape: RoundedRectangleBorder(
//                 //   borderRadius: BorderRadius.circular(8),
//                 // ),
//               ),
//               child: Icon(Icons.videocam, color: Colors.white),
//               onPressed: _captureVideo,
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../models/checking/checking.dart';
import '../../../screens/checking/add_checking.dart';

class MediaButtons extends StatelessWidget {
  final Checking checking;
  final ImagePicker picker;

  MediaButtons({required this.checking, required this.picker});

  final List<String> videoExtensions = ['.mp4', '.mov', '.avi', '.mkv', '.wmv'];
  final List<String> imageExtensions = [
    '.jpg',
    '.jpeg',
    '.png',
    '.gif',
    '.bmp',
    '.webp'
  ];

  String getMediaType(String path) {
    final extension = path.split('.').last.toLowerCase();
    if (videoExtensions.contains('.$extension')) {
      return 'video';
    } else if (imageExtensions.contains('.$extension')) {
      return 'image';
    }
    return 'unknown';
  }

  Future<void> _addMediaFile(BuildContext context) async {
    final pickedFiles = await picker.pickMultiImage();
    if (pickedFiles != null) {
      for (var file in pickedFiles) {
        checking.addMediaFile(File(file.path));
      }
      (context as Element).markNeedsBuild();
      _addToSelectedItems(checking);
    }
  }

  Future<void> _captureImage(BuildContext context) async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      checking.addMediaFile(File(pickedFile.path));
      _addToSelectedItems(checking);
      (context as Element).markNeedsBuild();
    }
  }

  Future<void> _captureVideo(BuildContext context) async {
    final pickedFile = await picker.pickVideo(source: ImageSource.camera);
    if (pickedFile != null) {
      checking.addMediaFile(File(pickedFile.path));
      _addToSelectedItems(checking);
      (context as Element).markNeedsBuild();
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
              String mediaType = getMediaType(file.path);
              if (mediaType == 'image') {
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
              } else if (mediaType == 'video') {
                return Container(
                  width: 100,
                  height: 100,
                  child: Center(child: Icon(Icons.video_label)),
                );
              } else {
                return Container();
              }
            }).toList(),
          ),
        SizedBox(height: 8.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              onPressed: () => _addMediaFile(context),
              child: Icon(Icons.photo_library, color: Colors.white),
            ),
            ElevatedButton(
              onPressed: () => _captureImage(context),
              child: Icon(Icons.camera_alt, color: Colors.white),
            ),
            ElevatedButton(
              onPressed: () => _captureVideo(context),
              child: Icon(Icons.videocam, color: Colors.white),
            ),
          ],
        ),
      ],
    );
  }

  void _addToSelectedItems(Checking checking) {
    // Logique pour mettre à jour la sélection
    // Vous pouvez implémenter ici la mise à jour d'une liste ou d'un affichage qui reflète les médias ajoutés.
  }
}
