// import 'package:automoto/models/model_marque.dart';
// import 'package:flutter/material.dart';
// import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
// import 'package:automoto/screens/Garages/model_selection_screen.dart';

// class BrandModelSelectionScreen extends StatefulWidget {
//   final List<BrandVehicle> brandVehiclesList;
//   final Function(BrandVehicle) onSelectBrand;

//   BrandModelSelectionScreen({
//     required this.brandVehiclesList,
//     required this.onSelectBrand,
//   });

//   @override
//   _BrandModelSelectionScreenState createState() =>
//       _BrandModelSelectionScreenState();
// }

// class _BrandModelSelectionScreenState extends State<BrandModelSelectionScreen> {
//   // Déclaration de la liste pour les modèles sélectionnés
//   // List<BrandVehicle> _selectedModeleVehicles = [];
//   List<ModelBrand> _selectedModeleVehicles = [];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Sélectionnez une marque"),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: ListView.builder(
//         itemCount: widget.brandVehiclesList.length,
//         itemBuilder: (context, index) {
//           return ListTile(
//             title: Text(widget.brandVehiclesList[index].name ?? "Nom inconnu"),
//             trailing: Icon(Icons.arrow_forward),
//             onTap: () {
//               BrandVehicle selectedBrand = widget.brandVehiclesList[index];
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => ModelSelectionScreen(
//                     brand: widget.brandVehiclesList[index],
//                     brandName: selectedBrand.name ?? "Modèles",
//                     onModelsSelected: (selectedModels) {
//                       setState(() {
//                         _selectedModeleVehicles.addAll(selectedModels);
//                       });
//                     },
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
import 'package:automoto/models/model_marque.dart';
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
  Map<String, List<ModelBrand>> selectedModelsByBrand = {}; // Stockage global des modèles sélectionnés

  void _updateSelectedModels(String brandId, List<ModelBrand> selectedModels) {
    setState(() {
      selectedModelsByBrand[brandId] = selectedModels; // Mise à jour des modèles sélectionnés
    });
  }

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
          final brand = widget.brandVehiclesList[index];
          final hasSelectedModels = selectedModelsByBrand[brand.id]?.isNotEmpty ?? false;

          return ListTile(
            title: Text(brand.name ?? "Nom inconnu"),
            tileColor: hasSelectedModels ? Colors.lightGreen.withOpacity(0.3) : null, // Coloration si des modèles sont confirmés
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ModelSelectionScreen(
                    brand: brand,
                    brandName: brand.name!,
                    selectedModels: selectedModelsByBrand[brand.id] ?? [], // On envoie les modèles déjà sélectionnés
                    onModelsSelected: (selectedModels) {
                      _updateSelectedModels(brand.id.toString(), selectedModels); // Mise à jour des modèles sélectionnés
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
