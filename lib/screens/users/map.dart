// import 'package:automoto/services/auth_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:latlong2/latlong.dart'; // Assurez-vous d'ajouter cette dépendance dans votre pubspec.yaml
// import 'dart:convert';

// // class MapPage extends StatelessWidget {
// // const MapPage({Key? key}) : super(key: key);
// class MapPage extends StatefulWidget {
//   @override
//   _MapPage createState() => _MapPage();
// }

// class _MapPage extends State<MapPage> {
//   Map<String, dynamic>? currentUser;
//   LatLng? userCoordinates; // Stocke les coordonnées de l'utilisateur

//   @override
//   void initState() {
//     super.initState();
//     _loadUserInfo();
//     print('ae------------------------------------');
//   }

//   Future<void> _loadUserInfo() async {
//     try {
//       final authService =
//           AuthService(); // Assurez-vous que cette classe est bien définie
//       final user = await authService.getUser();
//       setState(() {
//         currentUser = user; // Met à jour l'état avec l'utilisateur chargé
//         print(currentUser);
//         if (currentUser!['longitude'] != null &&
//             currentUser!['latitude'] != null) {
//           // Convertir en double pour garantir que ce sont des valeurs décimales
//           double longitude =
//               double.tryParse(currentUser!['longitude'].toString()) ?? 0.0;
//           double latitude =
//               double.tryParse(currentUser!['latitude'].toString()) ?? 0.0;

//           userCoordinates = LatLng(
//               longitude, latitude); // Latitude en premier, puis Longitude
//           // print('Longitude: $longitude, Latitude: $latitude');
//         }

//         print(userCoordinates);

//       });
//     } catch (error) {
//       debugPrint(
//           "Erreur lors du chargement des informations utilisateur : $error");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: const Text('Carte avec Tuiles et Marqueurs'),
//         ),
//         body: FlutterMap(
//           options: MapOptions(
//             initialCenter: userCoordinates ?? LatLng(49.635843, -1.282196),
//             initialZoom: 8.0,
//           ),
//           children: [
//             TileLayer(
//                 urlTemplate:
//                     "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//                 subdomains: ['a', 'b', 'c']),
//             MarkerLayer(markers: [
//               if (userCoordinates != null)
//                 Marker(
//                   width: 30,
//                   height: 30,
//                   point: userCoordinates!,
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     padding: EdgeInsets.all(8),
//                     child: SvgPicture.network(
//                       'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
//                       fit: BoxFit.cover,
//                       width: 20,
//                       height: 20,
//                     ),
//                   ),
//                 ),
//               // Marker(
//               //   width: 30,
//               //   height: 30,
//               //   point: LatLng(41.0973412, 29.0005743),
//               //   child: Container(
//               //     decoration: BoxDecoration(
//               //       color: Colors.white,
//               //       shape: BoxShape.circle,
//               //     ),
//               //     padding: EdgeInsets.all(8),
//               //     child: SvgPicture.network(
//               //       'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
//               //       fit: BoxFit.cover,
//               //       width: 20,
//               //       height: 20,
//               //     ),
//               //   ),
//               // ),
//               // Marker(
//               //   width: 30,
//               //   height: 30,
//               //   point: LatLng(40.9239525, 29.1231561),
//               //   child: Container(
//               //     decoration: BoxDecoration(
//               //       color: Colors.white,
//               //       shape: BoxShape.circle,
//               //     ),
//               //     padding: EdgeInsets.all(8),
//               //     child: SvgPicture.network(
//               //       'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
//               //       fit: BoxFit.cover,
//               //       width: 20,
//               //       height: 20,
//               //     ),
//               //   ),
//               // ),
//             ])
//           ],
//         ));
//   }
// }

// import 'package:automoto/services/auth_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:latlong2/latlong.dart'; // Assurez-vous d'ajouter cette dépendance dans votre pubspec.yaml
// import 'dart:convert';

// class MapPage extends StatefulWidget {
//   @override
//   _MapPage createState() => _MapPage();
// }

// class _MapPage extends State<MapPage> {
//   Map<String, dynamic>? currentUser;
//   num? lat;
//   num? lng;

//   List<Map<String, double>> coordinates = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadUserInfo();
//   }

//   Future<void> _loadUserInfo() async {
//     try {
//       final authService = AuthService();
//       final user = await authService.getUser();
//       setState(() {
//         currentUser = user;
//         print(currentUser);

//         if (currentUser != null &&
//             currentUser!.containsKey('longitude') &&
//             currentUser!.containsKey('latitude')) {
//           lng = double.tryParse(currentUser!['longitude'].toString()) ?? 0.0;
//           lat = double.tryParse(currentUser!['latitude'].toString()) ?? 0.0;

