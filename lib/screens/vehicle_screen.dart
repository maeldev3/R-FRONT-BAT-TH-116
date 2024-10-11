// import 'package:flutter/material.dart';
// import '../repositories/vehicle_repository.dart';
// import '../models/vehicle.dart';
// import './vehicule/VehicleDetailScreen.dart'; // Import the vehicle detail screen

// class VehicleScreen extends StatefulWidget {
//   const VehicleScreen({Key? key}) : super(key: key);

//   @override
//   _VehicleScreenState createState() => _VehicleScreenState();
// }

// class _VehicleScreenState extends State<VehicleScreen> {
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
//       List<Vehicle> fetchedVehicles = await vehicleRepository.fetchVehicles();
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

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Top Brand Section
//             _buildSectionTitle('Meilleure marque', () {}),
//             SizedBox(height: 10),
//             _buildBrandFilter(),

//             SizedBox(height: 20),

//             // Top Rated Section
//             _buildSectionTitle('Meilleur tarif', () {}),
//             SizedBox(height: 10),
//             isLoading
//                 ? Center(child: CircularProgressIndicator())
//                 : vehicles.isEmpty
//                     ? Center(child: Text('Aucun véhicule trouvé.'))
//                     : _buildVehicleList(),

//             SizedBox(height: 20),

//             // Luxury Cars Section
//             _buildSectionTitle('Voitures de luxe', () {}),
//             _buildLuxuryVehicleList(),
//           ],
//         ),
//       ),
//     );
//   }

