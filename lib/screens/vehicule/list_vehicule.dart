// import 'package:flutter/material.dart';
// import '../../repositories/vehicle_repository.dart';
// import '../../models/vehicle.dart';
// import '../../widgets/vehucle/list/vehicle_item.dart';
// import '../../widgets/vehucle/list/skeleton_loading.dart'; // Importez le widget de squelette

// class ListVehicleScreen extends StatefulWidget {
//   const ListVehicleScreen({Key? key}) : super(key: key);

//   @override
//   _ListVehicleScreenState createState() => _ListVehicleScreenState();
// }

// class _ListVehicleScreenState extends State<ListVehicleScreen> {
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

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Liste des véhicules'),
//       ),
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (isLoading)
//               // Afficher plusieurs widgets de squelette pendant le chargement
//               Column(
//                 children: List.generate(5, (index) => const SkeletonLoading()),
//               )
//             else if (vehicles.isEmpty)
//               Center(child: Text('Aucun véhicule trouvé.'))
//             else
//               ...vehicles
//                   .map((vehicle) => VehicleItem(vehicle: vehicle))
//                   .toList(),
//             SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:automoto/widgets/vehucle/list/filter_dialogue.dart';
import 'package:flutter/material.dart';
import '../../repositories/vehicle_repository.dart';
import '../../models/vehicle.dart';
import '../../widgets/vehucle/list/vehicle_item.dart';
import '../../widgets/vehucle/list/skeleton_loading.dart'; // Importez le widget de squelette

class ListVehicleScreen extends StatefulWidget {
  const ListVehicleScreen({Key? key}) : super(key: key);

  @override
  _ListVehicleScreenState createState() => _ListVehicleScreenState();
}

class _ListVehicleScreenState extends State<ListVehicleScreen> {
  final VehicleRepository vehicleRepository = VehicleRepository();
  List<Vehicle> vehicles = [];
  List<Vehicle> filteredVehicles = [];
  bool isLoading = true;
  String searchQuery = '';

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
        filteredVehicles = fetchedVehicles;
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

