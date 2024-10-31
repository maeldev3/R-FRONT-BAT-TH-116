// import 'package:automoto/models/Vehicle.dart';
// import 'package:flutter/material.dart';
// import '../../../config.dart';
// import '../../repositories/models_repository.dart';
// import '../../models/model_marque.dart';
// import '../../../screens/vehicule/VehicleDetailScreen.dart';

// class BrandModelVehiculScreen extends StatefulWidget {
//   final int brandId;

//   BrandModelVehiculScreen({required this.brandId});

//   @override
//   _BrandModelVehiculScreenState createState() =>
//       _BrandModelVehiculScreenState();
// }

// class _BrandModelVehiculScreenState extends State<BrandModelVehiculScreen> {
//   List<ModelBrand> model_vehicule = []; // This will store the vehicle models
//   bool isLoading = true;
//   List<Map<String, dynamic>> modelwithvehicule = []; // Corrected to dynamic
//   ModelsWithVehiculeRepository repository = ModelsWithVehiculeRepository();

//   @override
//   void initState() {
//     super.initState();
//     _fetchVehicleModels();
//   }

//   void _fetchVehicleModels() async {
//     setState(() {
//       isLoading = true;
//     });

//     try {
//       Map<String, dynamic> fetchedData =
//           await repository.fetchModelswithVehicule(widget.brandId);

//       List<ModelBrand> fetchedModels = fetchedData['models'];
//       List<dynamic> fetchedVehicles = fetchedData['vehiculewithmodel'];

//       setState(() {
//         model_vehicule = fetchedModels;
//         modelwithvehicule = fetchedVehicles.cast<Map<String, dynamic>>();
//         isLoading = false;
//       });
//     } catch (error) {
//       print("Error fetching vehicles: $error");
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
//         title: Text('Choisissez Votre Modèle'),
//       ),
//       body: isLoading
//           ? Center(child: CircularProgressIndicator())
//           : Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Text(
//                   //   'CHOISISSEZ VOTRE MODÈLE',
//                   //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   // ),
//                   SizedBox(height: 16),
//                   _buildCategoryFilters(),
//                   SizedBox(height: 16),
//                   Expanded(child: _buildVehicleGrid()),
//                 ],
//               ),
//             ),
//     );
//   }

//   Widget _buildCategoryFilters() {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal, // Enable horizontal scrolling
//       child: Wrap(
//         spacing: 8.0,
//         runSpacing: 8.0,
//         children: model_vehicule.map((category) {
//           return FilterChip(
//             label: Text(category.name!),
//             onSelected: (bool value) {},
//           );
//         }).toList(),
//       ),
//     );
//   }

//   Widget _buildVehicleGrid() {
//     Map<String, List<Map<String, dynamic>>> categorizedVehicles = {};

//     modelwithvehicule.forEach((vehicle) {
//       String vehicleName = vehicle['name']?.toString() ?? 'Unknown';
//       categorizedVehicles.putIfAbsent(vehicleName, () => []).add(vehicle);
//     });