//   // Helper widget for section titles
//   Widget _buildSectionTitle(String title, VoidCallback onSeeAll) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           title,
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         GestureDetector(
//           onTap: onSeeAll,
//           child: Text(
//             'Voir Tout',
//             style: TextStyle(color: Colors.blue),
//           ),
//         ),
//       ],
//     );
//   }

//   // Top brand filter buttons
//   Widget _buildBrandFilter() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _buildBrandButton('All'),
//         _buildBrandButton('Mercedes'),
//         _buildBrandButton('Audi'),
//         _buildBrandButton('Tesla'),
//       ],
//     );
//   }

//   Widget _buildBrandButton(String brand) {
//     return ElevatedButton(
//       onPressed: () {},
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.grey[200], // background color
//         foregroundColor: Colors.black, // text color
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       child: Text(brand),
//     );
//   }

//   // Top rated vehicles list from the fetched data
//   Widget _buildVehicleList() {
//     return Column(
//       children: vehicles.map((vehicle) {
//         return _buildVehicleItem(
//             vehicle.marque ?? 'Marque non spécifiée',
//             vehicle.modele,
//             vehicle.kilometrage != null
//                 ? '${vehicle.kilometrage} (${vehicle.annee})'
//                 : 'Aucune évaluation disponible',
//             vehicle.images.isNotEmpty
//                 ? vehicle.images[0].url
//                 : 'assets/images/car.jpg',
//             vehicle);
//       }).toList(),
//     );
//   }

//   // Vehicle item card
//   Widget _buildVehicleItem(
//       String name, price, String rating, String imageUrl, vehicle) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 2,
//       child: Row(
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Image.network(
//               imageUrl,
//               height: 100,
//               width: 100,
//               fit: BoxFit.cover,
//               errorBuilder: (context, error, stackTrace) {
//                 return Image.network(
//                   'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg', // Chemin de votre image par défaut
//                   height: 100,
//                   width: 100,
//                   fit: BoxFit.cover,
//                 );
//               },
//             ),
//           ),
//           SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(name,
//                     style:
//                         TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                 SizedBox(height: 5),
//                 Text('$price',
//                     style: TextStyle(fontSize: 14, color: Colors.grey)),
//                 SizedBox(height: 5),
//                 Row(
//                   children: [
//                     Icon(Icons.star, color: Colors.yellow, size: 16),
//                     SizedBox(width: 5),
//                     Text(rating, style: TextStyle(fontSize: 12)),
//                   ],
//                 ),
//                 SizedBox(height: 10),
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
//                   child: Text('Détail'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey[200], // background color
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//           Icon(Icons.favorite_border),
//           SizedBox(width: 10),
//         ],
//       ),
//     );
//   }

//   // Luxury vehicles list (if any can be fetched similarly)
//   Widget _buildLuxuryVehicleList() {
//     return Column(
//       children: [
//         _buildVehicleItem(
//             'Audi Q7',
//             '6,00,000',
//             '4.8 (200 reviews)',
//             'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
//             'x'),
//         SizedBox(height: 10),
//         _buildVehicleItem(
//             'Porsche Panamera',
//             '7,00,000',
//             '4.9 (100 reviews)',
//             'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
//             'q'),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:animated_radial_menu/animated_radial_menu.dart'; // Importer le package
import '../repositories/vehicle_repository.dart';
import '../models/vehicle.dart';
import './vehicule/VehicleDetailScreen.dart';
import '../screens/vehicule/add_vehicule_screen.dart';

class VehicleScreen extends StatefulWidget {
  const VehicleScreen({Key? key}) : super(key: key);

  @override
  _VehicleScreenState createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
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
      List<Vehicle> fetchedVehicles = await vehicleRepository.fetchVehicles();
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
      backgroundColor: Colors.white,
      body: Stack(
        // Utilisez Stack pour superposer le menu radial
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Brand Section
                _buildSectionTitle('Meilleure marque', () {}),
                SizedBox(height: 10),
                _buildBrandFilter(),
                SizedBox(height: 20),

                // Top Rated Section
                _buildSectionTitle('Meilleur tarif', () {}),
                SizedBox(height: 10),
                isLoading
                    ? Center(child: CircularProgressIndicator())
                    : vehicles.isEmpty
                        ? Center(child: Text('Aucun véhicule trouvé.'))
                        : _buildVehicleList(),
                SizedBox(height: 20),

                // Luxury Cars Section
                _buildSectionTitle('Voitures de luxe', () {}),
                _buildLuxuryVehicleList(),
              ],
            ),
          ),

          // Ajouter le menu radial
          Positioned(
            bottom: -90,
            right: 30,
            child: RadialMenu(
              children: [
                RadialButton(
                  icon: Icon(Icons.add),
                  buttonColor: Colors.teal,
                  onPress: () {
                    // Action pour créer une voiture
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => AddVehicleScreen()),
                    );
                  },
                ),
                RadialButton(
                  icon: Icon(Icons.garage),
                  buttonColor: Colors.green,
                  onPress: () {
                    // Action pour accéder au garage
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => GarageScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for section titles
  Widget _buildSectionTitle(String title, VoidCallback onSeeAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: Text(
            'Voir Tout',
            style: TextStyle(color: Colors.blue),
          ),
        ),
      ],
    );
  }

  // Top brand filter buttons
  Widget _buildBrandFilter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildBrandButton('All'),
        _buildBrandButton('Mercedes'),
        _buildBrandButton('Audi'),
        _buildBrandButton('Tesla'),
      ],
    );
  }

  Widget _buildBrandButton(String brand) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[200], // background color
        foregroundColor: Colors.black, // text color
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(brand),
    );
  }

  // Top rated vehicles list from the fetched data
  Widget _buildVehicleList() {
    return Column(
      children: vehicles.map((vehicle) {
        return _buildVehicleItem(
            vehicle.marque ?? 'Marque non spécifiée',
            vehicle.modele,
            vehicle.kilometrage != null
                ? '${vehicle.kilometrage} (${vehicle.annee})'
                : 'Aucune évaluation disponible',
            vehicle.images.isNotEmpty
                ? vehicle.images[0].url
                : 'assets/images/car.jpg',
            vehicle);
      }).toList(),
    );
  }

  // Vehicle item card
  Widget _buildVehicleItem(
      String name, price, String rating, String imageUrl, vehicle) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              height: 100,
              width: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg', // Chemin de votre image par défaut
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 5),
                Text('$price',
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.yellow, size: 16),
                    SizedBox(width: 5),
                    Text(rating, style: TextStyle(fontSize: 12)),
                  ],
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            VehicleDetailScreen(vehicle: vehicle),
                      ),
                    );
                  },
                  child: Text('Détail'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200], // background color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                )
              ],
            ),
          ),
          Icon(Icons.favorite_border),
          SizedBox(width: 10),
        ],
      ),
    );
  }

  // Luxury vehicles list (if any can be fetched similarly)
  Widget _buildLuxuryVehicleList() {
    return Column(
      children: [
        _buildVehicleItem(
            'Audi Q7',
            '6,00,000',
            '4.8 (200 reviews)',
            'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
            'x'),
        SizedBox(height: 10),
        _buildVehicleItem(
            'Porsche Panamera',
            '7,00,000',
            '4.9 (100 reviews)',
            'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
            'q'),
      ],
    );
  }
}

class GarageScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Garage")),
      body: Center(child: Text("Écran du garage")),
    );
  }
}
