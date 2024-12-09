import 'package:flutter/material.dart';
import 'package:search_choices/search_choices.dart';
import '../../../models/model_marque.dart';
import '../../../repositories/model_repository.dart';

class SelectBrandModel extends StatefulWidget {
  final Function(String) onBrandSelected;
  final Function(String) onModelSelected;
  final Function(String) onBrandIdSelected;

  const SelectBrandModel({
    Key? key,
    required this.onBrandSelected,
    required this.onModelSelected,
    required this.onBrandIdSelected,
  }) : super(key: key);

  @override
  _selectBrandModel createState() => _selectBrandModel();
}

class _selectBrandModel extends State<SelectBrandModel> {
  String? selectedBrand;
  String? selectedBrandId;
  String? selectedModel;
  List<ModelBrand> brands = [];
  List<ModelBrand> modelsVehicule = [];
  List<ModelBrand> filteredBrands = [];
  final _modelRepository = ModelBrandRepository();
  bool isLoading = false;
  bool isModelLoading = false;
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    fetchBrands(); // Récupérer les marques dès que le widget est initialisé
  }

  // Récupérer les marques du repository
  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<ModelBrand> fetchedBrands = await _modelRepository.fetchModelbrand();
      setState(() {
        brands = fetchedBrands;
        filteredBrands = fetchedBrands; // Initialiser avec toutes les marques

        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des marques : $error'),
        ),
      );
    }
  }

  void filterBrands(String query) {
    setState(() {
      searchQuery = query; // Mettre à jour la requête de recherche
      filteredBrands = brands.where((brand) {
        return brand.name != null &&
            brand.name!.toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  // Récupérer les modèles en fonction de l'ID de la marque sélectionnée
  void fetchModels(String brandId) async {
    setState(() {
      isModelLoading = true;
    });
    try {
      List<ModelBrand> fetchedModels =
          await _modelRepository.fetchModelsByBrand(brandId);
      setState(() {
        modelsVehicule = fetchedModels;
        isModelLoading = false;
      });
    } catch (error) {
      setState(() {
        isModelLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des modèles : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          if (isLoading) CircularProgressIndicator(),
          if (!isLoading) ...[
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[200],
              ),
              child: SearchChoices.single(
                items: brands
                    .map((brand) => DropdownMenuItem<String>(
                          value: brand.id,
                          child: Text(
                            brand.name ?? 'Nom non disponible',
                            style: TextStyle(color: Colors.black),
                          ),
                        ))
                    .toList(),
                value: selectedBrand,
                hint: selectedBrand != null ? selectedBrand : "Marque",
                searchHint: "Recherche...",
                onChanged: (value) {
                  setState(() {
                    final selectedBrandObj = brands.firstWhere(
                      (brand) => brand.id == value,
                      orElse: () => ModelBrand(id: '', name: 'Inconnu'),
                    );

                    if (selectedBrandObj != null) {
                      widget.onBrandSelected(selectedBrandObj.name!);
                      selectedBrand = selectedBrandObj.name;
                    } else {
                      print(
                          'Aucune marque correspondante trouvée pour l\'ID: $selectedBrand');
                    }

                    modelsVehicule = [];
                    selectedModel = null;
                    fetchModels(
                        value!); // Charger les modèles associés à la marque sélectionnée
                  });
                },
                isExpanded: true,
                displayClearIcon: false,
                style: TextStyle(
                    color: Colors.black), // Couleur du texte sélectionné
                underline: SizedBox(), // Enlève la ligne en dessous du champ
              ),
            ),
            SizedBox(height: 10), // Espacement vertical
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0), // Coins arrondis
                border: Border.all(
                  color: Colors.black, // Couleur de la bordure
                  width: 1.0, // Épaisseur de la bordure
                ),
              ),
              child: isModelLoading
                  ? Center(
                      child:
                          CircularProgressIndicator(), // Indicateur de chargement centré
                    )
                  : SearchChoices.single(
                      items: modelsVehicule
                          .map((model) => DropdownMenuItem<String>(
                                value: model.id,
                                child: Text(
                                  model.name ?? 'Nom non disponible',
                                  style: TextStyle(
                                      color: Colors.black), // Couleur du texte
                                ),
                              ))
                          .toList(),
                      value: selectedModel,
                      hint: "Modèle",
                      searchHint: "Recherche...",
                      onChanged: (value) {
                        setState(() {
                          selectedModel = value;
                          var selectedModelObject = modelsVehicule.firstWhere(
                              (model) => model.id.toString() == value);
                          widget.onModelSelected(selectedModelObject.name!);
                          widget.onBrandIdSelected(selectedModelObject.id!);
                          selectedBrandId = selectedModelObject.id;
                        });
                      },
                      isExpanded: true,
                      displayClearIcon: false,
                      style: TextStyle(
                          color: Colors.black), // Couleur du texte sélectionné
                      underline: SizedBox(),
                    ),
            ),
          ],
        ],
      ),
    );
  }
}
