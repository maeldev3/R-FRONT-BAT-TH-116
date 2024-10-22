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

//   Future<void> _addMediaFile(BuildContext context) async {
//     final pickedFiles = await picker.pickMultiImage();
//     if (pickedFiles != null) {
//       for (var file in pickedFiles) {
//         checking.addMediaFile(File(file.path));
//       }
//       (context as Element).markNeedsBuild();
//       _addToSelectedItems(checking);
//     }
//   }

//   Future<void> _captureImage(BuildContext context) async {
//     final pickedFile = await picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       checking.addMediaFile(File(pickedFile.path));
//       _addToSelectedItems(checking);
//       (context as Element).markNeedsBuild();
//     }
//   }

//   Future<void> _captureVideo(BuildContext context) async {
//     final pickedFile = await picker.pickVideo(source: ImageSource.camera);
//     if (pickedFile != null) {
//       checking.addMediaFile(File(pickedFile.path));
//       _addToSelectedItems(checking);
//       (context as Element).markNeedsBuild();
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
//                   child: Center(child: Icon(Icons.video_label)),
//                 );
//               } else {
//                 return Container();
//               }
//             }).toList(),
//           ),
//         SizedBox(height: 8.0),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             ElevatedButton(
//               onPressed: () => _addMediaFile(context),
//               child: Icon(Icons.photo_library, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureImage(context),
//               child: Icon(Icons.camera_alt, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureVideo(context),
//               child: Icon(Icons.videocam, color: Colors.white),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   void _addToSelectedItems(Checking checking) {
//     // Logique pour mettre à jour la sélection
//     // Vous pouvez implémenter ici la mise à jour d'une liste ou d'un affichage qui reflète les médias ajoutés.
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import '../../../models/checking/checking.dart';
// import 'package:video_player/video_player.dart';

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

//   Future<void> _addMediaFile(BuildContext context) async {
//     final pickedFiles = await picker.pickMultiImage();
//     if (pickedFiles != null) {
//       for (var file in pickedFiles) {
//         checking.addMediaFile(File(file.path));
//       }
//       (context as Element).markNeedsBuild();
//       _addToSelectedItems(checking);
//     }
//   }

//   Future<void> _captureImage(BuildContext context) async {
//     final pickedFile = await picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       checking.addMediaFile(File(pickedFile.path));
//       _addToSelectedItems(checking);
//       (context as Element).markNeedsBuild();
//     }
//   }

//   Future<void> _captureVideo(BuildContext context) async {
//     final pickedFile = await picker.pickVideo(source: ImageSource.camera);
//     if (pickedFile != null) {
//       checking.addMediaFile(File(pickedFile.path));
//       _addToSelectedItems(checking);
//       (context as Element).markNeedsBuild();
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
//                   child: Center(child: Icon(Icons.video_label)),
//                 );
//               } else {
//                 return Container();
//               }
//             }).toList(),
//           ),
//         SizedBox(height: 8.0),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             ElevatedButton(
//               onPressed: () => _addMediaFile(context),
//               child: Icon(Icons.photo_library, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureImage(context),
//               child: Icon(Icons.camera_alt, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureVideo(context),
//               child: Icon(Icons.videocam, color: Colors.white),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   void _addToSelectedItems(Checking checking) {
//     // Logique pour mettre à jour la sélection
//     // Vous pouvez implémenter ici la mise à jour d'une liste ou d'un affichage qui reflète les médias ajoutés.
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import '../../../models/checking/checking.dart';
// import 'package:video_player/video_player.dart';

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

//   Future<void> _addMediaFile(BuildContext context) async {
//     final pickedFiles = await picker.pickMultiImage();
//     if (pickedFiles != null && pickedFiles.isNotEmpty) {
//       // Écraser l'ancienne image si une nouvelle image est ajoutée
//       for (var file in pickedFiles) {
//         final newFile = File(file.path);
//         // Supprimer toutes les anciennes images
//         checking.mediaFiles!
//             .removeWhere((file) => getMediaType(file.path) == 'image');
//         checking.addMediaFile(newFile);
//       }
//       _updateUI(context);
//     }
//   }

