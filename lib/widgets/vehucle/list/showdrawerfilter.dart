// import 'package:flutter/material.dart';

// void _showFilterDrawer(BuildContext context) {
//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     builder: (BuildContext context) {
//       return DraggableScrollableSheet(
//         expand: false,
//         initialChildSize: 0.9, // Pour couvrir 90% de l'écran
//         builder: (context, scrollController) {
//           return Container(
//             padding: EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Tous les filtres',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     IconButton(
//                       icon: Icon(Icons.close),
//                       onPressed: () {
//                         Navigator.of(context).pop();
//                       },
//                     ),
//                   ],
//                 ),
//                 Expanded(
//                   child: SingleChildScrollView(
//                     controller: scrollController,
//                     child: Column(
//                       children: [
//                         _buildFilterSection(
//                           'Catégorie',
//                           ['Voitures', 'Motos', 'Camions'],
//                         ),
//                         _buildPriceRange(),
//                         _buildFilterSection(
//                           'Marque',
//                           ['AUDI', 'BMW', 'CITROEN', 'FIAT'],
//                         ),
//                         _buildYearRange(),
//                         _buildFilterSection(
//                           'Type de véhicule',
//                           ['4x4', 'SUV', 'Berline', 'Cabriolet'],
//                         ),
//                         _buildFilterSection(
//                           'Carburant',
//                           ['Essence', 'Diesel', 'Hybride', 'Électrique'],
//                         ),
//                         _buildFilterSection(
//                           'Boîte de vitesse',
//                           ['Manuelle', 'Automatique'],
//                         ),
//                         _buildMileageRange(),
//                         _buildFilterSection(
//                           'Crit’air',
//                           ['0', '1', '2', '3'],
//                         ),
//                         _buildPowerRange(),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () {
//                           // Logique pour effacer les filtres
//                         },
//                         child: Text('Tout Effacer'),
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           // Logique pour appliquer les filtres
//                           Navigator.of(context).pop();
//                         },
//                         child: Text('Rechercher'),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           );
//         },
//       );
//     },
//   );
// }

// Widget _buildFilterSection(String title, List<String> options) {
//   return ExpansionTile(
//     title: Text(title),
//     children: options.map((option) {
//       return CheckboxListTile(
//         title: Text(option),
//         value: false, // Ajouter la logique pour gérer l'état des cases
//         onChanged: (bool? value) {
//           // Logique pour changer l'état de l'option
//         },
//       );
//     }).toList(),
//   );
// }

// Widget _buildPriceRange() {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text('Prix'),
//       Row(
//         children: [
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(labelText: 'Minimum €'),
//               keyboardType: TextInputType.number,
//             ),
//           ),
//           SizedBox(width: 10),
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(labelText: 'Maximum €'),
//               keyboardType: TextInputType.number,
//             ),
//           ),
//         ],
//       ),
//     ],
//   );
// }

// Widget _buildYearRange() {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text('Année-Modèle'),
//       Row(
//         children: [
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(labelText: 'Minimum'),
//               keyboardType: TextInputType.number,
//             ),
//           ),
//           SizedBox(width: 10),
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(labelText: 'Maximum'),
//               keyboardType: TextInputType.number,
//             ),
//           ),
//         ],
//       ),
//     ],
//   );
// }

// Widget _buildMileageRange() {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text('Kilométrage'),
//       Row(
//         children: [
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(labelText: 'Minimum km'),
//               keyboardType: TextInputType.number,
//             ),
//           ),
//           SizedBox(width: 10),
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(labelText: 'Maximum km'),
//               keyboardType: TextInputType.number,
//             ),
//           ),
//         ],
//       ),
//     ],
//   );
// }

// Widget _buildPowerRange() {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text('Puissance DIN'),
//       Row(
//         children: [
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(labelText: 'Minimum ch'),
//               keyboardType: TextInputType.number,
//             ),
//           ),
//           SizedBox(width: 10),
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(labelText: 'Maximum ch'),
//               keyboardType: TextInputType.number,
//             ),
//           ),
//         ],
//       ),
//     ],
//   );
// }
