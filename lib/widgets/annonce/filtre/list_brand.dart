import 'package:flutter/material.dart';

class ModelSelectionBottomSheet extends StatefulWidget {
  final List<String> models;
  final Function(String?) onChanged;

  const ModelSelectionBottomSheet({
    Key? key,
    required this.models,
    required this.onChanged,
  }) : super(key: key);

  @override
  _ModelSelectionBottomSheetState createState() =>
      _ModelSelectionBottomSheetState();
}

class _ModelSelectionBottomSheetState extends State<ModelSelectionBottomSheet> {
  TextEditingController searchController = TextEditingController();
  List<String> filteredModels = [];

  @override
  void initState() {
    super.initState();
    filteredModels = widget.models; // Initialisation avec la liste des modèles
  }

  // Fonction pour filtrer les modèles selon la recherche
  void filterModels(String query) {
    setState(() {
      filteredModels = widget.models
          .where((model) => model.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Barre de recherche
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  onChanged: filterModels,
                  decoration: InputDecoration(
                    hintText: 'Rechercher marque ou modèle...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              ),
              // Bouton de fermeture
              IconButton(
                icon: Icon(Icons.close),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Liste des modèles filtrée
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: filteredModels.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  leading: const Icon(Icons.directions_car),
                  title: Text(filteredModels[index]),
                  trailing: Icon(Icons.arrow_forward), // Flèche
                  onTap: () {
                    widget.onChanged(filteredModels[index]);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Fonction pour afficher la modal
void showModelSelection(
    BuildContext context, List<String> models, Function(String?) onChanged) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (BuildContext context) {
      return ModelSelectionBottomSheet(
        models: models,
        onChanged: onChanged,
      );
    },
  );
}