//   Future<void> _captureImage(BuildContext context) async {
//     final pickedFile = await picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       // Écraser l'ancienne image si une nouvelle image est capturée
//       checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'image');
//       checking.addMediaFile(File(pickedFile.path));
//       _updateUI(context);
//     }
//   }

//   Future<void> _captureVideo(BuildContext context) async {
//     final pickedFile = await picker.pickVideo(source: ImageSource.camera);
//     if (pickedFile != null) {
//       // Écraser l'ancienne vidéo si une nouvelle vidéo est capturée
//       checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'video');
//       checking.addMediaFile(File(pickedFile.path));
//       _updateUI(context);
//     }
//   }

//   void _updateUI(BuildContext context) {
//     (context as Element).markNeedsBuild(); // Met à jour l'interface utilisateur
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
//                   child: Center(child: Icon(Icons.video_label)),
//                 );
//               } else {
//                 return Container();
//               }
//             }).toList(),
//           ),
//         SizedBox(height: 8.0),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             ElevatedButton(
//               onPressed: () => _addMediaFile(context),
//               child: Icon(Icons.photo_library, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureImage(context),
//               child: Icon(Icons.camera_alt, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureVideo(context),
//               child: Icon(Icons.videocam, color: Colors.white),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import '../../../models/checking/checking.dart';

// class MediaButtons extends StatefulWidget {
//   final Checking checking;
//   final ImagePicker picker;

//   MediaButtons({required this.checking, required this.picker});

//   @override
//   _MediaButtonsState createState() => _MediaButtonsState();
// }

// class _MediaButtonsState extends State<MediaButtons> {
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

//   Future<void> _addMediaFile(BuildContext context) async {
//     final pickedFiles = await widget.picker.pickMultiImage();
//     if (pickedFiles != null && pickedFiles.isNotEmpty) {
//       // Vider les anciennes images avant d'ajouter une nouvelle
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'image');
//       for (var file in pickedFiles) {
//         widget.checking.addMediaFile(File(file.path));
//       }
//       _updateUI();
//     }
//   }

//   Future<void> _captureImage(BuildContext context) async {
//     final pickedFile =
//         await widget.picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       // Vider les anciennes images avant d'ajouter une nouvelle
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'image');
//       widget.checking.addMediaFile(File(pickedFile.path));
//       _updateUI();
//     }
//   }

//   Future<void> _captureVideo(BuildContext context) async {
//     final pickedFile =
//         await widget.picker.pickVideo(source: ImageSource.camera);
//     if (pickedFile != null) {
//       // Vider les anciennes vidéos avant d'ajouter une nouvelle
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'video');
//       widget.checking.addMediaFile(File(pickedFile.path));
//       _updateUI();
//     }
//   }

//   void _updateUI() {
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Médias :', style: TextStyle(fontWeight: FontWeight.bold)),
//         SizedBox(height: 4.0),
//         if (widget.checking.mediaFiles != null &&
//             widget.checking.mediaFiles!.isNotEmpty)
//           Wrap(
//             spacing: 8.0,
//             children: widget.checking.mediaFiles!.map((file) {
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
//                   child: Center(child: Icon(Icons.video_label)),
//                 );
//               } else {
//                 return Container();
//               }
//             }).toList(),
//           ),
//         SizedBox(height: 8.0),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             ElevatedButton(
//               onPressed: () => _addMediaFile(context),
//               child: Icon(Icons.photo_library, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureImage(context),
//               child: Icon(Icons.camera_alt, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureVideo(context),
//               child: Icon(Icons.videocam, color: Colors.white),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:video_player/video_player.dart'; // Import du package pour lire les vidéos
// import '../../../models/checking/checking.dart';

