// // image_grid.dart
// import 'dart:io';
// import 'package:flutter/material.dart';

// class ImageGrid extends StatelessWidget {
//   final List<File> images;

//   const ImageGrid({Key? key, required this.images}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return images.isNotEmpty
//         ? GridView.builder(
//             shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 3, // 3 images per row
//               crossAxisSpacing: 10,
//               mainAxisSpacing: 10,
//             ),
//             itemCount: images.length,
//             itemBuilder: (context, index) {
//               return ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.file(
//                   images[index],
//                   fit: BoxFit.cover,
//                 ),
//               );
//             },
//           )
//         : Text('Aucune image sélectionnée.',
//             style: TextStyle(color: Colors.grey));
//   }
// }

// image_grid.dart
import 'dart:io';
import 'package:flutter/material.dart';

class ImageGrid extends StatelessWidget {
  final List<File> images;
  final Function(int) onRemoveImage; // Ajoutez cette ligne

  const ImageGrid({Key? key, required this.images, required this.onRemoveImage})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return images.isNotEmpty
        ? GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: images.length,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.file(
                      images[index],
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: IconButton(
                      icon: Icon(Icons.remove_circle, color: Colors.red),
                      onPressed: () => onRemoveImage(
                          index), // Appeler la méthode de suppression
                    ),
                  ),
                ],
              );
            },
          )
        : Text('Aucune image sélectionnée.',
            style: TextStyle(color: Colors.grey));
  }
}
