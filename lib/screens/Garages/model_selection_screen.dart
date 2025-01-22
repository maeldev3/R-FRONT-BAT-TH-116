import 'package:flutter/material.dart';
import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
import 'package:automoto/models/model_marque.dart';
import 'package:automoto/repositories/model_repository.dart';

class ModelSelectionScreen extends StatefulWidget {
  final BrandVehicle brand;
  final String brandName;
  final List<ModelBrand> selectedModels; // Liste des modèles déjà sélectionnés
  final Function(List<ModelBrand>) onModelsSelected;

  ModelSelectionScreen({
    required this.brand,
    required this.brandName,
    required this.selectedModels,
    required this.onModelsSelected,
  });

  @override
  _ModelSelectionScreenState createState() => _ModelSelectionScreenState();
}

class _ModelSelectionScreenState extends State<ModelSelectionScreen> {
  List<ModelBrand> _models = [];
  List<ModelBrand> _selectedModels = [];
  bool isLoading = true;
  final _modelbrandRepository = ModelBrandRepository();

  @override
  void initState() {
    super.initState();
    // _selectedModels = List.from(widget.selectedModels);
    setState(() {
      _selectedModels = List.from(widget.selectedModels);
    });
    _fetchModels();
  }

  // void _fetchModels() async {
  //   try {
  //     List<ModelBrand> fetchedModels =
  //         await _modelbrandRepository.fetchModelsByBrandId([widget.brand.id!]);
  //     setState(() {
  //       _models = fetchedModels;
  //       isLoading = false;

  //       // Restaurer les modèles sélectionnés
  //       _selectedModels = _models
  //           .where((model) => widget.selectedModels
  //               .any((selected) => selected.id == model.id))
  //           .toList();
  //     });
  //   } catch (error) {
  //     setState(() {
  //       isLoading = false;
  //     });
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //           content:
  //               Text('Erreur lors de la récupération des modèles : $error')),
  //     );
  //   }
  // }

  void _fetchModels() async {
    try {
      List<ModelBrand> fetchedModels =
          await _modelbrandRepository.fetchModelsByBrandId([widget.brand.id!]);

      setState(() {
        _models = fetchedModels;
        isLoading = false;

        // Conserver la sélection précédente
        _selectedModels = _models
            .where((model) => widget.selectedModels
                .any((selected) => selected.id == model.id))
            .toList();
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text('Erreur lors de la récupération des modèles : $error')),
      );
    }
  }

  // void _toggleSelection(ModelBrand model) {
  //   setState(() {
  //     if (_selectedModels.any((m) => m.id == model.id)) {
  //       _selectedModels.removeWhere((m) => m.id == model.id);
  //     } else {
  //       _selectedModels.add(model);
  //     }
  //   });
  // }

  void _toggleSelection(ModelBrand model) {
    setState(() {
      if (_selectedModels.any((m) => m.id == model.id)) {
        _selectedModels.removeWhere((m) => m.id == model.id);
      } else {
        _selectedModels.add(model);
      }
    });
  }

  void _confirmSelection() {
    widget.onModelsSelected(_selectedModels);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.brandName),
        actions: [
          IconButton(
            icon: Icon(Icons.check),
            onPressed: _confirmSelection,
          ),
        ],
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _models.length,
              itemBuilder: (context, index) {
                final model = _models[index];
                // final isSelected = _selectedModels.contains(model);

                final isSelected = _selectedModels.any((m) => m.id == model.id);

                return CheckboxListTile(
                  title: Text(model.name ?? "Nom inconnu"),
                  value: _selectedModels.any((m) => m.id == model.id),
                  onChanged: (value) {
                    _toggleSelection(model);
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.check),
        onPressed: _confirmSelection,
      ),
    );
  }
}
