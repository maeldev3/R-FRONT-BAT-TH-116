// import 'package:flutter/material.dart';
// import 'package:automoto/models/vehicle.dart';

// class VehicleTypeModal extends StatelessWidget {
//   final List<Vehicle> vehicles;
//   final bool isLoading;
//   final Function(Vehicle) onSelectVehicle;
//   final Vehicle? selectedVehicle; // Track selected vehicle

//   const VehicleTypeModal({
//     required this.vehicles,
//     required this.isLoading,
//     required this.onSelectVehicle,
//     this.selectedVehicle,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(16.0),
//       height: 400, // Adjust the height of the modal
//       child: isLoading
//           ? Center(
//               child: CircularProgressIndicator(),
//             ) // Show loading while fetching
//           : SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: vehicles.isEmpty
//                     ? [Center(child: Text('Aucun véhicule disponible'))]
//                     : vehicles.map((vehicle) {
//                         bool isSelected = selectedVehicle?.id ==
//                             vehicle.id; // Check if the vehicle is selected
//                         return ListTile(
//                           title: Text(
//                             '${vehicle.marque ?? 'Marque inconnue'} ${vehicle.modele ?? 'Véhicule sans nom'} (${vehicle.annee ?? 'Année inconnue'})',
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                           trailing: isSelected
//                               ? Icon(Icons.check,
//                                   color: Colors.green) // Show check if selected
//                               : null,
//                           onTap: () {
//                             onSelectVehicle(
//                                 vehicle); // Pass selected vehicle to callback
//                           },
//                         );
//                       }).toList(),
//               ),
//             ),
//     );
//   }

// }

// import 'package:flutter/material.dart';
// import 'package:automoto/models/vehicle.dart';

// class VehicleTypeModal extends StatefulWidget {
//   final List<Vehicle> vehicles;
//   final bool isLoading;
//   final Function(Vehicle) onSelectVehicle;
//   final Vehicle? selectedVehicle; // Track selected vehicle

//   const VehicleTypeModal({
//     required this.vehicles,
//     required this.isLoading,
//     required this.onSelectVehicle,
//     this.selectedVehicle,
//   });

//   @override
//   _VehicleTypeModalState createState() => _VehicleTypeModalState();
// }

// class _VehicleTypeModalState extends State<VehicleTypeModal> {
//   late List<Vehicle> filteredVehicles;
//   late TextEditingController _searchController;

//   @override
//   void initState() {
//     super.initState();
//     filteredVehicles = widget.vehicles; // Initially show all vehicles
//     _searchController = TextEditingController();
//     _searchController.addListener(_filterVehicles);
//   }

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   // Function to filter vehicles based on the search query
//   void _filterVehicles() {
//     setState(() {
//       filteredVehicles = widget.vehicles.where((vehicle) {
//         final query = _searchController.text.toLowerCase();
//         return vehicle.modele!.toLowerCase().contains(query) ||
//             vehicle.marque!.toLowerCase().contains(query) ||
//             (vehicle.annee != null &&
//                 vehicle.annee!.toString().contains(query));
//       }).toList();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(16.0),
//       height: 400, // Adjust the height of the modal
//       child: Column(
//         children: [
//           // Search bar
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8.0),
//             child: TextField(
//               controller: _searchController,
//               decoration: InputDecoration(
//                 labelText: 'Rechercher un véhicule',
//                 border: OutlineInputBorder(),
//                 prefixIcon: Icon(Icons.search),
//               ),
//             ),
//           ),
//           // Show loading while fetching
//           if (widget.isLoading)
//             Center(child: CircularProgressIndicator())
//           else
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: filteredVehicles.isEmpty
//                       ? [Center(child: Text('Aucun véhicule trouvé'))]
//                       : filteredVehicles.map((vehicle) {
//                           bool isSelected =
//                               widget.selectedVehicle?.id == vehicle.id;
//                           return ListTile(
//                             title: Text(
//                               '${vehicle.marque ?? 'Marque inconnue'} ${vehicle.modele ?? 'Véhicule sans nom'} (${vehicle.annee ?? 'Année inconnue'})',
//                               style: TextStyle(fontWeight: FontWeight.bold),
//                             ),
//                             trailing: isSelected
//                                 ? Icon(Icons.check,
//                                     color:
//                                         Colors.green) // Show check if selected
//                                 : null,
//                             onTap: () {
//                               widget.onSelectVehicle(
//                                   vehicle); // Pass selected vehicle to callback
//                               Navigator.pop(context); // Close modal
//                             },
//                           );
//                         }).toList(),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:automoto/models/vehicle.dart';

class VehicleTypeModal extends StatefulWidget {
  final List<Vehicle> vehicles;
  final bool isLoading;
  final Function(Vehicle) onSelectVehicle;
  final Vehicle? selectedVehicle; // Track selected vehicle

  const VehicleTypeModal({
    required this.vehicles,
    required this.isLoading,
    required this.onSelectVehicle,
    this.selectedVehicle,
  });

  @override
  _VehicleTypeModalState createState() => _VehicleTypeModalState();
}

class _VehicleTypeModalState extends State<VehicleTypeModal> {
  late List<Vehicle> filteredVehicles;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    filteredVehicles = widget.vehicles; // Initially show all vehicles
    _searchController = TextEditingController();
    _searchController.addListener(_filterVehicles);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Function to filter vehicles based on the search query
  void _filterVehicles() {
    setState(() {
      filteredVehicles = widget.vehicles.where((vehicle) {
        final query = _searchController.text.toLowerCase();
        return vehicle.modele!.toLowerCase().contains(query) ||
            vehicle.marque!.toLowerCase().contains(query) ||
            (vehicle.annee != null &&
                vehicle.annee!.toString().contains(query));
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      height: 400, // Adjust the height of the modal
      child: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Rechercher un véhicule',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          // Show loading while fetching
          if (widget.isLoading)
            Center(child: CircularProgressIndicator())
          else
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: filteredVehicles.isEmpty
                      ? [Center(child: Text('Aucun véhicule trouvé'))]
                      : filteredVehicles.map((vehicle) {
                          bool isSelected =
                              widget.selectedVehicle?.id == vehicle.id;
                          return ListTile(
                            title: Text(
                              '${vehicle.marque ?? 'Marque inconnue'} ${vehicle.modele ?? 'Véhicule sans nom'} (${vehicle.annee ?? 'Année inconnue'})',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            trailing: isSelected
                                ? Icon(Icons.check,
                                    color:
                                        Colors.green) // Show check if selected
                                : null,
                            onTap: () {
                              widget.onSelectVehicle(
                                  vehicle); // Update input field
                            },
                          );
                        }).toList(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
