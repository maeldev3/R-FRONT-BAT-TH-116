import 'package:automoto/api/api_annonce.dart';
import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
import 'package:automoto/models/model_marque.dart';

import 'package:automoto/repositories/annonce_repository.dart';
import 'package:automoto/repositories/brand_repository.dart';
import 'package:automoto/repositories/model_repository.dart';
import 'package:automoto/screens/Garages/brand_model_selection_screen.dart';
import 'package:automoto/screens/annonce/list_annonce_screen.dart';
import 'package:automoto/themes/code_couleur.dart';
import 'package:automoto/widgets/annonce/filtre/color/modal_color_exterieur.dart';
import 'package:automoto/widgets/annonce/filtre/ConsommationEuro.dart';
import 'package:automoto/widgets/annonce/filtre/color/modal_color_interieur.dart';
import 'package:automoto/models/filter_item.dart';
import 'package:automoto/widgets/annonce/filtre/ma_recherche/ma_recherche.dart';
import 'package:automoto/widgets/annonce/filtre/request/filter_state.dart';
import 'package:automoto/widgets/annonce/filtre/request/filter_swtich.dart';
import 'package:automoto/widgets/annonce/filtre/request/filters.dart';
import 'package:flutter/material.dart';
import 'package:automoto/widgets/annonce/filtre/commun/filters_widgets.dart'; // Assurez-vous d'importer le bon fichier

class SearchAnnonce extends StatefulWidget {
  const SearchAnnonce({Key? key}) : super(key: key);

  @override
  _SearchAnnonceState createState() => _SearchAnnonceState();
}

class _SearchAnnonceState extends State<SearchAnnonce> {
  final FilterState filterState = FilterState();
  // final FilterItem _filterItem = FilterItem();

  List<BrandVehicle> _brandVehiclesList = [];
  List<BrandVehicle> _selectedBrandVehicles = [];
  List<ModelBrand> _modeleVehiclesList = [];
  List<ModelBrand> _selectedModeleVehicles = [];

  bool isLoading = false;

  final _brandRepository = BrandRepository();
  final _modelbrandRepository = ModelBrandRepository();

  List<int> selectedVehicleIds = [];
  List<int> brandIds = [];
  List<int> modelIds = [];

  final Map<String, bool> equipmentList = {
    "4x4": false,
    "ABS": true,
    "Attache remorque": false,
    "Régulateur de distance": false,
    "Vitres électriques": false,
  };

  final Map<String, bool> historique_vehicule = {
    "Voiture non-fumeur": false,
    "Avec carnet d'entretient ": false,
  };

  final Map<String, bool> garanties = {
    "Garantie": false,
    "HU/AU nouveau ": false,
  };

