// import 'package:flutter/material.dart';
// import '../../config.dart';
// import '../../repositories/vehicle_repository.dart';
// import '../../models/vehicle.dart';
// import '../vehicule/VehicleDetailScreen.dart';

// class ListVehiculeScreen extends StatefulWidget {
//   const ListVehiculeScreen({Key? key}) : super(key: key);

//   @override
//   _ListVehiculeScreen createState() => _ListVehiculeScreen();
// }

// class _ListVehiculeScreen extends State<ListVehiculeScreen> {
//   final VehicleRepository vehicleRepository = VehicleRepository();
//   List<Vehicle> vehicles = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchVehicles();
//   }

//   void fetchVehicles() async {
//     setState(() {
//       isLoading = true;
//     });
//     try {
//       List<Vehicle> fetchedVehicles =
//           await vehicleRepository.fetchallVehicles();
//       setState(() {
//         vehicles = fetchedVehicles;
//         isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Erreur lors du chargement des véhicules : $error'),
//         ),
//       );
//     }
//   }

//   // Top rated vehicles list from the fetched data
//   Widget _buildVehicleList() {
//     return Column(
//       children: vehicles.map((vehicle) {
//         return _buildVehicleItem(
//             vehicle.marque ?? 'Marque non spécifiée',
//             vehicle.puissance,
//             vehicle.kilometrage,
//             vehicle.kilometrage != null
//                 ? '${vehicle.kilometrage} (${vehicle.puissance})'
//                 : 'Aucune évaluation disponible',
//             vehicle.images.isNotEmpty
//                 ? vehicle.images[0].url
//                 : AppConfig.defaultvehicule,
//             vehicle);
//       }).toList(),
//     );
//   }

//   Widget _buildVehicleItem(String marque, puissance, kilometrage, String rating,
//       String imageUrl, vehicle) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 16),
//       padding: EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.2),
//             spreadRadius: 2,
//             blurRadius: 5,
//             offset: Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           // Image de la voiture
//           ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Image.network(
//               imageUrl,
//               height: 120,
//               width: 150,
//               fit: BoxFit.cover,
//               errorBuilder: (context, error, stackTrace) {
//                 return Image.network(
//                   AppConfig.defaultvehicule,
//                   height: 100,
//                   width: 100,
//                   fit: BoxFit.cover,
//                 );
//               },
//             ),
//           ),
//           SizedBox(width: 10),

//           // Informations du véhicule
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   marque ?? "",
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                   maxLines: 1,
//                 ),

//                 SizedBox(height: 5),
//                 Row(
//                   children: [
//                     // Icône de puissance
//                     Icon(
//                       Icons.flash_on,
//                       color: Colors.blue,
//                       size: 20,
//                     ),
//                     SizedBox(width: 8),
//                     Text(
//                       puissance ?? "",
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.grey,
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                       maxLines: 1,
//                     ),
//                   ],
//                 ),

//                 SizedBox(height: 5),
//                 Row(
//                   children: [
//                     Icon(Icons.star, color: Colors.yellow, size: 16),
//                     SizedBox(width: 5),
//                     Text(
//                       '$kilometrage km',
//                       style: TextStyle(fontSize: 12),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 10),
//                 // Bouton "Buy Now"
//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) =>
//                             VehicleDetailScreen(vehicle: vehicle),
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     foregroundColor: Colors.white,
//                     minimumSize:
//                         Size(90, 40), // Ajuste la largeur et la hauteur
//                     padding: EdgeInsets.symmetric(
//                         horizontal: 16), // Réduit les marges internes
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisSize:
//                         MainAxisSize.min, // S'adapte à la taille du contenu
//                     children: [
//                       // Icône cœur
//                       Container(
//                         width: 40, // Largeur
//                         height: 16, // Hauteur
//                         alignment: Alignment
//                             .center, // Centre le texte dans le container
//                         child: Text(
//                           'Détail',
//                           style: TextStyle(
//                             fontSize: 12, // Taille du texte
//                           ),
//                         ),
//                       )

//                       // Icon(Icons.favorite, size: 20, color: Colors.white),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ),
//           SizedBox(width: 10),
//           Icon(Icons.favorite_border),
//           // Icon(Icons.favorite, size: 20, color: Colors.red),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Liste des Vehicules'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.add),
//             onPressed: () async {},
//           ),
//         ],
//       ),
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             padding: EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 isLoading
//                     ? Center(child: CircularProgressIndicator())
//                     : vehicles.isEmpty
//                         ? Center(child: Text('Aucun véhicule trouvé.'))
//                         : _buildVehicleList(),
//                 SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../repositories/vehicle_repository.dart';
import '../../models/vehicle.dart';
import '../../widgets/vehucle/list/vehicle_item.dart';

class ListVehicleScreen extends StatefulWidget {
  const ListVehicleScreen({Key? key}) : super(key: key);

  @override
  _ListVehicleScreenState createState() => _ListVehicleScreenState();
}

class _ListVehicleScreenState extends State<ListVehicleScreen> {
  final VehicleRepository vehicleRepository = VehicleRepository();
  List<Vehicle> vehicles = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchVehicles();
  }

  void fetchVehicles() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Vehicle> fetchedVehicles =
          await vehicleRepository.fetchallVehicles();
      setState(() {
        vehicles = fetchedVehicles;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des véhicules : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des véhicules'),
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.add),
          //   onPressed: () async {
          //     // Ajoutez ici votre logique d'ajout de véhicule
          //   },
          // ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isLoading)
                  Center(child: CircularProgressIndicator())
                else if (vehicles.isEmpty)
                  Center(child: Text('Aucun véhicule trouvé.'))
                else
                  ...vehicles
                      .map((vehicle) => VehicleItem(vehicle: vehicle))
                      .toList(),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