//           print('Latitude: $lat, Longitude: $lng');
//         }
//         if (currentUser!.containsKey('coordinates')) {
//           lat = double.tryParse(currentUser!['latitude'].toString()) ?? 0.0;
//         }
//       });
//     } catch (error) {
//       debugPrint(
//           "Erreur lors du chargement des informations utilisateur : $error");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Carte avec Tuiles et Marqueurs'),
//       ),
//       body: FlutterMap(
//         options: MapOptions(
//           initialCenter: lat != null && lng != null
//               ? LatLng(lat!.toDouble(), lng!.toDouble())
//               : LatLng(46.854328, -18.7771924),
//           // initialCenter: LatLng(lat!.toDouble(), lng!.toDouble()),
//           initialZoom: 8.0,
//         ),
//         children: [
//           TileLayer(
//             urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//             subdomains: ['a', 'b', 'c'],
//           ),
//           MarkerLayer(
//             markers: [
//               Marker(
//                 width: 30,
//                 height: 30,
//                 // point: LatLng(46.778855, -1.767889),
//                 point: LatLng(lat!.toDouble(), lng!.toDouble()),

//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     shape: BoxShape.circle,
//                   ),
//                   padding: EdgeInsets.all(8),
//                   child: SvgPicture.network(
//                     'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
//                     fit: BoxFit.cover,
//                     width: 20,
//                     height: 20,
//                   ),
//                 ),
//               ),
//               ...coordinates.map((coord) {
//                 return Marker(
//                   width: 30,
//                   height: 30,
//                   point: LatLng(coord['latitude']!, coord['longitude']!),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     padding: EdgeInsets.all(8),
//                     child: SvgPicture.network(
//                       'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
//                       fit: BoxFit.cover,
//                       width: 20,
//                       height: 20,
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:automoto/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:latlong2/latlong.dart';
import 'dart:convert';

class MapPage extends StatefulWidget {
  @override
  _MapPage createState() => _MapPage();
}

class _MapPage extends State<MapPage> {
  Map<String, dynamic>? currentUser;
  num? lat;
  num? lng;

  List<Map<String, double>> coordinates = [];

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  Future<void> _loadUserInfo() async {
    try {
      final authService = AuthService();
      final user = await authService.getUser();
      setState(() {
        currentUser = user;
        print(currentUser);

        // Récupérer la latitude et la longitude de l'utilisateur
        if (currentUser != null &&
            currentUser!.containsKey('longitude') &&
            currentUser!.containsKey('latitude')) {
          lng = double.tryParse(currentUser!['longitude'].toString()) ?? 0.0;
          lat = double.tryParse(currentUser!['latitude'].toString()) ?? 0.0;
        }

        // Vérification si les coordonnées sont une chaîne JSON
        if (currentUser != null && currentUser!.containsKey('coordinates')) {
          var coordData = currentUser!['coordinates'];

          // Si coordData est une chaîne JSON, nous devons la décoder
          if (coordData is String) {
            var coordList = json.decode(coordData) as List<dynamic>;
            coordinates = coordList
                .map((coord) => {
                      'latitude': coord['latitude'] as double,
                      'longitude': coord['longitude'] as double
                    })
                .toList();
          } else if (coordData is List) {
            coordinates = coordData
                .map((coord) => {
                      'latitude': coord['latitude'] as double,
                      'longitude': coord['longitude'] as double
                    })
                .toList();
          }

          print('Coordinates: $coordinates');
        }
      });
    } catch (error) {
      debugPrint(
          "Erreur lors du chargement des informations utilisateur : $error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carte avec Tuiles et Marqueurs'),
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: lat != null && lng != null
              ? LatLng(lat!.toDouble(), lng!.toDouble())
              : LatLng(46.854328, -18.7771924),
          initialZoom: 8.0,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
            subdomains: ['a', 'b', 'c'],
          ),
          MarkerLayer(
            markers: [
              Marker(
                width: 30,
                height: 30,
                point: LatLng(lat!.toDouble(), lng!.toDouble()),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(8),
                  child: SvgPicture.network(
                    'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
                    fit: BoxFit.cover,
                    width: 20,
                    height: 20,
                  ),
                ),
              ),
              ...coordinates.map((coord) {
                return Marker(
                  width: 30,
                  height: 30,
                  point: LatLng(coord['latitude']!, coord['longitude']!),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    padding: EdgeInsets.all(8),
                    child: SvgPicture.network(
                      'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
                      fit: BoxFit.cover,
                      width: 20,
                      height: 20,
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ],
      ),
    );
  }
}
