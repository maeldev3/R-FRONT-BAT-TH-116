import 'package:automoto/screens/inspections/inspection_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../models/checking/checking.dart';
import '../../repositories/category_repository.dart';
import '../../models/category/category.dart';
import '../../../widgets/checking/add/media_buttons.dart';
import '../../../widgets/checking/add/colorselect.dart';
import '../../repositories/checking_repository.dart';
import '../../api/api_checking.dart';
import 'dart:io';
import '../../../widgets/checking/add/Observation.dart';
import 'dart:convert'; // Importer le package pour la conversion JSON
import 'package:flutter/foundation.dart'
    show kIsWeb; // Import pour vérifier la plateforme

class CategoryCheckingScreen extends StatefulWidget {
  final int inspectionId;

  CategoryCheckingScreen({required this.inspectionId});
  @override
  _CategoryCheckingScreenState createState() => _CategoryCheckingScreenState();
}

class _CategoryCheckingScreenState extends State<CategoryCheckingScreen> {
  late Future<List<Category>> _categories;
  late CheckingRepository _checkingRepository;
  List<Checking> _checkings = [];
  final ImagePicker _picker = ImagePicker();
  int _currentCategoryIndex = 0;
  final List<Map<String, dynamic>> _selectedItems = [];
  bool _isLoading = false;
  List<Category> parentCategories = [];
  final _catParentRepository = CategoryRepository();

  @override
  void initState() {
    super.initState();
    _requestPermissions();
    final categoryRepository = CategoryRepository();
    _categories = categoryRepository.fetchCategories();
    _checkingRepository = CheckingRepository(ApiCheckings());
    _fetchParentCategories();

    _categories.then((categories) {
      setState(() {
        _checkings = categories.map((category) {
          return Checking(
            categoryId: category.id,
            parentId: category.parentId,
          );
        }).toList();
      });
    });
  }

  Future<void> _requestPermissions() async {
    // await [Permission.camera, Permission.storage].request();
    if (!kIsWeb) {
      // Vérification que ce n'est pas le Web
      await [Permission.camera, Permission.storage].request();
    } else {
      // Pas besoin de demander des permissions sur le Web
      print("Permissions not required for the Web platform.");
    }
  }

  Future<void> _fetchParentCategories() async {
    try {
      List<Category> fetchedParentCategories =
          await _catParentRepository.fetchParentCategories();
      setState(() {
        parentCategories = fetchedParentCategories;
      });
    } catch (e) {
      print('Erreur lors de la récupération des catégories parentes: $e');
    }
  }

