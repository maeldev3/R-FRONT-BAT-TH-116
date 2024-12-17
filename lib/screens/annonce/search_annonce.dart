import 'package:automoto/api/api_annonce.dart';
import 'package:automoto/models/annonce.dart';
import 'package:automoto/models/annonces_response.dart';
import 'package:automoto/repositories/annonce_repository.dart';
import 'package:automoto/screens/annonce/list_annonce_screen.dart';
import 'package:automoto/widgets/annonce/filtre/color/modal_color_exterieur.dart';
import 'package:automoto/widgets/annonce/filtre/ConsommationEuro.dart';
import 'package:automoto/widgets/annonce/filtre/ma_recherche/ma_recherche.dart';
import 'package:flutter/material.dart';
import 'package:automoto/widgets/annonce/filtre/commun/filters_widgets.dart'; // Assurez-vous d'importer le bon fichier

class SearchAnnonce extends StatefulWidget {
  const SearchAnnonce({Key? key}) : super(key: key);

  @override
  _SearchAnnonceState createState() => _SearchAnnonceState();
}

class _SearchAnnonceState extends State<SearchAnnonce> {
  bool isAlarmSelected = false;
  bool isAntiDemarrageSelected = false;
  ScrollController _scrollController = ScrollController();

  RangeValues _priceRange = const RangeValues(1000, 10000);
  bool isSectionVisible = true;
  bool isConsommationSectionVisible = true;
  bool isYearSectionVisible = true;
  bool isMileageSectionVisible = true;
  bool isVisiblePrix = true;
  bool togglePowerVisibility = true;
  bool isPowerSectionVisible = true;
  bool isVisibleEquipement = true;

  String? _selectedModel;
  String? _selectedBrand;
  String? _selectedLocation;
  String? _selectedPayment;
  int selectedEuroValue = 1; // Valeur initiale, Euro 1
  String? _selectedColor; // Variable d'état pour stocker l'élément sélectionné

  List<String> selectedExteriorColors = [];
  List<String> selectedInteriorColors = [];

  List<String> items = []; // Liste pour les couleurs sélectionnées
  final List<String> _models = ['SUV', 'Berline', 'Moto'];
  final List<String> _brands = ['Toyota', 'BMW', 'Harley-Davidson'];
  final List<String> _locations = ['Paris', 'Lyon', 'Marseille'];
  final List<String> _payments = ['Espèces', 'Carte', 'Virement'];
  late AnnonceRepository _annonceRepository;
  int _totalResults = 54;
  bool _isLoading = true;
  List<Annonce> _annonces = [];
  int count_annonce = 0;
  late Future<AnnoncesResponse> _annoncesResponse;

  // Liste des équipements avec état des cases à cocher
  final Map<String, bool> equipmentList = {
    "4x4": false,
    "ABS": false,
    "Attache remorque": false,
    "Régulateur de distance": false,
    "Vitres électriques": false,
  };

  @override
  void dispose() {
    // Libérer le contrôleur lorsqu'il n'est plus nécessaire
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _annonceRepository = AnnonceRepository(apiService: AnnonceApiService());
    _fetchAnnonces();
  }

// Fonction pour gérer l'ajout des éléments sans doublon
  void _addCToItems(color) {
    setState(() {
      // Ajouter l'élément seulement s'il n'existe pas déjà dans la liste
      if (!items.contains(color)) {
        items.add(color); // Ajoute un élément à la liste si non présent
      } else {
        items.remove(color);
      }
    });
    _scrollToEnd();
  }

