// import 'package:flutter/material.dart';
// import 'package:shimmer/shimmer.dart';

// class GarageSkeleton extends StatelessWidget {
//   const GarageSkeleton({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//       child: Shimmer.fromColors(
//         baseColor: Colors.grey[300]!,
//         highlightColor: Colors.grey[100]!,
//         child: Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(12),
//             color: Colors.grey[300],
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.withOpacity(0.4),
//                 spreadRadius: 2,
//                 blurRadius: 5,
//                 offset: Offset(0, 3),
//               ),
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 height: 180,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[400],
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Ligne du titre
//                     Container(
//                       width: 150,
//                       height: 20,
//                       color: Colors.grey[400],
//                     ),
//                     SizedBox(height: 8),
//                     // Ligne sous-titre
//                     Container(
//                       width: 100,
//                       height: 15,
//                       color: Colors.grey[300],
//                     ),
//                     SizedBox(height: 16),
//                     // Ligne d'informations (adresse et téléphone)
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Container(
//                           width: 140,
//                           height: 14,
//                           color: Colors.grey[300],
//                         ),
//                         Container(
//                           width: 80,
//                           height: 14,
//                           color: Colors.grey[300],
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 10),
//                     // Icônes d'étoiles de notation
//                     Row(
//                       children: List.generate(
//                         5,
//                         (index) => Padding(
//                           padding: const EdgeInsets.only(right: 4.0),
//                           child: Icon(
//                             Icons.star,
//                             size: 18,
//                             color: Colors.grey[300],
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 10),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class GarageSkeleton extends StatefulWidget {
//   const GarageSkeleton({Key? key}) : super(key: key);

//   @override
//   _GarageSkeletonState createState() => _GarageSkeletonState();
// }

// class _GarageSkeletonState extends State<GarageSkeleton>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<Color?> _colorAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(seconds: 2),
//       vsync: this,
//     )..repeat(reverse: true);

//     _colorAnimation = ColorTween(
//       begin: Colors.grey[300],
//       end: Colors.grey[100],
//     ).animate(_controller);
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//       child: AnimatedBuilder(
//         animation: _colorAnimation,
//         builder: (context, child) {
//           return Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(12),
//               color: _colorAnimation.value,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.4),
//                   spreadRadius: 2,
//                   blurRadius: 5,
//                   offset: Offset(0, 3),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Placeholder de l'image
//                 Container(
//                   height: 180,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: _colorAnimation.value,
//                     borderRadius:
//                         BorderRadius.vertical(top: Radius.circular(12)),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Titre placeholder
//                       Container(
//                         width: 180,
//                         height: 20,
//                         decoration: BoxDecoration(
//                           color: _colorAnimation.value,
//                           borderRadius: BorderRadius.circular(4),
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       // Sous-titre placeholder
//                       Container(
//                         width: 100,
//                         height: 15,
//                         decoration: BoxDecoration(
//                           color: _colorAnimation.value,
//                           borderRadius: BorderRadius.circular(4),
//                         ),
//                       ),
//                       SizedBox(height: 16),
//                       // Informations placeholder
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             width: 120,
//                             height: 14,
//                             decoration: BoxDecoration(
//                               color: _colorAnimation.value,
//                               borderRadius: BorderRadius.circular(4),
//                             ),
//                           ),
//                           Container(
//                             width: 80,
//                             height: 14,
//                             decoration: BoxDecoration(
//                               color: _colorAnimation.value,
//                               borderRadius: BorderRadius.circular(4),
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 10),
//                       // Placeholder étoiles de notation
//                       Row(
//                         children: List.generate(
//                           5,
//                           (index) => Padding(
//                             padding: const EdgeInsets.only(right: 4.0),
//                             child: Icon(
//                               Icons.star,
//                               size: 18,
//                               color: _colorAnimation.value,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class GarageSkeleton extends StatelessWidget {
  const GarageSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey[300], // Couleur de fond pour le skeleton
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.4),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Placeholder de l'image
            Container(
              height: 180,
              width: double.infinity,
              color: Colors.grey[400], // Couleur pour simuler l'image
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre placeholder
                  Container(
                    width: 180,
                    height: 20,
                    color: Colors.grey[400], // Couleur pour le titre
                  ),
                  SizedBox(height: 10),
                  // Sous-titre placeholder
                  Container(
                    width: 100,
                    height: 15,
                    color: Colors.grey[300], // Couleur pour le sous-titre
                  ),
                  SizedBox(height: 16),
                  // Informations placeholder
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 120,
                        height: 14,
                        color: Colors.grey[300], // Couleur pour les infos
                      ),
                      Container(
                        width: 80,
                        height: 14,
                        color: Colors.grey[300], // Couleur pour les infos
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Placeholder étoiles de notation
                  Row(
                    children: List.generate(
                      5,
                      (index) => Padding(
                        padding: const EdgeInsets.only(right: 4.0),
                        child: Icon(
                          Icons.star,
                          size: 18,
                          color: Colors.grey[300], // Couleur pour les étoiles
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