// class MediaButtons extends StatefulWidget {
//   final Checking checking;
//   final ImagePicker picker;

//   MediaButtons({required this.checking, required this.picker});

//   @override
//   _MediaButtonsState createState() => _MediaButtonsState();
// }

// class _MediaButtonsState extends State<MediaButtons> {
//   final List<String> videoExtensions = ['.mp4', '.mov', '.avi', '.mkv', '.wmv'];
//   final List<String> imageExtensions = [
//     '.jpg',
//     '.jpeg',
//     '.png',
//     '.gif',
//     '.bmp',
//     '.webp'
//   ];

//   VideoPlayerController? _videoController;

//   String getMediaType(String path) {
//     final extension = path.split('.').last.toLowerCase();
//     if (videoExtensions.contains('.$extension')) {
//       return 'video';
//     } else if (imageExtensions.contains('.$extension')) {
//       return 'image';
//     }
//     return 'unknown';
//   }

//   Future<void> _initializeVideoController(File file) async {
//     _videoController = VideoPlayerController.file(file);
//     await _videoController!.initialize();
//     _videoController!.setLooping(true);
//     setState(() {});
//   }

//   Future<void> _addMediaFile(BuildContext context) async {
//     final pickedFiles = await widget.picker.pickMultiImage();
//     if (pickedFiles != null && pickedFiles.isNotEmpty) {
//       // Vider les anciennes images avant d'ajouter une nouvelle
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'image');
//       for (var file in pickedFiles) {
//         widget.checking.addMediaFile(File(file.path));
//       }
//       _updateUI();
//     }
//   }

//   Future<void> _captureImage(BuildContext context) async {
//     final pickedFile =
//         await widget.picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'image');
//       widget.checking.addMediaFile(File(pickedFile.path));
//       _updateUI();
//     }
//   }

//   Future<void> _captureVideo(BuildContext context) async {
//     final pickedFile =
//         await widget.picker.pickVideo(source: ImageSource.camera);
//     if (pickedFile != null) {
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'video');
//       widget.checking.addMediaFile(File(pickedFile.path));
//       _initializeVideoController(File(pickedFile.path));
//       _updateUI();
//     }
//   }

//   void _updateUI() {
//     setState(() {});
//   }

//   @override
//   void dispose() {
//     _videoController?.dispose(); // Assurez-vous de libérer le contrôleur vidéo
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Médias :', style: TextStyle(fontWeight: FontWeight.bold)),
//         SizedBox(height: 4.0),
//         if (widget.checking.mediaFiles != null &&
//             widget.checking.mediaFiles!.isNotEmpty)
//           Wrap(
//             spacing: 8.0,
//             children: widget.checking.mediaFiles!.map((file) {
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
//               } else if (mediaType == 'video' && _videoController != null) {
//                 return Container(
//                   width: 100,
//                   height: 100,
//                   child: VideoPlayer(_videoController!),
//                 );
//               } else {
//                 return Container();
//               }
//             }).toList(),
//           ),
//         SizedBox(height: 8.0),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             ElevatedButton(
//               onPressed: () => _addMediaFile(context),
//               child: Icon(Icons.photo_library, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureImage(context),
//               child: Icon(Icons.camera_alt, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureVideo(context),
//               child: Icon(Icons.videocam, color: Colors.white),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:video_player/video_player.dart'; // Import du package pour lire les vidéos
// import '../../../models/checking/checking.dart';

// class MediaButtons extends StatefulWidget {
//   final Checking checking;
//   final ImagePicker picker;

//   MediaButtons({required this.checking, required this.picker});

//   @override
//   _MediaButtonsState createState() => _MediaButtonsState();
// }

// class _MediaButtonsState extends State<MediaButtons> {
//   final List<String> videoExtensions = ['.mp4', '.mov', '.avi', '.mkv', '.wmv'];
//   final List<String> imageExtensions = [
//     '.jpg',
//     '.jpeg',
//     '.png',
//     '.gif',
//     '.bmp',
//     '.webp'
//   ];

