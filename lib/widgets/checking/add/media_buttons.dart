import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import '../../../models/checking/checking.dart';
import 'package:image/image.dart' as img;
import 'package:video_compress/video_compress.dart';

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
    if (getMediaType(file.path) == 'video') {
      _videoController?.dispose(); // Libère le contrôleur précédent
      _videoController = VideoPlayerController.file(file);
      await _videoController!.initialize();
      _videoController!.setLooping(true);
      _updateUI();
    } else {
      print('Type de fichier non pris en charge pour la vidéo');
    }
  }

  Future<void> _addMediaFile(BuildContext context) async {
    final pickedFiles = await widget.picker.pickMultiImage();
    if (pickedFiles != null && pickedFiles.isNotEmpty) {
      // Vérifie s'il y a déjà une vidéo, sinon on remplace l'image
      widget.checking.mediaFiles!.removeWhere((file) =>
          getMediaType(file.path) == 'image' ||
          getMediaType(file.path) == 'video');
      widget.checking.addMediaFile(File(pickedFiles.last.path));
      _updateUI();
    }
  }

  Future<void> _captureImage(BuildContext context) async {
    final pickedFile =
        await widget.picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      // Vérifie s'il y a déjà une vidéo, sinon on remplace l'image
      widget.checking.mediaFiles!.removeWhere((file) =>
          getMediaType(file.path) == 'image' ||
          getMediaType(file.path) == 'video');
      widget.checking.addMediaFile(File(pickedFile.path));
      _updateUI();
    }
  }

  // Future<void> _captureVideo(BuildContext context) async {
  //   final pickedFile =
  //       await widget.picker.pickVideo(source: ImageSource.camera);
  //   if (pickedFile != null) {
  //     // Vérifie s'il y a déjà une image, sinon on remplace la vidéo
  //     widget.checking.mediaFiles!.removeWhere((file) =>
  //         getMediaType(file.path) == 'video' ||
  //         getMediaType(file.path) == 'image');
  //     final file = File(pickedFile.path);
  //     widget.checking.addMediaFile(file);
  //     await _initializeVideoController(file);
  //     _updateUI();
  //   }
  // }

  Future<void> _captureVideo(BuildContext context) async {
    final pickedFile = await widget.picker.pickVideo(
      source: ImageSource.camera,
      maxDuration: const Duration(seconds: 5), // Limite la durée à 5 secondes
    );

    if (pickedFile != null) {
      // Vérifie s'il y a déjà une image, sinon on remplace la vidéo
      widget.checking.mediaFiles!
          .removeWhere((file) => getMediaType(file.path) == 'video');
      widget.checking.addMediaFile(File(pickedFile.path));
      _initializeVideoController(File(pickedFile.path));
    }
  }

  void _deleteMediaFile(File file) {
    if (getMediaType(file.path) == 'video') {
      _videoController?.dispose(); // Libération du contrôleur vidéo
      _videoController = null;
    }
    widget.checking.mediaFiles!.remove(file);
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
                  // Affichage de l'image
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

                  // Affichage de la vidéo
                  if (mediaType == 'video')
                    _videoController != null &&
                            _videoController!.value.isInitialized
                        ? Container(
                            width: 100,
                            height: 100,
                            child: AspectRatio(
                              aspectRatio: _videoController!.value.aspectRatio,
                              child: VideoPlayer(_videoController!),
                            ),
                          )
                        : Container(
                            width: 100,
                            height: 100,
                            color: Colors.black,
                            child: Center(child: Text('Vidéo non disponible')),
                          ),

                  // Bouton de suppression
                  Positioned(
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
          // children: [
          //   ElevatedButton(
          //     onPressed: () => _addMediaFile(context),
          //     child: Icon(Icons.photo_library,
          //         color: const Color.fromARGB(255, 65, 124, 9)),
          //   ),
          //   ElevatedButton(
          //     onPressed: () => _captureImage(context),
          //     child: Icon(Icons.camera_alt,
          //         color: const Color.fromARGB(255, 190, 5, 5)),
          //   ),
          //   ElevatedButton(
          //     onPressed: () => _captureVideo(context),
          //     child: Icon(Icons.videocam,
          //         color: const Color.fromARGB(255, 6, 196, 206)),
          //   ),
          // ],
          children: [
            ElevatedButton(
              onPressed: () => _addMediaFile(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 50, 44, 44), //
              ),
              child: Icon(
                Icons.photo_library,
                color: Colors.white, // Couleur de l'icône
              ),
            ),
            ElevatedButton(
              onPressed: () => _captureImage(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 50, 44, 44),
              ),
              child: Icon(
                Icons.camera_alt,
                color: Colors.white, // Couleur de l'icône
              ),
            ),
            ElevatedButton(
              onPressed: () => _captureVideo(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 50, 44, 44),
              ),
              child: Icon(
                Icons.videocam,
                color: Colors.white, // Couleur de l'icône
              ),
            ),
          ],
        ),
      ],
    );
  }
}