  void _filterVehicles(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      filteredVehicles = vehicles.where((vehicle) {
        return (vehicle.marque?.toLowerCase().contains(searchQuery) ?? false) ||
            (vehicle.modele?.toLowerCase().contains(searchQuery) ?? false);
      }).toList();
    });
  }

  // void _showFilterDialog() {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return FilterDialog(); // Affiche le widget personnalisé FilterDialog
  //     },
  //   );
  // }
  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return FilterDialog(
            vehicles: vehicles); // Pass the list of vehicles here
      },
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(
  //       title: const Text('Liste des véhicules'),
  //       actions: [
  //         IconButton(
  //           icon: Icon(Icons.filter_list),
  //           onPressed: _showFilterDialog,
  //         ),
  //       ],
  //     ),
  //     backgroundColor: Colors.white,
  //     body: SingleChildScrollView(
  //       padding: EdgeInsets.all(16),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           TextField(
  //             onChanged: _filterVehicles,
  //             decoration: InputDecoration(
  //               labelText: 'Rechercher un véhicule',
  //               border: OutlineInputBorder(),
  //               prefixIcon: Icon(Icons.search),
  //             ),
  //           ),
  //           SizedBox(height: 16),
  //           if (isLoading)cd cd
  //             // Afficher plusieurs widgets de squelette pendant le chargement
  //             Column(
  //               children: List.generate(5, (index) => const SkeletonLoading()),
  //             )
  //           else if (filteredVehicles.isEmpty)
  //             Center(child: Text('Aucun véhicule trouvé.'))
  //           else
  //             ...filteredVehicles
  //                 .map((vehicle) => VehicleItem(vehicle: vehicle))
  //                 .toList(),
  //           SizedBox(height: 20),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des véhicules'),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: _filterVehicles,
              decoration: InputDecoration(
                labelText: 'Rechercher un véhicule',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            SizedBox(height: 16),

            // Expanded(
            //   child: isLoading
            //       ? Column(
            //           children:
            //               List.generate(5, (index) => const SkeletonLoading()),
            //         )
            //       : filteredVehicles.isEmpty
            //           ? Center(child: Text('Aucun véhicule trouvé.'))
            //           : ListView.builder(
            //               itemCount: filteredVehicles.length,
            //               itemBuilder: (context, index) {
            //                 return VehicleItem(
            //                     vehicle: filteredVehicles[index]);
            //               },
            //             ),
            // ),

            Expanded(
              child: isLoading
                  ? ListView(
                      children:
                          List.generate(5, (index) => const SkeletonLoading()),
                    )
                  : filteredVehicles.isEmpty
                      ? Center(child: Text('Aucun véhicule trouvé.'))
                      : ListView.builder(
                          itemCount: filteredVehicles.length,
                          itemBuilder: (context, index) {
                            return VehicleItem(
                                vehicle: filteredVehicles[index]);
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import '../../repositories/vehicle_repository.dart';
// import '../../models/vehicle.dart';
// import '../../widgets/vehucle/list/vehicle_item.dart';
// import '../../widgets/vehucle/list/skeleton_loading.dart'; // Importez le widget de squelette

// class ListVehicleScreen extends StatefulWidget {
//   const ListVehicleScreen({Key? key}) : super(key: key);

//   @override
//   _ListVehicleScreenState createState() => _ListVehicleScreenState();
// }

// class _ListVehicleScreenState extends State<ListVehicleScreen> {
//   final VehicleRepository vehicleRepository = VehicleRepository();
//   List<Vehicle> vehicles = [];
//   List<Vehicle> filteredVehicles = [];
//   bool isLoading = true;
//   String searchQuery = '';
//   String? selectedBrand;
//   String? selectedModel;
//   int? selectedYear;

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
//         filteredVehicles = fetchedVehicles;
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

//   void _applyFilters() {
//     setState(() {
//       filteredVehicles = vehicles.where((vehicle) {
//         bool matchesBrand =
//             selectedBrand == null || vehicle.marque == selectedBrand;
//         bool matchesModel =
//             selectedModel == null || vehicle.modele == selectedModel;
//         bool matchesYear =
//             selectedYear == null || vehicle.annee == selectedYear;

//         return matchesBrand && matchesModel && matchesYear;
//       }).toList();
//     });
//   }

//   void _showFilterDialog() {
//     List<String> availableBrands =
//         vehicles.map((v) => v.marque ?? '').toSet().toList();
//     List<String> availableModels =
//         vehicles.map((v) => v.modele ?? '').toSet().toList();
//     List<int> availableYears = vehicles
//         .map((v) => int.parse(v.annee!) ?? 0)
//         .toSet()
//         .where((year) => year != 0)
//         .toList();

//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return Dialog(
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
//           child: Container(
//             padding: EdgeInsets.all(16.0),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   'Filtrer les véhicules',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 16),

//                 // Sélection de la marque
//                 DropdownButtonFormField<String>(
//                   decoration: InputDecoration(labelText: 'Marque'),
//                   value: selectedBrand,
//                   items: availableBrands.map((brand) {
//                     return DropdownMenuItem(
//                       value: brand,
//                       child: Text(brand),
//                     );
//                   }).toList(),
//                   onChanged: (value) {
//                     setState(() {
//                       selectedBrand = value;
//                     });
//                   },
//                 ),

//                 // Sélection du modèle
//                 DropdownButtonFormField<String>(
//                   decoration: InputDecoration(labelText: 'Modèle'),
//                   value: selectedModel,
//                   items: availableModels.map((model) {
//                     return DropdownMenuItem(
//                       value: model,
//                       child: Text(model),
//                     );
//                   }).toList(),
//                   onChanged: (value) {
//                     setState(() {
//                       selectedModel = value;
//                     });
//                   },
//                 ),

//                 // Sélection de l'année
//                 DropdownButtonFormField<int>(
//                   decoration: InputDecoration(labelText: 'Année'),
//                   value: selectedYear,
//                   items: availableYears.map((year) {
//                     return DropdownMenuItem(
//                       value: year,
//                       child: Text(year.toString()),
//                     );
//                   }).toList(),
//                   onChanged: (value) {
//                     setState(() {
//                       selectedYear = value;
//                     });
//                   },
//                 ),

//                 SizedBox(height: 20),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     TextButton(
//                       onPressed: () {
//                         _applyFilters();
//                         Navigator.of(context).pop();
//                       },
//                       child: Text('Appliquer'),
//                     ),
//                     TextButton(
//                       onPressed: () {
//                         Navigator.of(context).pop();
//                       },
//                       child: Text('Annuler'),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Liste des véhicules'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.filter_list),
//             onPressed: _showFilterDialog,
//           ),
//         ],
//       ),
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (isLoading)
//               Column(
//                 children: List.generate(5, (index) => const SkeletonLoading()),
//               )
//             else if (filteredVehicles.isEmpty)
//               Center(child: Text('Aucun véhicule trouvé.'))
//             else
//               ...filteredVehicles
//                   .map((vehicle) => VehicleItem(vehicle: vehicle))
//                   .toList(),
//             SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }
