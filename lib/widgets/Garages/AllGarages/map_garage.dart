// import 'package:flutter/material.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:latlong2/latlong.dart';
// import 'dart:convert';

// class StaticMapDialog extends StatelessWidget {
//   final String title;
//   final String message;
//   final double latitude;
//   final double longitude;

//   const StaticMapDialog({
//     Key? key,
//     required this.title,
//     required this.message,
//     required this.latitude,
//     required this.longitude,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text(title),
//       content: SizedBox(
//         width: double.maxFinite,
//         height: 300, // Fixe la hauteur de la carte
//         child: FlutterMap(
//           options: MapOptions(
//             initialCenter: LatLng(latitude, longitude),
//             initialZoom: 17,
//           ),
//           children: [
// TileLayer(
//   urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
//   subdomains: ['a', 'b', 'c'],
// ),
// MarkerLayer(
//   markers: [
//     Marker(
//       width: 30,
//       height: 30,
//       point: LatLng(latitude, longitude),
//       child: Container(
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           shape: BoxShape.circle,
//         ),
//         padding: const EdgeInsets.all(8),
//         child: SvgPicture.network(
//           'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
//           fit: BoxFit.cover,
//           width: 20,
//           height: 20,
//         ),
//       ),
//     ),
//   ],
// ),
//           ],
//         ),
//       ),
//       actions: <Widget>[
//         TextButton(
//           onPressed: () {
//             Navigator.of(context).pop(); // Fermer la boîte de dialogue
//           },
//           child: const Text('Fermer'),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:latlong2/latlong.dart';

class StaticMapDialog extends StatelessWidget {
  final String title;
  final String message;
  final double latitude;
  final double longitude;

  const StaticMapDialog({
    Key? key,
    required this.title,
    required this.message,
    required this.latitude,
    required this.longitude,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.maxFinite,
            height: 300, // Hauteur de la carte
            child: FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(latitude, longitude),
                initialZoom: 17,
              ),
              children: [
                // Utilisation de tuiles avec un style coloré
                TileLayer(
                  urlTemplate:
                      "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  subdomains: ['a', 'b', 'c'],
                ),

                MarkerLayer(
                  markers: [
                    Marker(
                      width: 30,
                      height: 30,
                      point: LatLng(latitude, longitude),
                      child: Container(
                        // decoration: const BoxDecoration(
                        //   color: Colors.white,
                        //   shape: BoxShape.circle,
                        // ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(8),
                        child: SvgPicture.network(
                          'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
                          fit: BoxFit.cover,
                          width: 24,
                          height: 24,
                          color: Colors.redAccent,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // Fermer la boîte de dialogue
          },
          child: const Text(
            'Fermer',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ),
      ],
    );
  }
}