  @override
  void dispose() {
    filterState.scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    filterState.annonceRepository =
        AnnonceRepository(apiService: AnnonceApiService());
    _fetchAnnonces();
    fetchBrands();
    fetchModelsBySelectedBrands;
  }

  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<BrandVehicle> fetchedBrand =
          await _brandRepository.fetchAllBrandVehicle();
      setState(() {
        _brandVehiclesList = fetchedBrand;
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

  void fetchModelsBySelectedBrands() async {
    setState(() {
      isLoading = true;
    });

    try {
      List<int> selectedBrandIds =
          _selectedBrandVehicles.map((brand) => brand.id!).toList();

      List<ModelBrand> fetchedModels =
          await _modelbrandRepository.fetchModelsByBrandId(selectedBrandIds);

      setState(() {
        _modeleVehiclesList = fetchedModels;
        isLoading = false;
      });

      // Afficher les modèles récupérés groupés par marque
      Map<int, List<String>> modelsByBrand = {};
      for (var brandId in selectedBrandIds) {
        modelsByBrand[brandId] = fetchedModels
            .where((model) => model.brandId == brandId)
            .map((m) => m.name ?? "Nom inconnu")
            .toList();
      }

      modelsByBrand.forEach((brandId, models) {
        print(
            "Marque ID $brandId : ${models.isNotEmpty ? models : "Aucun modèle trouvé"}");
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Erreur lors du chargement des modèles : $error'),
        ),
      );
    }
  }

// Fonction pour gérer l'ajout des éléments sans doublon
  void _addCToItems(color) {
    setState(() {
      if (!filterState.items.contains(color)) {
        filterState.items
            .add(color); // Ajoute un élément à la liste si non présent
      } else {
        filterState.items.remove(color);
      }
    });
    _scrollToEnd();
  }

  void _addTabToItems(item, String type) {
    setState(() {
      // Déterminer la liste cible et le texte associé
      // List<String> targetList = _getTargetList(type);
      FilterSwtich filterSwtich = FilterSwtich(filterState);
      List<String> targetList = filterSwtich.getTargetList(type);

      FilterItem itemWithDetails = FilterItem(
        key: item,
        name: filterSwtich.getItemWithPrefix(item, type),
        type: type,
      );

      String? selectedColor = filterState.selectedColor;
      // _updateFilterList(item, targetList, itemWithDetails);

      filterSwtich.updateFilterList(item, targetList, itemWithDetails);

      // Mettre à jour la couleur sélectionnée si applicable
      if (type == 'exterieur' || type == 'interieur') {
        filterState.selectedColor =
            (selectedColor == item && !targetList.contains(item)) ? null : item;
      }

      _fetchAnnonces(); // Actualise les annonces
    });

    _scrollToEnd();
  }

  void _handleItemDeletion(item) {
    setState(() {
      filterState.items.remove(item);
      filterState.selectedExteriorColors.remove(item.key);
      filterState.selectedInteriorColors.remove(item.key);
      filterState.selectedGarniture.remove(item.key);
      filterState.selectedEmissionc02.remove(item.key);
      filterState.selectedCritairs.remove(item.key);
      filterState.selectedType_vehicule.remove(item.key);
      filterState.selectedBoitedeVitesse.remove(item.key);
      filterState.selectedAnnee.remove(item.key);
      filterState.selectedtypecarburant.remove(item.key);
      filterState.selectedKilometrage.remove(item.key);
      filterState.selectedNombreDePorte.remove(item.key);
      filterState.selectedNombreDePlace.remove(item.key);
      filterState.selectedPuissanceDin.remove(item.key);
      filterState.selectedPuissanceFiscal.remove(item.key);
      filterState.selectedEtatVehicule.remove(item.key);
      filterState.selectedVender.remove(item.key);
      filterState.brandId.remove(item.key);
      filterState.modelId.remove(item.key);
    });

    _fetchAnnonces();
    filterState.scrollController.animateTo(
      filterState.scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void resetFilters() {
    setState(() {
      filterState.selectedModel = null;
      filterState.selectedBrand = null;
      filterState.selectedLocation = null;
      filterState.selectedPayment = null;
      filterState.selectedExteriorColors = [];
      filterState.selectedInteriorColors = [];
      filterState.selectedGarniture = [];
      filterState.selectedEmissionc02 = [];
      filterState.selectedCritairs = [];
      filterState.selectedType_vehicule = [];
      filterState.selectedBoitedeVitesse = [];
      filterState.selectedtypecarburant = [];
      filterState.selectedAnnee = [];
      filterState.selectedKilometrage = [];
      filterState.selectedNombreDePorte = [];
      filterState.selectedNombreDePlace = [];
      filterState.selectedPuissanceDin = [];
      filterState.selectedPuissanceFiscal = [];

      filterState.selectedEtatVehicule = [];
      filterState.selectedVender = [];
      filterState.brandId = [];
      filterState.modelId = [];

      filterState.items.clear();
    });
    _fetchAnnonces();
  }

  // Méthode pour récupérer les annonces
  Future<void> _fetchAnnonces() async {
    filterState.filters = createFilters(
      filterState.selectedExteriorColors,
      filterState.selectedInteriorColors,
      filterState.selectedGarniture,
      filterState.selectedEmissionc02,
      filterState.selectedCritairs,
      filterState.selectedType_vehicule,
      filterState.selectedBoitedeVitesse,
      filterState.selectedtypecarburant,
      filterState.selectedAnnee,
      filterState.selectedKilometrage,
      filterState.selectedNombreDePorte,
      filterState.selectedNombreDePlace,
      filterState.selectedPuissanceDin,
      filterState.selectedPuissanceFiscal,
      filterState.selectedEtatVehicule,
      filterState.selectedVender,
      filterState.brandId,
      filterState.modelId,
    );

    try {
      print('filterState.filters ${filterState.filters}');
      final response = await filterState.annonceRepository
          .filterAnnonce(filterState.filters);
      setState(() {
        filterState.count_annonce = response.count;
        filterState.annonces = response.annonces;
      });
      // print('count $filterState.count_annonce');
      // print('annonces $_annonces');
    } catch (e) {
      // Gérer l'erreur si nécessaire
      print('Erreur lors de la récupération des annonces: $e');
    }
  }

  void _scrollToEnd() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (!mounted || !filterState.scrollController.hasClients)
        return; // Ensure the widget is mounted
      filterState.scrollController.animateTo(
        filterState.scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void _handlePowerRangeUpdate() {
    String fromText = filterState.fromController.text;
    String toText = filterState.toController.text;

    // Variables de validation
    bool isFromValid = true;
    bool isToValid = true;

    if (fromText.isNotEmpty && toText.isNotEmpty) {
      int from = int.tryParse(fromText) ?? 0;
      int to = int.tryParse(toText) ?? 0;

      if (from <= 0) {
        isFromValid = false;
      }

      if (to <= 0 || to <= from) {
        isToValid = false;
      }

      // Si les deux valeurs sont valides
      if (isFromValid && isToValid) {
        String unit =
            filterState.isCHSelected ? 'puissance_fiscale' : 'puissance_din';
        String formattedRange = '$from - $to';
        _addTabToItems(formattedRange, unit);
      }
    } else {
      // Gérer les cas où l'un des champs est vide
      if (fromText.isEmpty) isFromValid = false;
      if (toText.isEmpty) isToValid = false;
    }

    // Met à jour l'état pour refléter les validations
    setState(() {
      filterState.isFromValid = isFromValid;
      filterState.isToValid = isToValid;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Chercher',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 12,
            // fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.black),
            onPressed: () {
              resetFilters(); // Appeler la fonction de réinitialisation
            },
            tooltip: 'Réinitialiser les filtres',
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(12.0),
        children: [
          MaRecherche(
            title: 'Ma recherche',
            items: filterState.items,
            scrollController: filterState.scrollController,
            onItemDeleted: _handleItemDeletion,
          ),
          SizedBox(height: 4.0),
          // buildModelMarqueFilter(
          //   label: 'Modèle & marque',
          //   value: filterState.selectedModel,
          //   items: filterState.models,
          //   icon: Icons.directions_car,
          //   onChanged: (value) => setState(() {
          //     filterState.selectedModel = value;
          //   }),
          //   context: context,
          // ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BrandModelSelectionScreen(
                    brandVehiclesList: _brandVehiclesList,
                    onSelectBrand: (selectedBrand, selectedModels) {
                      setState(() {
                        if (!_selectedBrandVehicles
                            .any((brand) => brand.name == selectedBrand.name)) {
                          _selectedBrandVehicles.add(selectedBrand);
                          brandIds.add(selectedBrand.id!);
                        }

                        // Ajout des modèles sans supprimer les anciens
                        for (var model in selectedModels) {
                          if (!_selectedModeleVehicles
                              .any((m) => m.id == model.id)) {
                            _selectedModeleVehicles.add(model);
                          }
                        }

                        // Mise à jour des modelIds
                        for (var model in selectedModels) {
                          if (!modelIds.contains(int.parse(model.id!))) {
                            modelIds.add(int.parse(model.id!));
                          }
                        }
                      });
                    },
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15))),
            child: Text("Seléctionnez marques et modèles"),
          ),
          SizedBox(height: 4.0),
          buildFilterSection(
            title: 'Prix et paiement',
            icon: Icons.euro,
            isSectionVisible: filterState.isSectionVisible,
            toggleVisibility: () {
              setState(() {
                filterState.isVisiblePrix = !filterState.isVisiblePrix;
              });
            },
            toggleText: filterState.isVisiblePrix
                ? 'Masquer tous les filtres inutilisés'
                : 'Afficher tous les filtres',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (filterState.isVisiblePrix)
                  // Prix d'achat
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      'Prix d\'achat',
                      style: TextStyle(
                        fontSize: 14,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                          vertical: 2, horizontal: 14), // Ajuste la hauteur ici
                    ),
                  ),
                if (filterState.isVisiblePrix) SizedBox(height: 16),
                if (filterState.isVisiblePrix)
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: 'De',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 11,
                                horizontal: 10), // Ajuste la hauteur ici
                            isDense: true, // Rend le champ plus compact
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            labelText: 'À',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 11,
                                horizontal: 10), // Ajuste la hauteur ici
                            isDense: true, // Rend le champ plus compact
                          ),
                        ),
                      ),
                    ],
                  ),

                // Estimation de prix
                SizedBox(height: 8),
                if (filterState.isVisiblePrix)
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.grey),
                      SizedBox(width: 8),
                      Text(
                        'Estimation de prix',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                SizedBox(height: 8),
                // Les différents niveaux de prix
                if (filterState.isVisiblePrix)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      priceChip('Offre équitable', false),
                      SizedBox(width: 15),
                      priceChip('Bonne affaire', false),
                    ],
                  ),
                SizedBox(height: 8),
                priceChip('Très bonne affaire', false),
              ],
            ),
          ),
          SizedBox(height: 8.0),
          buildFilterSection(
            title: "Couleur et Garnissage Intérieur,Exterieur",
            icon: Icons.color_lens,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (filterState.isSectionVisible)
                  Text(
                    "La couleur de l'exterieur",
                  ),
                if (filterState.isSectionVisible)
                  Container(
                    margin: EdgeInsets.only(top: 8.0), // Marge externe en haut
                    padding:
                        EdgeInsets.symmetric(vertical: 8.0), // Padding vertical
                    alignment: Alignment
                        .topLeft, // Aligner les enfants en haut à gauche
                    child: Wrap(
                      spacing: 8.0, // Espacement horizontal entre les enfants
                      runSpacing: 4.0, // Espacement vertical entre les enfants
                      children: [
                        if (filterState.isSectionVisible)
                          buildColorButton(
                              "Noir",
                              Colors.black,
                              filterState.selectedColor,
                              (color) =>
                                  _addTabToItems(color, 'couleur_exterieur')),
                        buildColorButton(
                            "Gris",
                            Colors.grey,
                            filterState.selectedColor,
                            (color) =>
                                _addTabToItems(color, 'couleur_exterieur')),
                        buildColorButton(
                            "Argent",
                            Colors.blueGrey,
                            filterState.selectedColor,
                            (color) =>
                                _addTabToItems(color, 'couleur_exterieur')),
                        buildColorButton(
                            "Blanc",
                            Colors.white,
                            filterState.selectedColor,
                            (color) =>
                                _addTabToItems(color, 'couleur_exterieur')),
                        buildColorButton(
                            "Bleu",
                            Colors.blue,
                            filterState.selectedColor,
                            (color) =>
                                _addTabToItems(color, 'couleur_exterieur')),
                        InkWell(
                          onTap: () => _navigateToColorSelection(context),
                          child: Container(
                            margin: EdgeInsets.only(
                                top: 14.0), // Marge pour l'élément "Plus"
                            child: Text(
                              'Plus',
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (filterState.isSectionVisible) SizedBox(height: 8),
                if (filterState.isSectionVisible) Text("Peinture"),
                if (filterState.isSectionVisible)
                  buildFilterChips([
                    "Métallisé",
                  ], _addCToItems),
                SizedBox(height: 10),
                if (filterState.isSectionVisible)
                  Text(
                    "La couleur de l'intérieur",
                  ),
                if (filterState.isSectionVisible)
                  Container(
                    margin: EdgeInsets.only(top: 8.0), // Marge externe en haut
                    padding:
                        EdgeInsets.symmetric(vertical: 8.0), // Padding vertical
                    alignment: Alignment
                        .topLeft, // Aligner les enfants en haut à gauche
                    child: Wrap(
                      spacing: 8.0, // Espacement horizontal entre les enfants
                      runSpacing: 4.0, // Espacement vertical entre les enfants
                      children: [
                        if (filterState.isSectionVisible)
                          buildColorButton(
                              "Fauve",
                              Color(0xFFC19A6B),
                              filterState.selectedColor,
                              (color) => _addTabToItems(color, 'interieur')),
                        buildColorButton(
                            "Ivoire",
                            Color(0xFFFFFFF0),
                            filterState.selectedColor,
                            (color) => _addTabToItems(color, 'interieur')),
                        buildColorButton(
                            "Marron",
                            Color(0xFFA52A2A),
                            filterState.selectedColor,
                            (color) => _addTabToItems(color, 'interieur')),
                        buildColorButton(
                            "Rouge",
                            Color(0xFFFF0000),
                            filterState.selectedColor,
                            (color) => _addTabToItems(color, 'interieur')),
                        buildColorButton(
                            "Beige",
                            Color(0xFFFFE4C4),
                            filterState.selectedColor,
                            (color) => _addTabToItems(color, 'interieur')),
                        InkWell(
                          onTap: () => _navigateToColorInterieur(context),
                          child: Container(
                            margin: EdgeInsets.only(
                                top: 14.0), // Marge pour l'élément "Plus"
                            child: Text(
                              'Plus',
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (filterState.isSectionVisible) SizedBox(height: 10),
                if (filterState.isSectionVisible)
                  Text(
                    "Garniture",
                  ),
                if (filterState.isSectionVisible)
                  Wrap(
                    spacing: 8.0,
                    children: [
                      buildFilterChipsList([
                        "Alcantara",
                        "Tissu",
                        "Cuir",
                        "Cuir partiel",
                        "Autres"
                      ], (item) => _addTabToItems(item, 'garniture'),
                          filterState.selectedGarniture),
                      InkWell(
                        onTap: () => print('Plus'),
                        child: Text('Plus',
                            style: TextStyle(color: Colors.blue, fontSize: 12)),
                      ),
                    ],
                  ),
              ],
            ),
            isSectionVisible: filterState.isSectionVisible,
            toggleVisibility: () {
              setState(() {
                filterState.isSectionVisible = !filterState.isSectionVisible;
              });
            },
            toggleText: filterState.isSectionVisible
                ? "— Masquer tous les filtres inutilisés"
                : "— +Peinture",
          ),
          buildFilterSection(
            title: "Consommation en énergie et critairs",
            icon: Icons.energy_savings_leaf,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (filterState.isConsommationSectionVisible)
                  Text("Consommations"),
                if (filterState.isConsommationSectionVisible)
                  buildFilterChipsList(
                      ["Euro 1", "Euro 2", "Euro 3", "Euro 4"],
                      (item) => _addTabToItems(item, 'emission_co2'),
                      filterState.selectedEmissionc02),
                if (filterState.isConsommationSectionVisible)
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('Norme d\'émissions Euro'),
                            content: ConsommationEuro(
                              selectedEuroValue: filterState.selectedEuroValue,
                              onEuroSelected: (int newValue) {
                                setState(() {
                                  filterState.selectedEuroValue = newValue;
                                });
                              },
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('Fermer'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text(
                      'Plus',
                      style: TextStyle(color: Colors.blue, fontSize: 12),
                    ),
                  ),
                if (filterState.isConsommationSectionVisible) Text("Critaires"),
                SizedBox(height: 8.0),
                if (filterState.isConsommationSectionVisible)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal, // Défilement horizontal
                    child: Row(
                      children: [
                        buildColorButton(
                            "0",
                            Colors.green,
                            filterState.selectedColor,
                            (color) => _addTabToItems(color, 'crit_air')),
                        SizedBox(width: 3.0),
                        buildColorButton(
                            "1",
                            Colors.purple,
                            filterState.selectedColor,
                            (color) => _addTabToItems(color, 'crit_air')),
                        SizedBox(width: 3.0),
                        buildColorButton(
                            "2",
                            Colors.yellow,
                            filterState.selectedColor,
                            (color) => _addTabToItems(color, 'crit_air')),
                        SizedBox(width: 3.0),
                        buildColorButton(
                            "3",
                            Colors.orange,
                            filterState.selectedColor,
                            (color) => _addTabToItems(color, 'crit_air')),
                        SizedBox(width: 3.0),
                        buildColorButton(
                            "4",
                            Colors.brown,
                            filterState.selectedColor,
                            (color) => _addTabToItems(color, 'crit_air')),
                      ],
                    ),
                  ),
                if (filterState.isConsommationSectionVisible)
                  InkWell(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('Norme d\'émissions Euro'),
                            content: ConsommationEuro(
                              selectedEuroValue: filterState.selectedEuroValue,
                              onEuroSelected: (int newValue) {
                                setState(() {
                                  filterState.selectedEuroValue = newValue;
                                });
                              },
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('Fermer'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text(
                      'Plus',
                      style: TextStyle(color: Colors.blue, fontSize: 12),
                    ),
                  ),
                SizedBox(height: 16.0),

                // Vignette écologique
              ],
            ),
            isSectionVisible: filterState.isConsommationSectionVisible,
            toggleVisibility: () {
              setState(() {
                filterState.isConsommationSectionVisible =
                    !filterState.isConsommationSectionVisible;
              });
            },
            toggleText: filterState.isConsommationSectionVisible
                ? "— Masquer tous les filtres inutilisés"
                : "— +Normed'émissions Euro, Catalyseur", // Correction du texte ici
          ),
          buildFilterSection(
            title: "Données élémentaires",
            icon: Icons.info,
            isSectionVisible: filterState.isYearSectionVisible,
            toggleVisibility: () {
              setState(() {
                filterState.isYearSectionVisible =
                    !filterState.isYearSectionVisible;
              });
            },
            toggleText: filterState.isYearSectionVisible ? "Moins" : "Plus",
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (filterState.isYearSectionVisible) Text("Année"),
                if (filterState.isYearSectionVisible) SizedBox(height: 8.0),
                if (filterState.isYearSectionVisible)
                  buildFilterChipsList([
                    "2024",
                    "2023",
                    "2022",
                    "2021",
                    "2019",
                    "2018",
                    "2017",
                    "2015",
                    "2000",
                  ], (item) => _addTabToItems(item, 'annee'),
                      filterState.selectedAnnee),
                if (filterState.isYearSectionVisible)
                  InkWell(
                    onTap: () => _navigateToColorSelection(context),
                    child: Container(
                      margin: EdgeInsets.only(
                          top: 14.0), // Marge pour l'élément "Plus"
                      child: Text(
                        'Plus',
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                if (filterState.isYearSectionVisible) SizedBox(height: 8.0),
                if (filterState.isYearSectionVisible)
                  if (filterState.isMileageSectionVisible)
                    if (filterState.isYearSectionVisible)
                      Text("Kilométrage (km)"),
                SizedBox(height: 8.0),
                if (filterState.isYearSectionVisible)
                  if (filterState.isMileageSectionVisible)
                    buildFilterTabInt([
                      ["20000"],
                      ["57190"],
                      ["84147"],
                      ["57190 - 84147"]
                    ], (item) => _addTabToItems(item, 'kilometrage'),
                        filterState.selectedKilometrage),
                if (filterState.isMileageSectionVisible)
                  Text("Type de châssis"),
                SizedBox(height: 8.0),
                if (filterState.isMileageSectionVisible)
                  buildFilterChipsList([
                    "Break",
                    "4x4, suv & crossover",
                    "Cabriolet",
                    "Citadine",
                    "Pick-up"
                  ], (item) => _addTabToItems(item, 'type_de_vehicule'),
                      filterState.selectedType_vehicule),
              ],
            ),
          ),
          buildFilterSection(
            title: 'Données techniques',
            icon: Icons.electrical_services,
            isSectionVisible: true,
            toggleVisibility: () {
              setState(() {
                filterState.togglePowerVisibility =
                    !filterState.togglePowerVisibility;
              });
            },
            toggleText: filterState.isPowerSectionVisible
                ? "Masquer tous les filtres inutilisés"
                : "Afficher les filtres",
            content:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  if (filterState.togglePowerVisibility)
                    buildSectionTitle("Puissance"),
                  if (filterState.togglePowerVisibility)
                    Row(
                      children: [
                        ToggleButtons(
                          isSelected: [
                            filterState.isCHSelected,
                            !filterState.isCHSelected
                          ],
                          onPressed: (int index) {
                            setState(() {
                              filterState.isCHSelected = index == 0;
                              filterState.fromController.clear();
                              filterState.toController.clear();
                            });
                          },
                          borderRadius: BorderRadius.circular(20),
                          selectedColor: Colors.white,
                          color: Colors.black,
                          fillColor: Colors.black,
                          constraints:
                              BoxConstraints(minHeight: 36.0, minWidth: 60.0),
                          children: [
                            Text("CH"), // puissance_fiscal
                            Text("KW"), // puissance_din
                          ],
                        ),
                      ],
                    ),
                  if (filterState.togglePowerVisibility)
                    Row(
                      children: [
                        buildInputField(
                          "De",
                          filterState.fromController,
                          _handlePowerRangeUpdate,
                          filterState.isFromValid,
                        ),
                        SizedBox(width: 12.0),
                        buildInputField(
                          "À",
                          filterState.toController,
                          _handlePowerRangeUpdate,
                          filterState.isToValid,
                        ),
                      ],
                    ),
                  SizedBox(height: 16.0),
                  if (filterState.togglePowerVisibility)
                    buildSectionTitle("Carburant"),
                  if (filterState.togglePowerVisibility)
                    buildFilterChipsList([
                      "Essence",
                      "Diesel",
                      "Électrique",
                      "hybride",
                    ], (item) => _addTabToItems(item, 'type_carburant'),
                        filterState.selectedtypecarburant),
                  if (filterState.togglePowerVisibility)
                    GestureDetector(
                      onTap: () {},
                      child: Text("Plus", style: TextStyle(color: Colors.blue)),
                    ),
                ],
              ),
              if (filterState.togglePowerVisibility)
                buildSectionTitle("Transmission"),
              if (filterState.togglePowerVisibility)
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: [
                    if (filterState.togglePowerVisibility)
                      buildFilterChipsList([
                        "Automatique",
                        "Manuelle",
                      ], (item) => _addTabToItems(item, 'boite_de_vitesse'),
                          filterState.selectedBoitedeVitesse),
                  ],
                ),
              if (filterState.togglePowerVisibility)
                buildSectionTitle("Nombre de porte"),
              if (filterState.togglePowerVisibility)
                buildFilterTabInt([
                  ["2 - 3"],
                  ["4 - 5"],
                  ["6 - 7"],
                ], (item) => _addTabToItems(item, 'nombre_de_porte'),
                    filterState.selectedNombreDePorte),
              if (filterState.togglePowerVisibility)
                buildSectionTitle("Nombre de siège"),
              if (filterState.togglePowerVisibility)
                buildFilterTabInt([
                  ["1 - 2"],
                  ["3 - 5"],
                  ["6 - 8"],
                  ["9 - 32"]
                ], (item) => _addTabToItems(item, 'nombre_de_place'),
                    filterState.selectedNombreDePlace),
            ]),
          ),
          SizedBox(height: 16.0),
          buildFilterSection(
            title: 'Équipements du véhicule',
            icon: Icons.chair, // Icône correspondant
            isSectionVisible: filterState.isSectionVisible,
            toggleVisibility: () {
              setState(() {
                filterState.isVisibleEquipement =
                    !filterState.isVisibleEquipement;
              });
            },
            toggleText:
                filterState.isSectionVisible ? "Masquer tout" : "Afficher tout",
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Affichage dynamique des cases à cocher avec checkbox à droite
                ...equipmentList.entries.map((entry) {
                  return CheckboxListTile(
                    value: entry.value,
                    onChanged: (bool? value) {
                      setState(() {
                        equipmentList[entry.key] = value ?? false;
                      });
                    },
                    title: Text(entry.key),
                    controlAffinity:
                        ListTileControlAffinity.trailing, // Checkbox à droite
                    activeColor: Colors.blue,
                    dense: true,
                  );
                }).toList(),
              ],
            ),
          ),
          buildFilterSection(
            title: 'Historique du véhicule',
            icon: Icons.chair, // Icône correspondant
            isSectionVisible: filterState.isSectionVisible,
            toggleVisibility: () {
              setState(() {
                filterState.isVisibleEquipement =
                    !filterState.isVisibleEquipement;
              });
            },
            toggleText:
                filterState.isSectionVisible ? "Masquer tout" : "Afficher tout",
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Affichage dynamique des cases à cocher avec checkbox à droite
                ...historique_vehicule.entries.map((entry) {
                  return CheckboxListTile(
                    value: entry.value,
                    onChanged: (bool? value) {
                      setState(() {
                        historique_vehicule[entry.key] = value ?? false;
                      });
                    },
                    title: Text(entry.key),
                    controlAffinity:
                        ListTileControlAffinity.trailing, // Checkbox à droite
                    activeColor: Colors.blue,
                    dense: true,
                  );
                }).toList(),
                Text("Etat du vehicule"),
                buildFilterChipsList([
                  "Non endommagé",
                  "Endommagé",
                ], (item) => _addTabToItems(item, 'etat_vehicule'),
                    filterState.selectedEtatVehicule),
              ],
            ),
          ),
          buildFilterSection(
            title: 'Vendeur et certifications',
            icon: Icons.chair, // Icône correspondant
            isSectionVisible: filterState.isSectionVisible,
            toggleVisibility: () {
              setState(() {
                filterState.isVisibleEquipement =
                    !filterState.isVisibleEquipement;
              });
            },
            toggleText:
                filterState.isSectionVisible ? "Masquer tout" : "Afficher tout",
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildSectionTitle("Vendeur"),

                buildFilterChipsList([
                  "Professionnel",
                  "Particuliers",
                  "Agent",
                  "Garagiste",
                  "Intermédiaire",
                ], (item) => _addTabToItems(item, 'vendeur'),
                    filterState.selectedVender),

                // Affichage dynamique des cases à cocher avec checkbox à droite
                ...garanties.entries.map((entry) {
                  return CheckboxListTile(
                    value: entry.value,
                    onChanged: (bool? value) {
                      setState(() {
                        // Met à jour la valeur de la garantie
                        garanties[entry.key] = value ?? false;

                        // Ajoute l'élément à l'état si la case est cochée
                        if (value == true) {
                          _addTabToItems(entry.key, 'garanties');
                          filterState.selectedGaranties = entry.key;
                        }
                      });
                    },
                    title: Text(entry.key),
                    controlAffinity:
                        ListTileControlAffinity.trailing, // Checkbox à droite
                    activeColor: Colors.blue,
                    dense: true,
                  );
                }).toList(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        height: 45.0, // Hauteur souhaitée
        width: 350.0, // Largeur souhaitée
        child: FloatingActionButton.extended(
          onPressed: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    AnnonceListScreen(
                  annonces: filterState.annonces,
                  count: filterState.count_annonce,
                  filters: filterState.filters,
                  items: filterState.items,
                  onItemDeleted: _handleItemDeletion,
                ),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                  const begin = Offset(1.0, 0.0);
                  const end = Offset.zero;
                  final tween = Tween(begin: begin, end: end);
                  final offsetAnimation = animation.drive(tween);

                  return SlideTransition(
                    position: offsetAnimation,
                    child: child,
                  );
                },
              ),
            );
          },
          label: Text(
            "${filterState.count_annonce} Résultats",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          icon: const Icon(Icons.search, size: 24),
          backgroundColor: CodeCouleur.lightTheme.primaryColor,
          foregroundColor: Colors.white,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  void _navigateToColorSelection(BuildContext context) async {
    final List<String>? selectedColors = await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ColorSelectionPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var fadeAnimation = Tween(begin: 0.0, end: 1.0).animate(animation);
          var slideAnimation = Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
              .chain(CurveTween(curve: Curves.easeInOut))
              .animate(animation);

          return FadeTransition(
            opacity: fadeAnimation,
            child: SlideTransition(position: slideAnimation, child: child),
          );
        },
      ),
    );

    if (selectedColors != null && selectedColors.isNotEmpty) {
      // Ajouter les couleurs retournées dans buildFilterChips
      for (var color in selectedColors) {
        _addTabToItems(color, 'exterieur');
      }
      setState(() {});
    }
  }

  void _navigateToColorInterieur(BuildContext context) async {
    final List<String>? selectedColors = await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ModalColorInterieur(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var fadeAnimation = Tween(begin: 0.0, end: 1.0).animate(animation);
          var slideAnimation = Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
              .chain(CurveTween(curve: Curves.easeInOut))
              .animate(animation);

          return FadeTransition(
            opacity: fadeAnimation,
            child: SlideTransition(position: slideAnimation, child: child),
          );
        },
      ),
    );

    if (selectedColors != null && selectedColors.isNotEmpty) {
      // Ajouter les couleurs retournées dans buildFilterChips
      for (var color in selectedColors) {
        _addTabToItems(color, 'interieur');
      }
      setState(() {});
    }
  }
}
