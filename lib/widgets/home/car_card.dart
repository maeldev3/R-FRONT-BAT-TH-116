import 'package:flutter/material.dart';
import '../../config.dart';

class CarCard extends StatelessWidget {
  const CarCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  AppConfig.defaultvehicule,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Icon(Icons.favorite, color: Colors.red),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Hyundai Verna',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$25.00/hr',
                  style: TextStyle(fontSize: 16, color: Colors.blue),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.settings, size: 16),
                SizedBox(width: 4),
                Text('Manuelle'),
                SizedBox(width: 16),
                Icon(Icons.local_gas_station, size: 16),
                SizedBox(width: 4),
                Text('Essence'),
                SizedBox(width: 16),
                Icon(Icons.airline_seat_recline_extra, size: 16),
                SizedBox(width: 4),
                Text('5 places'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import '../../config.dart';

// class CarCard extends StatelessWidget {
//   const CarCard({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 5, // Ajout d'une ombre pour la profondeur
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(15), // Légèrement plus arrondi
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Image avec icône Favori
//             Stack(
//               children: [
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(15),
//                   child: Image.network(
//                     AppConfig.defaultvehicule,
//                     width: double.infinity,
//                     height: 200,
//                     fit: BoxFit.cover,
//                     loadingBuilder: (context, child, loadingProgress) {
//                       if (loadingProgress == null) return child;
//                       return Center(
//                         child: CircularProgressIndicator(),
//                       );
//                     },
//                   ),
//                 ),
//                 Positioned(
//                   right: 12,
//                   top: 12,
//                   child: CircleAvatar(
//                     backgroundColor: Colors.white.withOpacity(0.8),
//                     child: Icon(Icons.favorite, color: Colors.red),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),

//             // Nom et Prix
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Hyundai Verna',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 Text(
//                   '\$25.00/hr',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blue.shade700,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 8),

//             // Détails du véhicule (transmission, carburant, places)
//             Row(
//               children: [
//                 _buildCarDetail(Icons.settings, 'Manuelle'),
//                 SizedBox(width: 16),
//                 _buildCarDetail(Icons.local_gas_station, 'Essence'),
//                 SizedBox(width: 16),
//                 _buildCarDetail(Icons.airline_seat_recline_extra, '5 places'),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Fonction pour créer les détails du véhicule avec des icônes
//   Widget _buildCarDetail(IconData icon, String label) {
//     return Row(
//       children: [
//         Icon(icon, size: 18, color: Colors.grey.shade700),
//         SizedBox(width: 4),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 14,
//             color: Colors.black54,
//           ),
//         ),
//       ],
//     );
//   }
// }