//   VideoPlayerController? _videoController;

//   String getMediaType(String path) {
//     final extension = path.split('.').last.toLowerCase();
//     if (videoExtensions.contains('.$extension')) {
//       return 'video';
//     } else if (imageExtensions.contains('.$extension')) {
//       return 'image';
//     }
//     return 'unknown';
//   }

//   Future<void> _initializeVideoController(File file) async {
//     _videoController = VideoPlayerController.file(file);
//     await _videoController!.initialize();
//     _videoController!.setLooping(true);
//     setState(() {});
//   }

//   Future<void> _addMediaFile(BuildContext context) async {
//     final pickedFiles = await widget.picker.pickMultiImage();
//     if (pickedFiles != null && pickedFiles.isNotEmpty) {
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'image');
//       for (var file in pickedFiles) {
//         widget.checking.addMediaFile(File(file.path));
//       }
//       _updateUI();
//     }
//   }

//   Future<void> _captureImage(BuildContext context) async {
//     final pickedFile =
//         await widget.picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'image');
//       widget.checking.addMediaFile(File(pickedFile.path));
//       _updateUI();
//     }
//   }

//   Future<void> _captureVideo(BuildContext context) async {
//     final pickedFile =
//         await widget.picker.pickVideo(source: ImageSource.camera);
//     if (pickedFile != null) {
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'video');
//       widget.checking.addMediaFile(File(pickedFile.path));
//       _initializeVideoController(File(pickedFile.path));
//       _updateUI();
//     }
//   }

//   void _deleteMediaFile(File file) {
//     widget.checking.mediaFiles!.remove(file);
//     if (getMediaType(file.path) == 'video') {
//       _videoController?.dispose();
//       _videoController = null;
//     }
//     _updateUI();
//   }

//   void _updateUI() {
//     setState(() {});
//   }

//   @override
//   void dispose() {
//     _videoController?.dispose(); // Assurez-vous de libérer le contrôleur vidéo
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Médias :', style: TextStyle(fontWeight: FontWeight.bold)),
//         SizedBox(height: 4.0),
//         if (widget.checking.mediaFiles != null &&
//             widget.checking.mediaFiles!.isNotEmpty)
//           Wrap(
//             spacing: 8.0,
//             children: widget.checking.mediaFiles!.map((file) {
//               String mediaType = getMediaType(file.path);
//               return Stack(
//                 children: [
//                   if (mediaType == 'image')
//                     Container(
//                       width: 100,
//                       height: 100,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           image: FileImage(file),
//                           fit: BoxFit.cover,
//                         ),
//                         border: Border.all(color: Colors.grey),
//                       ),
//                     ),
//                   if (mediaType == 'video' && _videoController != null)
//                     Container(
//                       width: 100,
//                       height: 100,
//                       child: VideoPlayer(_videoController!),
//                     ),
//                   Positioned(
//                     top: 0,
//                     right: 0,
//                     child: IconButton(
//                       icon: Icon(Icons.delete, color: Colors.red),
//                       onPressed: () => _deleteMediaFile(file),
//                     ),
//                   ),
//                 ],
//               );
//             }).toList(),
//           ),
//         SizedBox(height: 8.0),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             ElevatedButton(
//               onPressed: () => _addMediaFile(context),
//               child: Icon(Icons.photo_library, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureImage(context),
//               child: Icon(Icons.camera_alt, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureVideo(context),
//               child: Icon(Icons.videocam, color: Colors.white),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:video_player/video_player.dart';
// import '../../../models/checking/checking.dart';

// class MediaButtons extends StatefulWidget {
//   final Checking checking;
//   final ImagePicker picker;

//   MediaButtons({required this.checking, required this.picker});