  void _addColorToItems(String color, String type) {
    setState(() {
      String prefixedColor = (type == 'exterieur')
          ? "La couleur de l'extérieur : $color"
          : "La couleur de l'intérieur : $color";

      if (type == 'exterieur') {
        // Gestion des couleurs extérieures
        if (selectedExteriorColors.contains(color)) {
          // Si la couleur est déjà sélectionnée, on la retire
          selectedExteriorColors.remove(color);
          items.remove(color);
          // Si la couleur sélectionnée est celle actuellement active, on la réinitialise
          _selectedColor = (_selectedColor == color) ? null : _selectedColor;
        } else {
          // Sinon, on l'ajoute à la sélection
          selectedExteriorColors.add(color);
          items.add(color);
          // On met à jour la couleur sélectionnée
          _selectedColor = color;
        }
        _fetchAnnonces(); // Actualise les annonces après modification
      } else if (type == 'interieur') {
        // Gestion des couleurs intérieures
        if (selectedInteriorColors.contains(color)) {
          // Si la couleur est déjà sélectionnée, on la retire
          selectedInteriorColors.remove(color);
          items.remove(color);
          // Si la couleur sélectionnée est celle actuellement active, on la réinitialise
          _selectedColor = (_selectedColor == color) ? null : _selectedColor;
        } else {
          // Sinon, on l'ajoute à la sélection
          selectedInteriorColors.add(color);
          items.add(color);
          // On met à jour la couleur sélectionnée
          _selectedColor = color;
        }
        _fetchAnnonces(); // Actualise les annonces après modification
      }
    });

    _scrollToEnd(); // Optionnel pour faire défiler la vue vers la fin
  }

