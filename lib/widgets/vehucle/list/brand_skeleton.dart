// import 'package:flutter/material.dart';

// class BrandSkeleton extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: null, // Le bouton est désactivé pendant le chargement
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.grey[200],
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Cercle gris pour simuler l'image de la marque
//           CircleAvatar(
//             backgroundColor: Colors.grey[300],
//             radius: 20,
//           ),
//           SizedBox(width: 8), // Espacement entre le cercle et le texte
//           // Rectangle gris pour simuler le texte
//           Container(
//             width: 50,
//             height: 10,
//             color: Colors.grey[300],
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class BrandSkeleton extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: null, // Le bouton est désactivé pendant le chargement
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.grey[200],
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Cercle gris pour simuler l'image de la marque
//           CircleAvatar(
//             backgroundColor: Colors.grey[300],
//             radius: 20,
//           ),
//           SizedBox(width: 8), // Espacement entre le cercle et le texte
//           // Rectangle gris pour simuler le texte
//           Container(
//             width: 50,
//             height: 10,
//             color: Colors.grey[300],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class BrandSkeletonRow extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: List.generate(5, (index) {
//           return Padding(
//             padding: const EdgeInsets.only(
//                 right: 16), // Espacement entre les BrandSkeleton
//             child: BrandSkeleton(),
//           );
//         }),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class BrandSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: null, // Le bouton est désactivé pendant le chargement
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[200],
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Cercle gris pour simuler l'image de la marque
          CircleAvatar(
            backgroundColor: Colors.grey[300],
            radius: 20,
          ),
          SizedBox(width: 8), // Espacement entre le cercle et le texte
          // Rectangle gris pour simuler le texte
          Container(
            width: 50,
            height: 10,
            color: Colors.grey[300],
          ),
        ],
      ),
    );
  }
}

class BrandSkeletonRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(5, (index) {
        return Padding(
          padding: const EdgeInsets.only(
              right: 16), // Espacement entre les BrandSkeleton
          child: BrandSkeleton(),
        );
      }),
    );
  }
}