  void _nextCategory() {
    bool allCategoriesChecked = _checkings
        .skip(_currentCategoryIndex)
        .take(1)
        .every((checking) => checking.color != null);

    if (allCategoriesChecked) {
      setState(() {
        _currentCategoryIndex = (_currentCategoryIndex + 1) % _checkings.length;
        // Update the category ID for the new category
        _addToSelectedItems(_checkings[_currentCategoryIndex]);
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'Veuillez sélectionner une couleur pour chaque catégorie.')),
      );
    }
  }

  void _previousCategory() {
    setState(() {
      _currentCategoryIndex =
          (_currentCategoryIndex - 1).clamp(0, _checkings.length - 1);
      // Update the category ID for the previous category
      _addToSelectedItems(_checkings[_currentCategoryIndex]);
    });
  }

  Future<void> _finishSelection() async {
    bool allColorsSelected = _checkings
        .skip(_currentCategoryIndex)
        .take(1)
        .every((checking) => checking.color != null);

    if (!allColorsSelected) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'Veuillez sélectionner une couleur pour chaque catégorie visible.')),
      );
      return;
    }

    if (_selectedItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Veuillez sélectionner au moins une catégorie.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    List<Checking> checkingsToSend = [];

    try {
      for (var item in _selectedItems) {
        final checking = Checking(
          color: item['color'],
          observation: item['observation'],
          categoryId: item['category_id'],
          inspectionId: item['inspection_id'],
          mediaFiles: item['file'] != null ? List<File>.from(item['file']) : [],
        );
        checkingsToSend.add(checking);
      }

      List<Map<String, dynamic>> jsonList =
          checkingsToSend.map((checking) => checking.toJson()).toList();
      await _checkingRepository.createCheckingRepository(jsonList);

      _showCompletionDialog();
    } catch (e) {
      print('Erreur lors de l\'envoi des informations : $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Terminé"),
          content: Text("Les informations ont été envoyées avec succès."),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => InspectionListScreen()),
    );
  }

  void _addToSelectedItems(Checking checking) {
    // final inspectionId = checking.inspectionId ?? 1;
    final inspectionId = widget.inspectionId;
    final existingItemIndex = _selectedItems.indexWhere((item) =>
        item['category_id'] == checking.categoryId &&
        item['inspection_id'] == inspectionId);

    if (existingItemIndex >= 0) {
      _selectedItems[existingItemIndex]['color'] = checking.color;
      _selectedItems[existingItemIndex]['observation'] = checking.observation;
      _selectedItems[existingItemIndex]['file'] = checking.mediaFiles;
    } else {
      _selectedItems.add({
        'color': checking.color,
        'observation': checking.observation,
        'category_id': checking.categoryId,
        'inspection_id': inspectionId,
        'file': checking.mediaFiles,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Vérification des Catégories'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<List<Category>>(
          future: _categories,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Erreur: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text('Aucune catégorie trouvée.'));
            }

            final categories = snapshot.data!;
            final currentCategories =
                _checkings.skip(_currentCategoryIndex).take(1).toList();

            final subCategories =
                categories.where((cat) => cat.parentId != null).toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildParentCategory(currentCategories),
                Expanded(
                  child: ListView.builder(
                    itemCount: currentCategories.length,
                    itemBuilder: (context, index) {
                      return _buildCheckingCard(
                          currentCategories[index], subCategories);
                    },
                  ),
                ),
                _buildNavigationButtons(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildParentCategory(List<Checking> currentCategories) {
    if (currentCategories.isEmpty) return SizedBox.shrink();
    final checking = currentCategories[0];
    final parentId = checking.parentId ?? 0; // Récupération du parentId ici
    final parentCategory = parentCategories.firstWhere(
      (category) => category.id == parentId,
      orElse: () => Category(
          id: 0,
          name: 'Inconnu',
          parentId: null), // Valeur par défaut si non trouvé
    );

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Text(
        '${parentCategory.name}', // Affiche le nom de la catégorie parent
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildCheckingCard(Checking checking, List<Category> categories) {
    Category? category;

    if (checking.categoryId != null) {
      category = categories.firstWhere(
        (cat) => cat.id == checking.categoryId,
        orElse: () => Category(id: -1, name: 'Catégorie Inconnue'),
      );
    }

    // return Card(
    //   margin: EdgeInsets.symmetric(vertical: 8.0),
    //   child: Padding(
    //     padding: const EdgeInsets.all(16.0),
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         Text('${category?.name ?? 'unconnu'}',
    //             style: TextStyle(fontSize: 15)),
    //         SizedBox(height: 20),
    //         ColorSelectionGrid(
    //           colorOptions: Checking.colorOptions,
    //           colorLabels: [
    //             'Bon État',
    //             'Contrôle Nécessaire',
    //             'Urgent à Réparer'
    //           ], // Ajoutez ici les étiquettes correspondantes
    //           selectedColor: checking.color,
    //           onColorSelected: (newColor) {
    //             setState(() {
    //               checking.color = newColor;
    //               _addToSelectedItems(checking);
    //             });
    //           },
    //         ),
    //         SizedBox(height: 20),
    //         ObservationList(
    //           categoryId: category?.id ?? 0,
    //           onObservationSelected: (observation) {
    //             setState(() {
    //               checking.observation = observation.description;
    //               _addToSelectedItems(checking);
    //             });
    //           },
    //         ),
    //         SizedBox(height: 10),
    //         MediaButtons(checking: checking, picker: _picker),
    //         SizedBox(height: 20),
    //       ],
    //     ),
    //   ),
    // );

    return Card(
      margin: EdgeInsets.symmetric(vertical: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.center, // Centre tout le contenu
          children: [
            Text(
              '${category?.name ?? 'Inconnu'}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey, // Couleur du texte du garage
              ),
            ),
            SizedBox(height: 20),
            // Grid de couleurs avec des étiquettes thématiques
            ColorSelectionGrid(
              colorOptions: Checking.colorOptions,
              colorLabels: [
                'Bon État',
                'Contrôle Nécessaire',
                'Urgent à Réparer',
              ],
              selectedColor: checking.color,
              onColorSelected: (newColor) {
                setState(() {
                  checking.color = newColor;
                  _addToSelectedItems(checking);
                });
              },
            ),
            SizedBox(height: 20),
            // Liste d'observations centrée
            ObservationList(
              categoryId: category?.id ?? 0,
              onObservationSelected: (observation) {
                setState(() {
                  checking.observation = observation.description;
                  _addToSelectedItems(checking);
                });
              },
            ),
            SizedBox(height: 10),
            // Boutons pour média centrés
            MediaButtons(checking: checking, picker: _picker),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Bouton précédent uniquement si l'index n'est pas 0
        if (_currentCategoryIndex > 0)
          ElevatedButton(
            onPressed: _previousCategory,
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(Colors.blueGrey),
              foregroundColor:
                  MaterialStateProperty.all(Colors.white), // Couleur du texte

              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16), // Bordures arrondies
                ),
              ),
              padding: MaterialStateProperty.all(
                EdgeInsets.symmetric(
                    vertical: 12, horizontal: 24), // Espacement interne
              ),
            ),
            child: Text(
              'Précédent',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),

        // Si la catégorie actuelle est la dernière, afficher le bouton "Envoyer"
        if (_currentCategoryIndex >= _checkings.length - 1)
          ElevatedButton(
            onPressed: _isLoading
                ? null
                : _finishSelection, // Désactiver si en chargement
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(
                _isLoading ? Colors.grey : Colors.green, // Vert pour Envoyer
              ),
              foregroundColor:
                  MaterialStateProperty.all(Colors.white), // Couleur du texte

              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16), // Bordures arrondies
                ),
              ),
              padding: MaterialStateProperty.all(
                EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              ),
            ),
            child: _isLoading
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Envoi en cours...',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ],
                  )
                : Text(
                    'Envoyer',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
          )
        else
          // Si ce n'est pas la dernière catégorie, afficher le bouton "Suivant"
          ElevatedButton(
            onPressed: _nextCategory,
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(Colors.blue),
              foregroundColor:
                  MaterialStateProperty.all(Colors.white), // Couleur du texte

              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16), // Bordures arrondies
                ),
              ),
              padding: MaterialStateProperty.all(
                EdgeInsets.symmetric(vertical: 12, horizontal: 24),
              ),
            ),
            child: Text(
              'Suivant',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
      ],
    );
  }

  // Widget _buildNavigationButtons() {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       // Bouton précédent uniquement si l'index n'est pas 0
  //       if (_currentCategoryIndex > 0)
  //         ElevatedButton(
  //           onPressed: _previousCategory,
  //           child: Text('Précédent'),
  //         ),

  //       // Si la catégorie actuelle est la dernière, afficher le bouton "Envoyer"
  //       if (_currentCategoryIndex >= _checkings.length - 1)
  //         ElevatedButton(
  //           onPressed: _isLoading
  //               ? null
  //               : _finishSelection, // Désactiver si en chargement
  //           child: _isLoading
  //               ? Row(
  //                   mainAxisSize: MainAxisSize.min,
  //                   children: [
  //                     SizedBox(
  //                       width: 20,
  //                       height: 20,
  //                       child: CircularProgressIndicator(strokeWidth: 2),
  //                     ),
  //                     SizedBox(width: 10),
  //                     Text('Envoi en cours...'),
  //                   ],
  //                 )
  //               : Text('Envoyer'),
  //         )
  //       else
  //         // Si ce n'est pas la dernière catégorie, afficher le bouton "Suivant"
  //         ElevatedButton(
  //           onPressed: _nextCategory,
  //           child: Text('Suivant'),
  //         ),
  //     ],
  //   );
  // }
}
