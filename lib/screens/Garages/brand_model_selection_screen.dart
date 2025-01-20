import 'package:automoto/models/model_marque.dart';
import 'package:flutter/material.dart';
import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
import 'package:automoto/screens/Garages/model_selection_screen.dart';

class BrandModelSelectionScreen extends StatefulWidget {
  final List<BrandVehicle> brandVehiclesList;
  final Function(BrandVehicle) onSelectBrand;

  BrandModelSelectionScreen({
    required this.brandVehiclesList,
    required this.onSelectBrand,
  });

  @override
  _BrandModelSelectionScreenState createState() =>
      _BrandModelSelectionScreenState();
}

class _BrandModelSelectionScreenState extends State<BrandModelSelectionScreen> {
  // Déclaration de la liste pour les modèles sélectionnés
  // List<BrandVehicle> _selectedModeleVehicles = [];
  List<ModelBrand> _selectedModeleVehicles = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sélectionnez une marque"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView.builder(
        itemCount: widget.brandVehiclesList.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(widget.brandVehiclesList[index].name ?? "Nom inconnu"),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ModelSelectionScreen(
                    brand: widget.brandVehiclesList[index],
                    onModelsSelected: (selectedModels) {
                      setState(() {
                        _selectedModeleVehicles.addAll(selectedModels);
                      });
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
