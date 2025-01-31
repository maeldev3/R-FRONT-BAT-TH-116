// import 'package:flutter/material.dart';
// import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
// import 'package:automoto/models/model_marque.dart';
// import 'package:automoto/screens/Garages/model_selection_screen.dart';

// class BrandModelSelectionScreen extends StatefulWidget {
//   final List<BrandVehicle> brandVehiclesList;
//   // final Function(BrandVehicle) onSelectBrand;
//   final Function(BrandVehicle, List<ModelBrand>) onSelectBrand;

//   BrandModelSelectionScreen({
//     required this.brandVehiclesList,
//     required this.onSelectBrand,
//   });

//   @override
//   _BrandModelSelectionScreenState createState() =>
//       _BrandModelSelectionScreenState();
// }

// class _BrandModelSelectionScreenState extends State<BrandModelSelectionScreen> {
//   Map<String, List<ModelBrand>> selectedModelsByBrand = {};
//   void _updateSelectedModels(String brandId, List<ModelBrand> selectedModels) {
//     setState(() {
//       selectedModelsByBrand[brandId] =
//           selectedModels; // Mise à jour des modèles sélectionnés
//     });
//   }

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
//           final brand = widget.brandVehiclesList[index];
//           final hasSelectedModels =
//               selectedModelsByBrand[brand.id]?.isNotEmpty ?? false;

//           return ListTile(
//             title: Text(brand.name ?? "Nom inconnu"),
//             tileColor: hasSelectedModels
//                 ? Colors.lightGreen.withOpacity(0.3)
//                 : null, // Coloration si des modèles sont confirmés
//             trailing: Icon(Icons.arrow_forward),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => ModelSelectionScreen(
//                     brand: brand,
//                     brandName: brand.name!,
//                     selectedModels: selectedModelsByBrand[brand.id] ?? [],
//                     onModelsSelected: (selectedModels) {
//                       setState(() {
//                         selectedModelsByBrand[brand.id.toString()] =
//                             selectedModels;
//                       });

//                       widget.onSelectBrand(brand,
//                           selectedModels); // Transmettre à la page précédente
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
  final Function(BrandVehicle, List<ModelBrand>) onSelectBrand;

  BrandModelSelectionScreen({
    required this.brandVehiclesList,
    required this.onSelectBrand,
  });

  @override
  _BrandModelSelectionScreenState createState() =>
      _BrandModelSelectionScreenState();
}

class _BrandModelSelectionScreenState extends State<BrandModelSelectionScreen> {
  Map<int, List<ModelBrand>> selectedModelsByBrand = {};

  void _updateSelectedModels(int brandId, List<ModelBrand> selectedModels) {
    setState(() {
      selectedModelsByBrand[brandId] = selectedModels;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sélectionnez une marque")),
      body: ListView.builder(
        itemCount: widget.brandVehiclesList.length,
        itemBuilder: (context, index) {
          final brand = widget.brandVehiclesList[index];
          final hasSelectedModels =
              selectedModelsByBrand[brand.id]?.isNotEmpty ?? false;

          return ListTile(
              title: Text(brand.name ?? "Nom inconnu"),
              tileColor:
                  hasSelectedModels ? Colors.lightGreen.withOpacity(0.3) : null,
              trailing: Icon(Icons.arrow_forward),
              onTap: () async {
                final selectedModels = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ModelSelectionScreen(
                      brand: brand,
                      brandName: brand.name!,
                      selectedModels:
                          List.from(selectedModelsByBrand[brand.id] ?? []),
                      onModelsSelected: (selectedModels) {
                        setState(() {
                          selectedModelsByBrand[brand.id!] = selectedModels;
                        });

                        widget.onSelectBrand(brand, selectedModels);
                      },
                    ),
                  ),
                );

                if (selectedModels != null) {
                  setState(() {
                    selectedModelsByBrand[brand.id!] = selectedModels;
                  });
                }
              });
        },
      ),
    );
  }
}
