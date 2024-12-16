import 'package:automoto/api/api_annonce.dart';
import 'package:automoto/models/annonce.dart';
import 'package:automoto/repositories/annonce_repository.dart';
import 'package:automoto/screens/annonce/list_annonce_screen.dart';
import 'package:automoto/widgets/annonce/color/ext.dart';
import 'package:automoto/widgets/annonce/filtre/ConsommationEuro.dart';
import 'package:flutter/material.dart';
import 'package:automoto/widgets/annonce/filtre/filters_widgets.dart'; // Assurez-vous d'importer le bon fichier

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
  String? _selectedModel;
  String? _selectedBrand;
  String? _selectedLocation;
  String? _selectedPayment;
  int selectedEuroValue = 1; // Valeur initiale, Euro 1

  List<String> items = []; // Liste pour les couleurs sélectionnées

  final List<String> _models = ['SUV', 'Berline', 'Moto'];
  final List<String> _brands = ['Toyota', 'BMW', 'Harley-Davidson'];
  final List<String> _locations = ['Paris', 'Lyon', 'Marseille'];
  final List<String> _payments = ['Espèces', 'Carte', 'Virement'];
  late AnnonceRepository _annonceRepository;
  int _totalResults = 54;
  bool _isLoading = true;
  List<Annonce> _annonces = [];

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
  void _addColorToItems(color) {
    setState(() {
      // Ajouter l'élément seulement s'il n'existe pas déjà dans la liste
      if (!items.contains(color)) {
        items.add(color); // Ajoute un élément à la liste si non présent
      }
    });
    _scrollToEnd();
  }

//   // Fonction pour faire défiler vers la fin
//   void _scrollToEnd() {
//     // Utiliser Future.delayed pour s'assurer que l'ajout d'élément est fait avant le défilement
//     Future.delayed(Duration(milliseconds: 100), () {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }


// Future<void> _fetchAnnonces() async {
//     try {
//       final annonces = await _annonceRepository.filterAnnonce();
//       setState(() {
//         _annonces = annonces;
//         print('annonces ${annonces}');
//         // _filteredAnnonces = annonces; // Initialise la liste filtrée
//         _isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         _isLoading = false;
//       });
//       print(error); // Debug: print error message
//     }
//   }


Future<void> _fetchAnnonces() async {
  try {
    final annonces = await _annonceRepository.filterAnnonce();
    if (!mounted) return; // Ensure the widget is still in the tree
    setState(() {
      // _annonces = annonces;
      print('annonces ${annonces}');
      _isLoading = false;
    });
  } catch (error) {
    if (!mounted) return;
    setState(() {
      _isLoading = false;
    });
    print(error);
  }
}

void _scrollToEnd() {
  Future.delayed(Duration(milliseconds: 100), () {
    if (!mounted || !_scrollController.hasClients) return; // Ensure the widget is mounted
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
          'cherche',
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
          Padding(
            padding: const EdgeInsets.only(bottom: 2.0),
            child: Text(
              'Ma recherche (${items.length})',
              style: TextStyle(
                fontSize: 16,
                // fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            controller: _scrollController, // Associer le contrôleur
            child: Wrap(
              spacing: 8.0, // Espacement horizontal entre les Chips
              children: [
                if (items.isNotEmpty)
                  ...items.map((color) {
                    return Chip(
                      label: Text(color),
                      deleteIcon: Icon(Icons.close),
                      onDeleted: () {
                        setState(() {
                          items.remove(color);
                        });
                        // Après la suppression, faire défiler vers la fin
                        _scrollToEnd();
                      },
                    );
                  }).toList(),
              ],
            ),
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
            title: "Couleur et Garnissage Intérieur",
            icon: Icons.color_lens,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isSectionVisible)
                  Text("Additif de couleur", style: TextStyle()),
                if (isSectionVisible)
                  Wrap(
                    spacing: 4.0,
                    runSpacing: 4.0,
                    children: [
                      buildColorButton("Noir", Colors.black, _addColorToItems),
                      buildColorButton("Rouge", Colors.red, _addColorToItems),
                      buildColorButton("Blanc", Colors.white, _addColorToItems),
                      buildColorButton("Bleu", Colors.blue, _addColorToItems),
                      InkWell(
                        onTap: () => _navigateToColorSelection(context),
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: 16.0), // Ajouter un padding en haut
                          child: Text(
                            'Plus',
                            style: TextStyle(color: Colors.blue, fontSize: 12),
                          ),
                        ),
                      )
                    ],
                  ),
                SizedBox(height: 5.0),
                if (isSectionVisible)
                  Text("Peinture",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                if (isSectionVisible)
                  OutlinedButton(onPressed: () {}, child: Text('Métallisé')),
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
                  ], _addColorToItems),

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
                    _addColorToItems),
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
                  ], _addColorToItems),
                if (isMileageSectionVisible) Text("Type de châssis"),
                SizedBox(height: 8.0),
                if (isMileageSectionVisible)
                  buildFilterChips([
                    "Break",
                    "4x4, suv & crossover",
                    "Cabriolet",
                    "Citadine",
                    "Pick-up"
                  ], _addColorToItems),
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
                          ["2 - 3", "4 - 5", "6 - 7"], _addColorToItems)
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
                          ["1 - 2", "3 - 5", "6 - 8", "9+"], _addColorToItems)
                  ])),
          SizedBox(height: 16.0),
        ],
      ),
      floatingActionButton: SizedBox(
        height: 56.0, // Hauteur souhaitée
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
          label: const Text(
            "15266 Résultats", // Utilisation de l'opérateur null-aware pour éviter les erreurs si _annonces est null
           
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
