import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
import 'package:automoto/models/model_marque.dart';
import 'package:automoto/repositories/model_repository.dart';
import 'package:flutter/material.dart';

class ModelSelectionScreen extends StatefulWidget {
  final BrandVehicle brand;
  final Function(List<ModelBrand>) onModelsSelected;

  ModelSelectionScreen({
    required this.brand,
    required this.onModelsSelected,
  });

  @override
  _ModelSelectionScreenState createState() => _ModelSelectionScreenState();
}

class _ModelSelectionScreenState extends State<ModelSelectionScreen> {
  List<ModelBrand> _models = [];
  List<int> _selectedModelIds = [];
  bool isLoading = true;

  final _modelbrandRepository = ModelBrandRepository();

  @override
  void initState() {
    super.initState();
    _fetchModels();
  }

  void _fetchModels() async {
    try {
      List<ModelBrand> fetchedModels =
          await _modelbrandRepository.fetchModelsByBrandId([widget.brand.id!]);
      setState(() {
        _models = fetchedModels;
        isLoading = false;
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

  void _confirmSelection() {
    final selectedModels =
        _models.where((model) => _selectedModelIds.contains(model.id)).toList();
    widget.onModelsSelected(selectedModels);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sélectionnez un modèle"),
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
                final isSelected = _selectedModelIds.contains(model.id);
                return ListTile(
                  title: Text(model.name ?? "Nom inconnu"),
                  trailing: Checkbox(
                    value: isSelected,
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          _selectedModelIds.add(int.parse(model.id!));
                        } else {
                          _selectedModelIds.remove(int.parse(model.id!));
                        }
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}