//   @override
//   _MediaButtonsState createState() => _MediaButtonsState();
// }

// class _MediaButtonsState extends State<MediaButtons> {
//   final List<String> videoExtensions = ['.mp4', '.mov', '.avi', '.mkv', '.wmv'];
//   final List<String> imageExtensions = [
//     '.jpg',
//     '.jpeg',
//     '.png',
//     '.gif',
//     '.bmp',
//     '.webp'
//   ];

//   Map<File, VideoPlayerController?> videoControllers = {};

//   String getMediaType(String path) {
//     final extension = path.split('.').last.toLowerCase();
//     if (videoExtensions.contains('.$extension')) {
//       return 'video';
//     } else if (imageExtensions.contains('.$extension')) {
//       return 'image';
//     }
//     return 'unknown';
//   }

//   Future<void> _initializeVideoController(File file) async {
//     final controller = VideoPlayerController.file(file);
//     await controller.initialize();
//     controller.setLooping(true);
//     videoControllers[file] = controller;
//     _updateUI();
//   }

//   Future<void> _addMediaFile(BuildContext context) async {
//     final pickedFiles = await widget.picker.pickMultiImage();
//     if (pickedFiles != null && pickedFiles.isNotEmpty) {
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'image');
//       for (var file in pickedFiles) {
//         widget.checking.addMediaFile(File(file.path));
//       }
//       _updateUI();
//     }
//   }

//   Future<void> _captureImage(BuildContext context) async {
//     final pickedFile =
//         await widget.picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'image');
//       widget.checking.addMediaFile(File(pickedFile.path));
//       _updateUI();
//     }
//   }

//   Future<void> _captureVideo(BuildContext context) async {
//     final pickedFile =
//         await widget.picker.pickVideo(source: ImageSource.camera);
//     if (pickedFile != null) {
//       widget.checking.mediaFiles!
//           .removeWhere((file) => getMediaType(file.path) == 'video');
//       final file = File(pickedFile.path);
//       widget.checking.addMediaFile(file);
//       await _initializeVideoController(file);
//       _updateUI();
//     }
//   }

//   void _deleteMediaFile(File file) {
//     widget.checking.mediaFiles!.remove(file);
//     if (getMediaType(file.path) == 'video') {
//       videoControllers[file]?.dispose();
//       videoControllers.remove(file);
//     }
//     _updateUI();
//   }

//   void _updateUI() {
//     setState(() {});
//   }

//   @override
//   void dispose() {
//     videoControllers.forEach((file, controller) {
//       controller?.dispose();
//     });
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Médias :', style: TextStyle(fontWeight: FontWeight.bold)),
//         SizedBox(height: 4.0),
//         if (widget.checking.mediaFiles != null &&
//             widget.checking.mediaFiles!.isNotEmpty)
//           Wrap(
//             spacing: 8.0,
//             children: widget.checking.mediaFiles!.map((file) {
//               String mediaType = getMediaType(file.path);
//               return Stack(
//                 children: [
//                   if (mediaType == 'image')
//                     Container(
//                       width: 100,
//                       height: 100,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           image: FileImage(file),
//                           fit: BoxFit.cover,
//                         ),
//                         border: Border.all(color: Colors.grey),
//                       ),
//                     ),
//                   if (mediaType == 'video' && videoControllers[file] != null)
//                     Container(
//                       width: 100,
//                       height: 100,
//                       child: VideoPlayer(videoControllers[file]!),
//                     ),
//                   Positioned(
//                     top: 0,
//                     right: 0,
//                     child: IconButton(
//                       icon: Icon(Icons.delete, color: Colors.red),
//                       onPressed: () => _deleteMediaFile(file),
//                     ),
//                   ),
//                 ],
//               );
//             }).toList(),
//           ),
//         SizedBox(height: 8.0),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             ElevatedButton(
//               onPressed: () => _addMediaFile(context),
//               child: Icon(Icons.photo_library, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureImage(context),
//               child: Icon(Icons.camera_alt, color: Colors.white),
//             ),
//             ElevatedButton(
//               onPressed: () => _captureVideo(context),
//               child: Icon(Icons.videocam, color: Colors.white),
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
import 'package:video_player/video_player.dart';
import '../../../models/checking/checking.dart';

