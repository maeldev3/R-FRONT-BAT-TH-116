// import 'package:flutter/material.dart';
// import '../../../models/vehicle.dart';
// import '../../../screens/vehicule/VehicleDetailScreen.dart';
// import '../../../config.dart';

// class VehicleItem extends StatelessWidget {
//   final Vehicle vehicle;

//   const VehicleItem({Key? key, required this.vehicle}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: vehicle.images.isNotEmpty
//                 ? Image.network(
//                     vehicle.images[0].url,
//                     height: 120,
//                     width: 150,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return _buildSkeletonImage();
//                     },
//                   )
//                 : _buildSkeletonImage(), // Si aucune image n'est disponible
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   vehicle.marque ?? 'Marque non spécifiée',
//                   style: const TextStyle(
//                       fontWeight: FontWeight.bold, fontSize: 16),
//                   overflow: TextOverflow.ellipsis,
//                   maxLines: 1,
//                 ),
//                 const SizedBox(height: 5),
//                 Row(
//                   children: [
//                     const Icon(Icons.flash_on, color: Colors.blue),
//                     const SizedBox(width: 8),
//                     Text(vehicle.puissance ?? ''),
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     const Icon(Icons.star, color: Colors.yellow, size: 16),
//                     const SizedBox(width: 5),
//                     Text('${vehicle.modele ?? 0}'),
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       PageRouteBuilder(
//                         pageBuilder: (context, animation, secondaryAnimation) =>
//                             VehicleDetailScreen(vehicle: vehicle),
//                         transitionsBuilder:
//                             (context, animation, secondaryAnimation, child) {
//                           const begin = Offset(1.0, 0.0); // Commence à droite
//                           const end =
//                               Offset.zero; // Se termine à la position d'origine
//                           final tween = Tween(begin: begin, end: end);
//                           final offsetAnimation = animation.drive(tween);

//                           return SlideTransition(
//                             position: offsetAnimation,
//                             child: child, // La nouvelle page
//                           );
//                         },
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     foregroundColor: Colors.white,
//                     minimumSize:
//                         const Size(90, 40), // Ajuste la largeur et la hauteur
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 16), // Réduit les marges internes
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisSize:
//                         MainAxisSize.min, // S'adapte à la taille du contenu
//                     children: [
//                       Container(
//                         width: 40, // Largeur
//                         height: 16, // Hauteur
//                         alignment: Alignment
//                             .center, // Centre le texte dans le container
//                         child: const Text(
//                           'Détail',
//                           style: TextStyle(
//                             fontSize: 12, // Taille du texte
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           if (vehicle.status == null) const Icon(Icons.favorite_border),
//           if (vehicle.status == 'checked') const Icon(Icons.check),
//           if (vehicle.status == 'reparation') const Icon(Icons.build),
//           if (vehicle.status == 'vente') const Icon(Icons.shopping_cart),
//         ],
//       ),
//     );
//   }

//   Widget _buildSkeletonImage() {
//     return Container(
//       height: 120,
//       width: 150,
//       color: Colors.grey[300], // Couleur grise pour simuler le skeleton
//       child: Icon(
//         Icons.directions_car, // Icône par défaut
//         color: Colors.grey[600],
//         size: 60,
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../models/vehicle.dart';
import '../../../screens/vehicule/VehicleDetailScreen.dart';
import '../../../config.dart';

class VehicleItem extends StatelessWidget {
  final Vehicle vehicle;

  const VehicleItem({Key? key, required this.vehicle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: vehicle.images.isNotEmpty
                ? Image.network(
                    vehicle.images[0].url,
                    height: 120,
                    width: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _buildSkeletonImage();
                    },
                  )
                : _buildSkeletonImage(), // Si aucune image n'est disponible
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vehicle.marque ?? 'Marque non spécifiée',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.flash_on, color: Colors.blue),
                    const SizedBox(width: 8),
                    Text(vehicle.puissance ?? ''),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.yellow, size: 16),
                    const SizedBox(width: 5),
                    Text('${vehicle.modele ?? 0}'),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            VehicleDetailScreen(vehicle: vehicle),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          const begin = Offset(1.0, 0.0); // Commence à droite
                          const end =
                              Offset.zero; // Se termine à la position d'origine
                          final tween = Tween(begin: begin, end: end);
                          final offsetAnimation = animation.drive(tween);

                          return SlideTransition(
                            position: offsetAnimation,
                            child: child, // La nouvelle page
                          );
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    minimumSize:
                        const Size(90, 40), // Ajuste la largeur et la hauteur
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16), // Réduit les marges internes
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisSize:
                        MainAxisSize.min, // S'adapte à la taille du contenu
                    children: [
                      Container(
                        width: 40, // Largeur
                        height: 16, // Hauteur
                        alignment: Alignment
                            .center, // Centre le texte dans le container
                        child: const Text(
                          'Détail',
                          style: TextStyle(
                            fontSize: 12, // Taille du texte
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Affichage des icônes en fonction du statut du véhicule
          _getStatusIcon(vehicle.status),
        ],
      ),
    );
  }

  // Fonction pour obtenir l'icône correspondant au statut du véhicule
  Widget _getStatusIcon(String? status) {
    if (status == null) {
      return const Icon(Icons.favorite_border);
    } else if (status == 'controle') {
      return const Icon(Icons.check,
          color: Colors.green); // Icône "check" pour "checked"
    } else if (status == 'repare') {
      return const Icon(Icons.build,
          color: Colors.orange); // Icône "build" pour "reparation"
    } else if (status == 'vente') {
      return const Icon(Icons.shopping_cart,
          color: Colors.blue); // Icône "shopping_cart" pour "vente"
    }
    return const SizedBox(); // Si aucun statut ne correspond, ne rien afficher
  }

  // Fonction pour afficher une image "skeleton" par défaut en cas d'erreur de chargement de l'image
  Widget _buildSkeletonImage() {
    return Container(
      height: 120,
      width: 150,
      color: Colors.grey[300], // Couleur grise pour simuler le skeleton
      child: Icon(
        Icons.directions_car, // Icône par défaut
        color: Colors.grey[600],
        size: 60,
      ),
    );
  }
}