//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: categorizedVehicles.entries.map((entry) {
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 entry.key,
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 10),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: entry.value.map<Widget>((vehicle) {
//                     return _buildVehiclesRow(vehicle);
//                   }).toList(),
//                 ),
//               ),
//               SizedBox(height: 20),
//             ],
//           );
//         }).toList(),
//       ),
//     );
//   }

//   Widget _buildVehiclesRow(Map<String, dynamic> vehicle) {
//     if (vehicle['vehicles'] != null && vehicle['vehicles'] is List) {
//       List<Widget> vehicleCards =
//           (vehicle['vehicles'] as List).map<Widget>((item) {
//         return _buildVehicleCard(item);
//       }).toList();

//       // Utiliser Wrap pour mieux gérer l'affichage des cartes
//       return Wrap(
//         spacing: 8.0, // Espacement entre les cartes
//         runSpacing: 8.0, // Espacement vertical si on change de ligne
//         children: vehicleCards,
//       );
//     } else {
//       return SizedBox(); // Retourner un widget vide si pas de véhicules
//     }
//   }

//   Widget _buildVehicleCard(Map<String, dynamic> vehicle) {
//     return Card(
//       elevation: 4,
//       margin: EdgeInsets.all(8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if (vehicle['images'] != null && vehicle['images'].isNotEmpty)
//             Image.network(
//               vehicle['images'][0]['url'],
//               height: 120,
//               fit: BoxFit.cover,
//               width: 200,
//             )
//           else
//             Image.network(
//               'assets/images/car.jpg', // Replace with your asset path
//               height: 120,
//               width: 200,
//               fit: BoxFit.cover,
//             ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   vehicle['marque'] ?? 'Marque inconnue',
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                 ),
//                 Text(
//                   vehicle['modele'] ?? 'Modèle inconnu',
//                   style: TextStyle(fontSize: 14),
//                 ),
//                 Text(
//                   'Année: ${vehicle['annee'] ?? 'Inconnue'}',
//                   style: TextStyle(fontSize: 12),
//                 ),
//                 Text(
//                   'Kilométrage: ${vehicle['kilometrage'] ?? 'Inconnu'}',
//                   style: TextStyle(fontSize: 12),
//                 ),
//                 if (vehicle['puissance'] != null)
//                   Text(
//                     'Historique: ${vehicle['puissance']}',
//                     style: TextStyle(fontSize: 12, color: Colors.grey),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:automoto/models/Vehicle.dart';
// import 'package:flutter/material.dart';
// import '../../../config.dart';
// import '../../repositories/models_repository.dart';
// import '../../models/model_marque.dart';
// import '../../../screens/vehicule/VehicleDetailScreen.dart';

// class BrandModelVehiculScreen extends StatefulWidget {
//   final int brandId;

//   BrandModelVehiculScreen({required this.brandId});

//   @override
//   _BrandModelVehiculScreenState createState() =>
//       _BrandModelVehiculScreenState();
// }

// class _BrandModelVehiculScreenState extends State<BrandModelVehiculScreen> {
//   List<ModelBrand> model_vehicule = []; // List to store vehicle models
//   bool isLoading = true; // To show loading state
//   List<Map<String, dynamic>> modelwithvehicule = [];
//   ModelsWithVehiculeRepository repository = ModelsWithVehiculeRepository();

//   @override
//   void initState() {
//     super.initState();
//     _fetchVehicleModels(); // Fetch vehicle models when screen initializes
//   }

//   // Fetching vehicle models from the repository
//   void _fetchVehicleModels() async {
//     setState(() {
//       isLoading = true;
//     });

//     try {
//       Map<String, dynamic> fetchedData =
//           await repository.fetchModelswithVehicule(widget.brandId);

//       List<ModelBrand> fetchedModels = fetchedData['models'];
//       List<dynamic> fetchedVehicles = fetchedData['vehiculewithmodel'];

//       setState(() {
//         model_vehicule = fetchedModels;
//         modelwithvehicule = fetchedVehicles.cast<Map<String, dynamic>>();
//         isLoading = false;
//       });
//     } catch (error) {
//       print("Error fetching vehicles: $error");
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
//         title: Text('Choisissez Votre Modèle'),
//       ),
//       body: isLoading
//           ? Center(child: CircularProgressIndicator())
//           : Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(height: 16),
//                   _buildCategoryFilters(), // Filters for model categories
//                   SizedBox(height: 16),
//                   Expanded(child: _buildVehicleGrid()), // Vehicle grid display
//                 ],
//               ),
//             ),
//     );
//   }

//   // Category filter chips for models
//   Widget _buildCategoryFilters() {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Wrap(
//         spacing: 8.0,
//         runSpacing: 8.0,
//         children: model_vehicule.map((category) {
//           return FilterChip(
//             label: Text(category.name!),
//             onSelected: (bool value) {},
//           );
//         }).toList(),
//       ),
//     );
//   }

//   // Vehicle grid grouped by model name
//   Widget _buildVehicleGrid() {
//     Map<String, List<Map<String, dynamic>>> categorizedVehicles = {};

//     modelwithvehicule.forEach((vehicle) {
//       String vehicleName = vehicle['name']?.toString() ?? 'Unknown';
//       categorizedVehicles.putIfAbsent(vehicleName, () => []).add(vehicle);
//     });

//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: categorizedVehicles.entries.map((entry) {
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 entry.key,
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 10),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: entry.value.map<Widget>((vehicle) {
//                     return _buildVehiclesRow(vehicle); // Display vehicle rows
//                   }).toList(),
//                 ),
//               ),
//               SizedBox(height: 20),
//             ],
//           );
//         }).toList(),
//       ),
//     );
//   }

//   // Vehicle row for each category
//   Widget _buildVehiclesRow(Map<String, dynamic> vehicle) {
//     if (vehicle['vehicles'] != null && vehicle['vehicles'] is List) {
//       List<Widget> vehicleCards =
//           (vehicle['vehicles'] as List).map<Widget>((item) {
//         return _buildVehicleCard(item); // Building individual vehicle cards
//       }).toList();

//       // Using Wrap for better layout management
//       return Wrap(
//         spacing: 8.0,
//         runSpacing: 8.0,
//         children: vehicleCards,
//       );
//     } else {
//       return SizedBox(); // Return empty widget if no vehicles are found
//     }
//   }

//   // Individual vehicle card with navigation to vehicle detail
//   Widget _buildVehicleCard(List<Vehicle> vehicle) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => VehicleDetailScreen(vehicle: vehicle),
//           ),
//         );
//       },
//       child: Card(
//         elevation: 4,
//         margin: EdgeInsets.all(8),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (vehicle.images != null && vehicle.images.isNotEmpty)
//               Image.network(
//                 vehicle.images.[0].url,
//                 height: 120,
//                 fit: BoxFit.cover,
//                 width: 200,
//               )
//             else
//               Image.asset(
//                 'assets/images/car.jpg', // Default image if no vehicle image
//                 height: 120,
//                 width: 200,
//                 fit: BoxFit.cover,
//               ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     vehicle.marque ?? 'Marque inconnue',
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                   ),
//                   Text(
//                     vehicle.modele ?? 'Modèle inconnu',
//                     style: TextStyle(fontSize: 14),
//                   ),
//                   Text(
//                     'Année: ${vehicle.annee ?? 'Inconnue'}',
//                     style: TextStyle(fontSize: 12),
//                   ),
//                   Text(
//                     'Kilométrage: ${vehicle.kilometrage ?? 'Inconnu'}',
//                     style: TextStyle(fontSize: 12),
//                   ),
//                   if (vehicle.puissance != null)
//                     Text(
//                       'Historique: ${vehicle.puissance}',
//                       style: TextStyle(fontSize: 12, color: Colors.grey),
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:automoto/models/Vehicle.dart';
import 'package:flutter/material.dart';
import '../../../config.dart';
import '../../repositories/models_repository.dart';
import '../../models/model_marque.dart';
import '../../../screens/vehicule/VehicleDetailScreen.dart';

class BrandModelVehiculScreen extends StatefulWidget {
  final int brandId;

  BrandModelVehiculScreen({required this.brandId});

  @override
  _BrandModelVehiculScreenState createState() =>
      _BrandModelVehiculScreenState();
}

class _BrandModelVehiculScreenState extends State<BrandModelVehiculScreen> {
  List<ModelBrand> modelVehicule = []; // Liste des modèles de véhicule
  bool isLoading = true; // Afficher un état de chargement
  List<Map<String, dynamic>> modelWithVehicule = [];
  ModelsWithVehiculeRepository repository = ModelsWithVehiculeRepository();

  @override
  void initState() {
    super.initState();
    _fetchVehicleModels(); // Récupérer les modèles de véhicules au lancement
  }

  // Récupérer les modèles de véhicules du dépôt
  void _fetchVehicleModels() async {
    setState(() {
      isLoading = true;
    });

    try {
      Map<String, dynamic> fetchedData =
          await repository.fetchModelswithVehicule(widget.brandId);

      List<ModelBrand> fetchedModels = fetchedData['models'];
      List<dynamic> fetchedVehicles = fetchedData['vehiculewithmodel'];

      setState(() {
        modelVehicule = fetchedModels;
        modelWithVehicule = fetchedVehicles.cast<Map<String, dynamic>>();
        isLoading = false;
      });
    } catch (error) {
      print("Erreur lors de la récupération des véhicules : $error");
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
        title: Text('Choisissez Votre Modèle'),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16),
                  _buildCategoryFilters(), // Filtres pour les catégories de modèles
                  SizedBox(height: 16),
                  Expanded(child: _buildVehicleGrid()), // Grille des véhicules
                ],
              ),
            ),
    );
  }

  // Filtres par catégorie
  Widget _buildCategoryFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        children: modelVehicule.map((category) {
          return FilterChip(
            label: Text(category.name!),
            onSelected: (bool value) {},
          );
        }).toList(),
      ),
    );
  }

  // Grille de véhicules groupée par modèle
  Widget _buildVehicleGrid() {
    Map<String, List<Map<String, dynamic>>> categorizedVehicles = {};

    modelWithVehicule.forEach((vehicle) {
      String vehicleName = vehicle['name']?.toString() ?? 'Unknown';
      categorizedVehicles.putIfAbsent(vehicleName, () => []).add(vehicle);
    });

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: categorizedVehicles.entries.map((entry) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.key,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: entry.value.map<Widget>((vehicle) {
                    return _buildVehiclesRow(
                        vehicle); // Affichage des véhicules
                  }).toList(),
                ),
              ),
              SizedBox(height: 20),
            ],
          );
        }).toList(),
      ),
    );
  }

  // Ligne des véhicules par catégorie
  Widget _buildVehiclesRow(Map<String, dynamic> vehicle) {
    if (vehicle['vehicles'] != null && vehicle['vehicles'] is List) {
      List<Widget> vehicleCards =
          (vehicle['vehicles'] as List).map<Widget>((item) {
        return _buildVehicleCard(
            Vehicle.fromJson(item)); // Conversion en Vehicle
      }).toList();

      return Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        children: vehicleCards,
      );
    } else {
      return SizedBox(); // Retourne un widget vide si aucun véhicule n'est trouvé
    }
  }

  // Carte de véhicule individuelle avec navigation vers le détail
  Widget _buildVehicleCard(Vehicle vehicle) {
    return GestureDetector(
      // onTap: () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //       builder: (context) => VehicleDetailScreen(vehicle: vehicle.id!),
      //     ),
      //   );
      // },
      child: Card(
        elevation: 4,
        margin: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (vehicle.images != null && vehicle.images.isNotEmpty)
              Image.network(
                vehicle.images[0].url, // Correction de l'accès à l'image
                height: 120,
                fit: BoxFit.cover,
                width: 200,
              )
            else
              Image.asset(
                'assets/images/car.jpg', // Image par défaut si aucune image
                height: 120,
                width: 200,
                fit: BoxFit.cover,
              ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vehicle.marque ?? 'Marque inconnue',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    vehicle.modele ?? 'Modèle inconnu',
                    style: TextStyle(fontSize: 14),
                  ),
                  Text(
                    'Année: ${vehicle.annee ?? 'Inconnue'}',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    'Kilométrage: ${vehicle.kilometrage ?? 'Inconnu'}',
                    style: TextStyle(fontSize: 12),
                  ),
                  if (vehicle.puissance != null)
                    Text(
                      'Puissance: ${vehicle.puissance}',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
