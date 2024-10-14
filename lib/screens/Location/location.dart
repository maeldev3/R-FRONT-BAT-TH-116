// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// class Location extends StatelessWidget {
//   const Location({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter OpenStreetMap Demo',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const MapScreen(),
//     );
//   }
// }

// class MapScreen extends StatelessWidget {
//   const MapScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Emplacement des garages'),
//       ),
//       body: FlutterMap(
//         options: MapOptions(
//           initialCenter: LatLng(48.8566, 2.3522), // Coordonnées de Paris
//           // zoom: 13.0,
//         ),
//         children: [
//           TileLayer(
//             urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
//             subdomains: ['a', 'b', 'c'],
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/screens/Garages/garage_detail_screen.dart';
import 'package:automoto/screens/Garages/garage_list_screen.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';

class Location extends StatelessWidget {
  const Location({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter OpenStreetMap Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late Future<List<Garage>> futureGarages;

  @override
  void initState() {
    super.initState();
    futureGarages =
        GaragesService().fetchAllGarages(); // Récupère la liste des garages
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => GaragesListScreen()));
          },
        ),
        title: Text(
          "Localisation",
          style: GoogleFonts.nunito(
              color: Colors.black, fontSize: 22, fontWeight: FontWeight.w500),
        ),
        actions: [
          IconButton(
            onPressed: null,
            icon: Icon(
              Icons.favorite_outline_rounded,
              color: Colors.black,
              size: 20,
            ),
          ),
          IconButton(
            onPressed: () {
              // Redirection vers une nouvelle page lorsque l'utilisateur clique sur l'icône place
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Location(),
                ),
              );
            },
            icon: Icon(
              Icons.place,
              color: Colors.black,
              size: 20,
            ),
          )
        ],
      ),
      body: FutureBuilder<List<Garage>>(
        future: futureGarages,
        builder: (context, snapshot) {
          // Si les données sont en cours de chargement
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Si une erreur survient lors de la récupération des données
          else if (snapshot.hasError) {
            return Center(
              child: Text("Erreur de chargement : ${snapshot.error}"),
            );
          }

          // Si les données sont bien récupérées et qu'il y a des garages
          else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            List<Garage> garages = snapshot.data!;

            // Liste des marqueurs pour les garages ayant des coordonnées valides
            List<Marker> markers = garages
                .where((garage) =>
                    garage.latitude != null && garage.longitude != null)
                .map((garage) {
              return Marker(
                width: 80.0,
                height: 80.0,
                point: LatLng(
                  garage.latitude!, // Utilisation directe du double
                  garage.longitude!,
                ),
                child: GestureDetector(
                  onTap: () {
                    // Naviguer vers l'écran de détail du garage
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => GarageDetailScreen(
                            garage: garage), // Passer le garage ici
                      ),
                    );
                  },
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 40.0,
                  ),
                ), // Utilisation de `child` ici au lieu de `builder`
              );
            }).toList();

            return FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(43.718263, 7.238030),
                initialZoom: 13.0,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  subdomains: ['a', 'b', 'c'],
                ),
                MarkerLayer(markers: markers), // Ajout des marqueurs ici
              ],
            );
          }

          // Si aucune donnée n'est disponible
          else {
            return const Center(child: Text("Aucun garage disponible."));
          }
        },
      ),
    );
  }
}
