import 'package:automoto/models/garage/garages_model.dart';
import 'package:flutter/material.dart';
// import 'package:automoto/models/vehicle.dart';

class GarageTypeModal extends StatefulWidget {
  final List<Garage> garages;
  final bool isLoading;
  final Function(Garage) onSelectGarage;
  final Garage? selectedVehicle;

  const GarageTypeModal({
    required this.garages,
    required this.isLoading,
    required this.onSelectGarage,
    this.selectedVehicle,
  });

  @override
  _VehicleTypeModalState createState() => _VehicleTypeModalState();
}

class _VehicleTypeModalState extends State<GarageTypeModal> {
  late List<Garage> filteredVehicles;
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    filteredVehicles = widget.garages; // Initially show all vehicles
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
      filteredVehicles = widget.garages.where((item) {
        final query = _searchController.text.toLowerCase();
        return item.name!.toLowerCase().contains(query) ||
            item.address!.toLowerCase().contains(query) ||
            (item.ville != null && item.technician!.toString().contains(query));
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
                      : filteredVehicles.map((item) {
                          bool isSelected =
                              widget.selectedVehicle?.id == item.id;
                          return ListTile(
                            title: Text(
                              '${item.name ?? 'Name inconnue'} ${item.ville ?? 'Ville sans nom'} (${item.address ?? 'Address inconnue'})',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            trailing: isSelected
                                ? Icon(Icons.check,
                                    color:
                                        Colors.green) // Show check if selected
                                : null,
                            onTap: () {
                              widget.onSelectGarage(item);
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
