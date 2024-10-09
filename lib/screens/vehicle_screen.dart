// import 'package:flutter/material.dart';
// import '../repositories/vehicle_repository.dart';
// import '../models/vehicle.dart';
// import './vehicule/VehicleDetailScreen.dart'; // Importer la nouvelle page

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
//       appBar: AppBar(
//         title: const Text('Liste des véhicules'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: fetchVehicles,
//           ),
//         ],
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : vehicles.isEmpty
//               ? const Center(child: Text('Aucun véhicule trouvé.'))
//               : GridView.builder(
//                   padding: const EdgeInsets.all(16.0),
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2, // Nombre de colonnes dans la grille
//                     crossAxisSpacing:
//                         16.0, // Espacement horizontal entre les cartes
//                     mainAxisSpacing:
//                         16.0, // Espacement vertical entre les cartes
//                   ),
//                   itemCount: vehicles.length,
//                   itemBuilder: (context, index) {
//                     final vehicle = vehicles[index];
//                     return GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 VehicleDetailScreen(vehicle: vehicle),
//                           ),
//                         );
//                       },
//                       child: Card(
//                         clipBehavior: Clip.antiAlias,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: <Widget>[
//                             AspectRatio(
//                               aspectRatio: 18.0 / 11.0,
//                               child: Image.network(
//                                 vehicle.images.isNotEmpty
//                                     ? vehicle.images[0].url
//                                     : 'https://via.placeholder.com/150',
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.fromLTRB(
//                                   16.0, 12.0, 16.0, 8.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: <Widget>[
//                                   Text(
//                                     vehicle.marque ?? 'Marque non spécifiée',
//                                     style: const TextStyle(
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                   const SizedBox(height: 8.0),
//                                   Text(vehicle.modele ?? 'Modèle non spécifié'),
//                                   const SizedBox(height: 8.0),
//                                   Text(
//                                     'Client : ${vehicle.client?.name ?? 'Nom client non spécifié'}',
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import './vehicule/VehicleDetailScreen.dart';
// import '../models/vehicle.dart';

// class VehicleScreen extends StatefulWidget {
//   const VehicleScreen({Key? key}) : super(key: key);

//   @override
//   _VehicleScreenState createState() => _VehicleScreenState();
// }

// class _VehicleScreenState extends State<VehicleScreen> {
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
//             _buildSectionTitle('Top Brand', () {}),
//             SizedBox(height: 10),
//             _buildBrandFilter(),

//             SizedBox(height: 20),

//             // Top Rated Section
//             _buildSectionTitle('Top Rated', () {}),
//             SizedBox(height: 10),
//             _buildVehicleList(),

//             SizedBox(height: 20),

//             // Luxury Cars Section
//             _buildSectionTitle('Luxury Cars', () {}),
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
//             'See All',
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

//   // Top rated vehicles list
//   Widget _buildVehicleList() {
//     return Column(
//       children: [
//         _buildVehicleItem('Tesla Model X', '5,00,000', '4.7 (280 reviews)',
//             'assets/images/car.jpg'),
//         SizedBox(height: 10),
//         _buildVehicleItem('BMW X5 2018', '5,50,000', '4.5 (169 reviews)',
//             'assets/images/car.jpg'),
//       ],
//     );
//   }

//   // Vehicle item card
//   Widget _buildVehicleItem(
//       String name, String price, String rating, String imageUrl) {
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
//                 Text('\$$price',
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
//                   onPressed: () {},
//                   child: Text('Buy Now'),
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

//   // Luxury vehicles list (similar to top rated, can be extended)
//   Widget _buildLuxuryVehicleList() {
//     return Column(
//       children: [
//         _buildVehicleItem('Audi Q7', '6,00,000', '4.8 (200 reviews)',
//             'assets/images/car.jpg'),
//         SizedBox(height: 10),
//         _buildVehicleItem('Porsche Panamera', '7,00,000', '4.9 (100 reviews)',
//             'assets/images/car.jpg'),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../repositories/vehicle_repository.dart';
import '../models/vehicle.dart';
import './vehicule/VehicleDetailScreen.dart'; // Import the vehicle detail screen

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
      body: SingleChildScrollView(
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
        _buildVehicleItem('Audi Q7', '6,00,000', '4.8 (200 reviews)',
            'assets/images/car.jpg', 'x'),
        SizedBox(height: 10),
        _buildVehicleItem('Porsche Panamera', '7,00,000', '4.9 (100 reviews)',
            'assets/images/car.jpg', 'q'),
      ],
    );
  }
}
