// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// class MapWithUserList extends StatefulWidget {
//   @override
//   _MapWithUserListState createState() => _MapWithUserListState();
// }

// class _MapWithUserListState extends State<MapWithUserList> {
//   // Contrôleur pour manipuler la carte
//   final MapController mapController = MapController();

//   // Liste des utilisateurs avec leurs informations
//   final List<Map<String, dynamic>> userList = [
//     {
//       "name": "Entreprise A",
//       "address": "12 rue de Paris",
//       "location": LatLng(48.8566, 2.3522), // Position à Paris
//     },
//     {
//       "name": "Entreprise B",
//       "address": "45 avenue de Lyon",
//       "location": LatLng(45.764, 4.8357), // Position à Lyon
//     },
//     {
//       "name": "Entreprise C",
//       "address": "67 boulevard de Marseille",
//       "location": LatLng(43.2965, 5.3698), // Position à Marseille
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Dizaine Professionnelle"),
//       ),
//       body: Column(
//         children: [
//           // Carte OpenStreetMap avec flutter_map
//           Expanded(
//             flex: 2,
//             child: FlutterMap(
//               mapController: mapController, // Utilisation du MapController
//               options: MapOptions(
//                 center: LatLng(
//                     46.603354, 1.888334), // Position centrale de la France
//                 zoom: 6.0,
//               ),
//               layers: [
//                 TileLayerOptions(
//                   urlTemplate:
//                       "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   subdomains: ['a', 'b', 'c'],
//                 ),
//                 MarkerLayerOptions(
//                   markers: _buildMarkers(),
//                 ),
//               ],
//             ),
//           ),
//           // Liste des utilisateurs
//           Expanded(
//             flex: 3,
//             child: ListView.builder(
//               itemCount: userList.length,
//               itemBuilder: (context, index) {
//                 final user = userList[index];
//                 return ListTile(
//                   leading: const Icon(Icons.location_on, color: Colors.blue),
//                   title: Text(user["name"]),
//                   subtitle: Text(user["address"]),
//                   onTap: () {
//                     // Déplacer la carte vers la position sélectionnée
//                     mapController.move(user["location"], 14.0);
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Créer des marqueurs pour chaque utilisateur
//   List<Marker> _buildMarkers() {
//     return userList.map((user) {
//       return Marker(
//         point: user["location"],
//         builder: (ctx) => Icon(Icons.location_on, color: Colors.red),
//       );
//     }).toList();
//   }
// }