  void _handleItemDeletion(String color) {
    setState(() {
      items.remove(color);
      selectedExteriorColors.remove(color);
      selectedInteriorColors.remove(color);
    });

    _fetchAnnonces();
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  // Méthode pour récupérer les annonces
  Future<void> _fetchAnnonces() async {
    Map<String, String> filters = {
      'couleur_exterieur': selectedExteriorColors.isNotEmpty
          ? '[${selectedExteriorColors.map((color) => '"$color"').join(', ')}]'
          : '[]',
      'couleur_interieur': selectedInteriorColors.isNotEmpty
          ? '[${selectedInteriorColors.map((color) => '"$color"').join(', ')}]'
          : '[]',
    };
    print('selectedExteriorColors $selectedInteriorColors');
    try {
      final response = await _annonceRepository.filterAnnonce(filters);
      setState(() {
        count_annonce = response.count;
        // _annonces = response.annonces;
      });
      print('count $count_annonce');
      // print('annonces $_annonces');
    } catch (e) {
      // Gérer l'erreur si nécessaire
      print('Erreur lors de la récupération des annonces: $e');
    }
  }

  void _scrollToEnd() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (!mounted || !_scrollController.hasClients)
        return; // Ensure the widget is mounted
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'chercher',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.black),
            onPressed: () {
              setState(() {
                isAlarmSelected = false;
                isAntiDemarrageSelected = false;
                _priceRange = const RangeValues(1000, 10000);
                _selectedModel = null;
                _selectedBrand = null;
                _selectedLocation = null;
                _selectedPayment = null;
                items.clear(); // Réinitialiser les couleurs sélectionnées
              });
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
            items: items,
            scrollController: _scrollController,
            onItemDeleted: _handleItemDeletion,
          ),
          SizedBox(height: 4.0),
          buildModelMarqueFilter(
            label: 'Modèle & marque',
            value: _selectedModel,
            items: _models,
            icon: Icons.directions_car,
            onChanged: (value) => setState(() {
              _selectedModel = value;
            }),
            context: context,
          ),
          SizedBox(height: 16.0),
          buildFilterSection(
            title: "Couleur et Garnissage Intérieur,Exterieur",
            icon: Icons.color_lens,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "La couleur de l'exterieur",
                ),
                if (isSectionVisible)
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: [
                      buildColorButton("Noir", Colors.black, _selectedColor,
                          (color) => _addColorToItems(color, 'exterieur')),
                      buildColorButton("Gris", Colors.grey, _selectedColor,
                          (color) => _addColorToItems(color, 'exterieur')),
                      buildColorButton(
                          "Argent",
                          Colors.blueGrey,
                          _selectedColor,
                          (color) => _addColorToItems(color, 'exterieur')),
                      buildColorButton("Blanc", Colors.white, _selectedColor,
                          (color) => _addColorToItems(color, 'exterieur')),
                      buildColorButton("Bleu", Colors.blue, _selectedColor,
                          (color) => _addColorToItems(color, 'exterieur')),
                      InkWell(
                        onTap: () => _navigateToColorSelection(context),
                        child: Text('Plus',
                            style: TextStyle(color: Colors.blue, fontSize: 12)),
                      ),
                    ],
                  ),
                SizedBox(height: 10),
                Text("Peinture"),
                buildFilterChips([
                  "Métallisé",
                ], _addCToItems),
                SizedBox(height: 10),
                Text(
                  "La couleur de l'intérieur",
                ),
                if (isSectionVisible)
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 4.0,
                    children: [
                      if (isSectionVisible)
                        buildColorButton(
                            "Fauve",
                            Color(0xFFC19A6B),
                            _selectedColor,
                            (color) => _addColorToItems(color, 'interieur')),
                      buildColorButton(
                          "Ivoire",
                          Color(0xFFFFFFF0),
                          _selectedColor,
                          (color) => _addColorToItems(color, 'interieur')),
                      buildColorButton(
                          "Marron",
                          Color(0xFFA52A2A),
                          _selectedColor,
                          (color) => _addColorToItems(color, 'interieur')),
                      buildColorButton(
                          "Rouge",
                          Color(0xFFFF0000),
                          _selectedColor,
                          (color) => _addColorToItems(color, 'interieur')),
                      buildColorButton(
                          "Beige",
                          Color(0xFFFFE4C4),
                          _selectedColor,
                          (color) => _addColorToItems(color, 'interieur')),
                      InkWell(
                        onTap: () => _navigateToColorSelection(context),
                        child: Text('Plus',
                            style: TextStyle(color: Colors.blue, fontSize: 12)),
                      ),
                    ],
                  ),
                SizedBox(height: 10),
                Text(
                  "Garniture",
                ),
                Wrap(
                  spacing: 8.0,
                  children: [
                    buildFilterChips([
                      "Alcantara",
                      "Tissu",
                      "Cuir",
                      "Cuir partiel",
                      "Autres",
                    ], _addCToItems),
                    InkWell(
                      onTap: () => print('Plus'),
                      child: Text('Plus',
                          style: TextStyle(color: Colors.blue, fontSize: 12)),
                    ),
                  ],
                ),
              ],
            ),
            isSectionVisible: isSectionVisible,
            toggleVisibility: () {
              setState(() {
                isSectionVisible = !isSectionVisible;
              });
            },
            toggleText: isSectionVisible
                ? "— Masquer tous les filtres inutilisés"
                : "— +Peinture",
          ),
          buildFilterSection(
            title: "Consommation en énergie",
            icon: Icons.energy_savings_leaf,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isConsommationSectionVisible)
                  buildFilterChips([
                    "Euro 1",
                    "Euro 2",
                    "Euro 3",
                    "Euro 4",
                  ], _addCToItems),

                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Norme d\'émissions Euro'),
                          content: ConsommationEuro(
                            selectedEuroValue: selectedEuroValue,
                            onEuroSelected: (int newValue) {
                              setState(() {
                                selectedEuroValue = newValue;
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
                )
                // ),
              ],
            ),
            isSectionVisible: isConsommationSectionVisible,
            toggleVisibility: () {
              setState(() {
                isConsommationSectionVisible = !isConsommationSectionVisible;
              });
            },
            toggleText: isConsommationSectionVisible
                ? "— Masquer tous les filtres inutilisés"
                : "— +Normed'émissions Euro, Catalyseur", // Correction du texte ici
          ),
          buildFilterSection(
            title: "Données élémentaires",
            icon: Icons.directions_car,
            isSectionVisible: isYearSectionVisible,
            toggleVisibility: () {
              setState(() {
                isYearSectionVisible = !isYearSectionVisible;
              });
            },
            toggleText: isYearSectionVisible ? "Moins" : "Plus",
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Année"),
                SizedBox(height: 8.0),
                buildFilterChips(["2024", "2023", "2022", "de 2021", "de 2019"],
                    _addCToItems),
                SizedBox(height: 8.0),
                if (isMileageSectionVisible) Text("Kilométrage (km)"),
                SizedBox(height: 8.0),
                if (isMileageSectionVisible)
                  buildFilterChips([
                    "à 20 000",
                    "à 30 000",
                    "à 50 000",
                    "à 100 000",
                    "50 000 - 100 000"
                  ], _addCToItems),
                if (isMileageSectionVisible) Text("Type de châssis"),
                SizedBox(height: 8.0),
                if (isMileageSectionVisible)
                  buildFilterChips([
                    "Break",
                    "4x4, suv & crossover",
                    "Cabriolet",
                    "Citadine",
                    "Pick-up"
                  ], _addCToItems),
              ],
            ),
          ),
          buildFilterSection(
              title: "Nombre de portes",
              icon: Icons.door_sliding,
              isSectionVisible: isMileageSectionVisible,
              toggleVisibility: () {
                setState(() {
                  isMileageSectionVisible = !isMileageSectionVisible;
                });
              },
              toggleText: isMileageSectionVisible ? "Moins" : "Plus",
              content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isMileageSectionVisible)
                      buildFilterChips(
                          ["2 - 3", "4 - 5", "6 - 7"], _addCToItems)
                  ])),
          buildFilterSection(
              title: "Nombre de sièges",
              icon: Icons.chair,
              isSectionVisible: true,
              toggleVisibility: () {},
              toggleText: "",
              content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isMileageSectionVisible)
                      buildFilterChips(
                          ["1 - 2", "3 - 5", "6 - 8", "9+"], _addCToItems)
                  ])),
          SizedBox(height: 16.0),
          buildFilterSection(
            title: 'Prix et paiement',
            icon: Icons.euro,
            isSectionVisible: isSectionVisible,
            toggleVisibility: () {
              setState(() {
                isVisiblePrix = !isVisiblePrix;
              });
            },
            toggleText: isVisiblePrix
                ? 'Masquer tous les filtres inutilisés'
                : 'Afficher tous les filtres',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Prix d'achat
                ElevatedButton(
                  onPressed: () {},
                  child: Text('Prix d\'achat'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: 'De',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: 'À',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                // SuperDEAL et TVA déductible
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('SuperDEAL'),
                    Checkbox(value: false, onChanged: (value) {}),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('TVA déductible'),
                    Checkbox(value: false, onChanged: (value) {}),
                  ],
                ),
                SizedBox(height: 16),
                // Estimation de prix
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    priceChip('Très bon prix', true),
                    priceChip('Bon prix', false),
                    priceChip('Prix correct', true),
                  ],
                ),
              ],
            ),
          ),
          buildFilterSection(
            title: 'Données techniques',
            icon: Icons.electrical_services,
            isSectionVisible: true,
            toggleVisibility: () {
              setState(() {
                togglePowerVisibility = !togglePowerVisibility;
              });
            },
            toggleText:
                isPowerSectionVisible ? "Masquer la puissance" : "Puissance",
            content:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              buildSectionTitle("Carburant"),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  filterChip("Essence"),
                  filterChip("Diesel"),
                  filterChip("Électrique/Essence",
                      icon: Icons.bolt, iconColor: Colors.teal),
                  filterChip("Électrique",
                      icon: Icons.bolt, iconColor: Colors.blue),
                  GestureDetector(
                    onTap: () {},
                    child: Text("Plus", style: TextStyle(color: Colors.blue)),
                  ),
                ],
              ),
            ]),
          ),
          buildFilterSection(
            title: 'Équipements du véhicule',
            icon: Icons.chair, // Icône correspondant
            isSectionVisible: isSectionVisible,
            toggleVisibility: () {
              setState(() {
                isVisibleEquipement = !isVisibleEquipement;
              });
            },
            toggleText: isSectionVisible ? "Masquer tout" : "Afficher tout",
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
                    AnnonceListScreen(),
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
            "$count_annonce Résultats", // Affichage du nombre d'annonces
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          icon: const Icon(Icons.search, size: 24),
          backgroundColor: Colors.amber.shade700,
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

  void _navigateToColorSelection(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ColorSelectionPage(),
      ),
    );
  }
}
