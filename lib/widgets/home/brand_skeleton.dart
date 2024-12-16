// import 'package:flutter/material.dart';

// class BrandSkeleton extends StatelessWidget {
//   const BrandSkeleton({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 8.0),
//       child: Column(
//         children: [
//           CircleAvatar(
//             backgroundColor: Colors.grey[200],
//             radius: 30,
//             child: Container(
//               color: Colors.grey[400], // Couleur de fond du squelette
//               height: 35,
//               width: 35,
//             ),
//           ),
//           SizedBox(height: 8),
//           Container(
//             width: 50,
//             height: 10,
//             color: Colors.grey[400], // Couleur de fond pour le texte
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class BrandSkeleton extends StatelessWidget {
//   const BrandSkeleton({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Center(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//           child: Column(
//             mainAxisAlignment:
//                 MainAxisAlignment.center, // Centre les éléments verticalement
//             crossAxisAlignment: CrossAxisAlignment
//                 .center, // Centre les éléments horizontalement
//             children: [
//               CircleAvatar(
//                 backgroundColor: Colors.grey[200],
//                 radius: 30,
//                 child: Container(
//                   color: Colors.grey[400], // Couleur de fond du squelette
//                   height: 35,
//                   width: 35,
//                 ),
//               ),
//               SizedBox(height: 8),
//               Container(
//                 width: 50,
//                 height: 10,
//                 color: Colors.grey[400], // Couleur de fond pour le texte
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class BrandSkeleton extends StatelessWidget {
  const BrandSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center, // Centre les éléments verticalement
            crossAxisAlignment: CrossAxisAlignment
                .center, // Centre les éléments horizontalement
            mainAxisSize: MainAxisSize
                .min, // Réduit la taille de la colonne pour qu'elle prenne uniquement l'espace nécessaire
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey[200],
                radius: 25, // Réduit la taille du CircleAvatar
                child: Container(
                  color: Colors.grey[400], // Couleur de fond du squelette
                  height: 30, // Ajuste la taille du contenu à l'intérieur
                  width: 30, // Ajuste la taille du contenu à l'intérieur
                ),
              ),
              SizedBox(height: 8),
              Container(
                width:
                    60, // Légèrement plus large que l'original pour un meilleur équilibre
                height: 12, // Hauteur ajustée pour être plus petite
                color: Colors.grey[400], // Couleur de fond pour le texte
              ),
            ],
          ),
        ),
      ),
    );
  }
}