class MediaButtons extends StatefulWidget {
  final Checking checking;
  final ImagePicker picker;

  MediaButtons({required this.checking, required this.picker});

  @override
  _MediaButtonsState createState() => _MediaButtonsState();
}

class _MediaButtonsState extends State<MediaButtons> {
  final List<String> videoExtensions = ['.mp4', '.mov', '.avi', '.mkv', '.wmv'];
  final List<String> imageExtensions = [
    '.jpg',
    '.jpeg',
    '.png',
    '.gif',
    '.bmp',
    '.webp'
  ];

  VideoPlayerController? _videoController;

  String getMediaType(String path) {
    final extension = path.split('.').last.toLowerCase();
    if (videoExtensions.contains('.$extension')) {
      return 'video';
    } else if (imageExtensions.contains('.$extension')) {
      return 'image';
    }
    return 'unknown';
  }

  Future<void> _initializeVideoController(File file) async {
    _videoController?.dispose(); // Libère le contrôleur précédent
    _videoController = VideoPlayerController.file(file);
    await _videoController!.initialize();
    _videoController!.setLooping(true);
    _updateUI();
  }

  Future<void> _addMediaFile(BuildContext context) async {
    final pickedFiles = await widget.picker.pickMultiImage();
    if (pickedFiles != null && pickedFiles.isNotEmpty) {
      // Remplacer toutes les images
      widget.checking.mediaFiles!
          .removeWhere((file) => getMediaType(file.path) == 'image');
      // Ajouter la dernière image sélectionnée seulement
      widget.checking.addMediaFile(File(pickedFiles.last.path));
      _updateUI();
    }
  }

  Future<void> _captureImage(BuildContext context) async {
    final pickedFile =
        await widget.picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      // Remplacer l'image existante
      widget.checking.mediaFiles!
          .removeWhere((file) => getMediaType(file.path) == 'image');
      widget.checking.addMediaFile(File(pickedFile.path));
      _updateUI();
    }
  }

  Future<void> _captureVideo(BuildContext context) async {
    final pickedFile =
        await widget.picker.pickVideo(source: ImageSource.camera);
    if (pickedFile != null) {
      // Remplacer la vidéo existante
      widget.checking.mediaFiles!
          .removeWhere((file) => getMediaType(file.path) == 'video');
      final file = File(pickedFile.path);
      widget.checking.addMediaFile(file);
      await _initializeVideoController(file);
      _updateUI();
    }
  }

  void _deleteMediaFile(File file) {
    widget.checking.mediaFiles!.remove(file);
    if (getMediaType(file.path) == 'video') {
      _videoController?.dispose();
      _videoController = null;
    }
    _updateUI();
  }

  void _updateUI() {
    setState(() {});
  }

  @override
  void dispose() {
    _videoController?.dispose(); // Libération du contrôleur vidéo
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Médias :', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 4.0),
        if (widget.checking.mediaFiles != null &&
            widget.checking.mediaFiles!.isNotEmpty)
          Wrap(
            spacing: 8.0,
            children: widget.checking.mediaFiles!.map((file) {
              String mediaType = getMediaType(file.path);
              return Stack(
                children: [
                  if (mediaType == 'image')
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: FileImage(file),
                          fit: BoxFit.cover,
                        ),
                        border: Border.all(color: Colors.grey),
                      ),
                    ),
                  if (mediaType == 'video' && _videoController != null)
                    Container(
                      width: 100,
                      height: 100,
                      child: VideoPlayer(_videoController!),
                    ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteMediaFile(file),
                    ),
                  ),
                ],
              );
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
}
