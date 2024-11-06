// import 'dart:io';
// import 'package:flutter/material.dart';

// class ImageGrid extends StatelessWidget {
//   final List<File> images;
//   final Function(int) onRemoveImage; // Ajoutez cette ligne

//   const ImageGrid({Key? key, required this.images, required this.onRemoveImage})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return images.isNotEmpty
//         ? GridView.builder(
//             shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 3,
//               crossAxisSpacing: 10,
//               mainAxisSpacing: 10,
//             ),
//             itemCount: images.length,
//             itemBuilder: (context, index) {
//               return Stack(
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: Image.file(
//                       images[index],
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     right: 8,
//                     top: -15,
//                     child: IconButton(
//                       icon: Icon(Icons.remove_circle, color: Colors.red),
//                       onPressed: () => onRemoveImage(
//                           index), // Appeler la méthode de suppression
//                     ),
//                   ),
//                 ],
//               );
//             },
//           )
//         : Text('Aucune image sélectionnée.',
//             style: TextStyle(color: Colors.grey));
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';

class ImageGrid extends StatelessWidget {
  final List<File> images;
  final Function(int) onRemoveImage;

  const ImageGrid({Key? key, required this.images, required this.onRemoveImage})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return images.isNotEmpty
        ? GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // Nombre d'images par ligne
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio:
                  1, // Assure un ratio 1:1 (carré) pour chaque image
            ),
            itemCount: images.length,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      color: Colors.grey[
                          200], // Couleur de fond pour encadrer les images
                      child: Image.file(
                        images[index],
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit
                            .cover, // Remplir la zone disponible sans distorsion
                      ),
                    ),
                  ),
                  Positioned(
                    right: -12,
                    top: -14,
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
        : Text(
            'Aucune image sélectionnée.',
            style: TextStyle(color: Colors.grey),
          );
  }
}
