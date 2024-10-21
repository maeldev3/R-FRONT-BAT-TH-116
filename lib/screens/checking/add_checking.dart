// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
// import '../../models/checking/checking.dart';
// import '../../repositories/category_repository.dart';
// import '../../models/category/category.dart';
// import '../../../widgets/checking/add/media_buttons.dart';
// import '../../../widgets/checking/add/colorselect.dart';
// import '../../repositories/checking_repository.dart';
// import '../../api/api_checking.dart';
// import 'dart:io';

// class CategoryCheckingScreen extends StatefulWidget {
//   @override
//   _CategoryCheckingScreenState createState() => _CategoryCheckingScreenState();
// }

// class _CategoryCheckingScreenState extends State<CategoryCheckingScreen> {
//   late Future<List<Category>> _categories; // Future pour les catégories
//   late CheckingRepository _checkingRepository;
//   List<Checking> _checkings = []; // Liste initialement vide
//   final ImagePicker _picker = ImagePicker();
//   int _currentCategoryIndex = 0;
//   final List<Map<String, dynamic>> _selectedItems = [];

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//     final categoryRepository = CategoryRepository();
//     _categories =
//         categoryRepository.fetchCategories(); // Récupération des catégories
//     _checkingRepository = CheckingRepository(ApiCheckings());

//     // Attendre que la future des catégories soit résolue avant de créer _checkings
//     _categories.then((categories) {
//       setState(() {
//         // Créer _checkings en fonction du nombre de catégories
//         _checkings = List.generate(categories.length, (index) {
//           return Checking(categoryId: index + 1);
//         });
//       });
//     });
//   }

//   Future<void> _requestPermissions() async {
//     await [Permission.camera, Permission.storage].request();
//   }

//   void _nextCategory() {
//     setState(() {
//       if (_currentCategoryIndex + 3 < _checkings.length) {
//         _currentCategoryIndex += 3;
//       } else {
//         _currentCategoryIndex = 0;
//       }
//     });
//   }

//   void _previousCategory() {
//     setState(() {
//       if (_currentCategoryIndex - 3 >= 0) {
//         _currentCategoryIndex -= 3;
//       } else {
//         _currentCategoryIndex = 0;
//       }
//     });
//   }

//   Future<void> _finishSelection() async {
//     List<Checking> checkingsToSend = [];

//     try {
//       // Rassemblez les données à envoyer à partir de _selectedItems
//       for (var item in _selectedItems) {
//         if (item != null) {
//           final checking = Checking(
//             color: item['color'],
//             categoryId: item['category_id'],
//             inspectionId: item['inspection_id'],
//           );
//           print('Vérification : ${checking.toJson()}'); // Log pour déboguer
//           checkingsToSend.add(checking);
//         } else {
//           print('L\'élément est null : $item');
//         }
//       }

//       // Convertir la liste d'objets Checking en un tableau d'objets JSON
//       List<Map<String, dynamic>> jsonList =
//           checkingsToSend.map((checking) => checking.toJson()).toList();

//       // Affichez les données à envoyer
//       print('Données à envoyer : $jsonList');
//       await _checkingRepository.createCheckingRepository(jsonList);

//       // Affichage d'un message de succès
//       showDialog(
//         context: context,
//         builder: (context) {
//           return AlertDialog(
//             title: Text("Terminé"),
//             content: Text("Les informations ont été envoyées avec succès."),
//             actions: [
//               TextButton(
//                 onPressed: () {
//                   Navigator.of(context).pop(); // Fermer la boîte de dialogue
//                 },
//                 child: Text("OK"),
//               ),
//             ],
//           );
//         },
//       );
//     } catch (e) {
//       // Gérer les erreurs
//       print('Erreur lors de l\'envoi des informations : $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Vérification des Catégories'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: FutureBuilder<List<Category>>(
//           future: _categories,
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Center(child: CircularProgressIndicator());
//             } else if (snapshot.hasError) {
//               return Center(child: Text('Erreur: ${snapshot.error}'));
//             } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//               return Center(child: Text('Aucune catégorie trouvée.'));
//             }

//             final categories = snapshot.data!;
//             final List<Checking> currentCategories =
//                 _checkings.skip(_currentCategoryIndex).take(3).toList();

//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: currentCategories.length,
//                     itemBuilder: (context, index) {
//                       final checking = currentCategories[index];
//                       Category? category;
//                       if (checking.categoryId != null) {
//                         final categoryIndex = checking.categoryId! - 1;
//                         if (categoryIndex >= 0 &&
//                             categoryIndex < categories.length) {
//                           category = categories[categoryIndex];
//                         }
//                       }

//                       return Card(
//                         margin: EdgeInsets.symmetric(vertical: 8.0),
//                         child: Padding(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 '${category?.name ?? 'Inconnue'}',
//                                 style: TextStyle(fontSize: 15),
//                               ),
//                               ColorSelectionGrid(
//                                 colorOptions: Checking.colorOptions,
//                                 selectedColor: checking.color,
//                                 onColorSelected: (newColor) {
//                                   setState(() {
//                                     checking.color = newColor;

//                                     // Assurez-vous que inspectionId est assigné correctement
//                                     final inspectionId = checking
//                                             .inspectionId ??
//                                         7; // Utilisez une valeur par défaut ici

//                                     final existingItemIndex =
//                                         _selectedItems.indexWhere((item) =>
//                                             item['category_id'] ==
//                                                 checking.categoryId &&
//                                             item['inspection_id'] ==
//                                                 inspectionId);

//                                     if (existingItemIndex >= 0) {
//                                       // Mise à jour de la couleur pour l'élément existant
//                                       _selectedItems[existingItemIndex]
//                                           ['color'] = newColor;
//                                     } else {
//                                       // Ajout d'un nouvel élément à _selectedItems
//                                       _selectedItems.add({
//                                         'color': newColor,
//                                         'category_id': checking.categoryId,
//                                         'inspection_id': inspectionId,
//                                       });
//                                     }
//                                   });
//                                 },
//                               ),
//                               SizedBox(height: 8.0),
//                               MediaButtons(checking: checking, picker: _picker),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     ElevatedButton(
//                       onPressed: _previousCategory,
//                       child: Text('Précédent'),
//                     ),
//                     ElevatedButton(
//                       onPressed: () {
//                         // Vérifiez si toutes les catégories ont été sélectionnées
//                         if (_currentCategoryIndex + 3 >= _checkings.length) {
//                           _finishSelection(); // Appel de la méthode pour terminer
//                         } else {
//                           _nextCategory(); // Sinon, passer à la catégorie suivante
//                         }
//                       },
//                       child: Text(
//                         _currentCategoryIndex + 3 >= _checkings.length
//                             ? 'Envoyer'
//                             : 'Suivant',
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
// import '../../models/checking/checking.dart';
// import '../../repositories/category_repository.dart';
// import '../../models/category/category.dart';
// import '../../../widgets/checking/add/media_buttons.dart';
// import '../../../widgets/checking/add/colorselect.dart';
// import '../../repositories/checking_repository.dart';
// import '../../api/api_checking.dart';
// import 'dart:io';

// class CategoryCheckingScreen extends StatefulWidget {
//   @override
//   _CategoryCheckingScreenState createState() => _CategoryCheckingScreenState();
// }

// class _CategoryCheckingScreenState extends State<CategoryCheckingScreen> {
//   late Future<List<Category>> _categories;
//   late CheckingRepository _checkingRepository;
//   List<Checking> _checkings = [];
//   final ImagePicker _picker = ImagePicker();
//   int _currentCategoryIndex = 0;
//   final List<Map<String, dynamic>> _selectedItems = [];

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//     final categoryRepository = CategoryRepository();
//     _categories = categoryRepository.fetchCategories();
//     _checkingRepository = CheckingRepository(ApiCheckings());

//     // Attendre que la future des catégories soit résolue avant de créer _checkings
//     _categories.then((categories) {
//       setState(() {
//         _checkings = List.generate(categories.length, (index) {
//           return Checking(categoryId: index + 1);
//         });
//       });
//     });
//   }

//   Future<void> _requestPermissions() async {
//     await [Permission.camera, Permission.storage].request();
//   }

//   void _nextCategory() {
//     setState(() {
//       if (_currentCategoryIndex + 3 < _checkings.length) {
//         _currentCategoryIndex += 3;
//       } else {
//         _currentCategoryIndex = 0;
//       }
//     });
//   }

//   void _previousCategory() {
//     setState(() {
//       if (_currentCategoryIndex - 3 >= 0) {
//         _currentCategoryIndex -= 3;
//       } else {
//         _currentCategoryIndex = 0;
//       }
//     });
//   }

//   Future<void> _finishSelection() async {
//     List<Checking> checkingsToSend = [];

//     try {
//       for (var item in _selectedItems) {
//         if (item != null) {
//           final checking = Checking(
//             color: item['color'],
//             categoryId: item['category_id'],
//             inspectionId: item['inspection_id'],
//           );
//           print('Vérification : ${checking.toJson()}');
//           checkingsToSend.add(checking);
//         } else {
//           print('L\'élément est null : $item');
//         }
//       }

//       List<Map<String, dynamic>> jsonList =
//           checkingsToSend.map((checking) => checking.toJson()).toList();
//       print('Données à envoyer : $jsonList');
//       await _checkingRepository.createCheckingRepository(jsonList);

//       showDialog(
//         context: context,
//         builder: (context) {
//           return AlertDialog(
//             title: Text("Terminé"),
//             content: Text("Les informations ont été envoyées avec succès."),
//             actions: [
//               TextButton(
//                 onPressed: () {
//                   Navigator.of(context).pop();
//                 },
//                 child: Text("OK"),
//               ),
//             ],
//           );
//         },
//       );
//     } catch (e) {
//       print('Erreur lors de l\'envoi des informations : $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Vérification des Catégories'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: FutureBuilder<List<Category>>(
//           future: _categories,
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Center(child: CircularProgressIndicator());
//             } else if (snapshot.hasError) {
//               return Center(child: Text('Erreur: ${snapshot.error}'));
//             } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//               return Center(child: Text('Aucune catégorie trouvée.'));
//             }

//             final categories = snapshot.data!;
//             final List<Checking> currentCategories =
//                 _checkings.skip(_currentCategoryIndex).take(3).toList();

//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: currentCategories.length,
//                     itemBuilder: (context, index) {
//                       final checking = currentCategories[index];
//                       Category? category;
//                       if (checking.categoryId != null) {
//                         final categoryIndex = checking.categoryId! - 1;
//                         if (categoryIndex >= 0 &&
//                             categoryIndex < categories.length) {
//                           category = categories[categoryIndex];
//                         }
//                       }

//                       return Card(
//                         margin: EdgeInsets.symmetric(vertical: 8.0),
//                         child: Padding(
//                           padding: const EdgeInsets.all(16.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 '${category?.name ?? 'Inconnue'}',
//                                 style: TextStyle(fontSize: 15),
//                               ),
//                               ColorSelectionGrid(
//                                 colorOptions: Checking.colorOptions,
//                                 selectedColor: checking.color,
//                                 onColorSelected: (newColor) {
//                                   setState(() {
//                                     checking.color = newColor;

//                                     final inspectionId =
//                                         checking.inspectionId ?? 7;

//                                     final existingItemIndex =
//                                         _selectedItems.indexWhere((item) =>
//                                             item['category_id'] ==
//                                                 checking.categoryId &&
//                                             item['inspection_id'] ==
//                                                 inspectionId);

//                                     if (existingItemIndex >= 0) {
//                                       _selectedItems[existingItemIndex]
//                                           ['color'] = newColor;
//                                     } else {
//                                       _selectedItems.add({
//                                         'color': newColor,
//                                         'category_id': checking.categoryId,
//                                         'inspection_id': inspectionId,
//                                       });
//                                     }
//                                   });
//                                 },
//                               ),
//                               SizedBox(height: 8.0),
//                               MediaButtons(checking: checking, picker: _picker),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     ElevatedButton(
//                       onPressed: _previousCategory,
//                       child: Text('Précédent'),
//                     ),
//                     ElevatedButton(
//                       onPressed: () {
//                         if (_currentCategoryIndex + 3 >= _checkings.length) {
//                           _finishSelection();
//                         } else {
//                           _nextCategory();
//                         }
//                       },
//                       child: Text(
//                         _currentCategoryIndex + 3 >= _checkings.length
//                             ? 'Envoyer'
//                             : 'Suivant',
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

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

class CategoryCheckingScreen extends StatefulWidget {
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

  @override
  void initState() {
    super.initState();
    _requestPermissions();
    final categoryRepository = CategoryRepository();
    _categories = categoryRepository.fetchCategories();
    _checkingRepository = CheckingRepository(ApiCheckings());

    _categories.then((categories) {
      setState(() {
        _checkings = List.generate(categories.length, (index) {
          return Checking(categoryId: index + 1);
        });
      });
    });
  }

  Future<void> _requestPermissions() async {
    await [Permission.camera, Permission.storage].request();
  }

  void _nextCategory() {
    setState(() {
      if (_currentCategoryIndex + 3 < _checkings.length) {
        _currentCategoryIndex += 3;
      } else {
        _currentCategoryIndex = 0;
      }
    });
  }

  void _previousCategory() {
    setState(() {
      if (_currentCategoryIndex - 3 >= 0) {
        _currentCategoryIndex -= 3;
      } else {
        _currentCategoryIndex = 0;
      }
    });
  }

  Future<void> _finishSelection() async {
    List<Checking> checkingsToSend = [];

    try {
      for (var item in _selectedItems) {
        if (item != null) {
          final checking = Checking(
            color: item['color'],
            categoryId: item['category_id'],
            inspectionId: item['inspection_id'],
            mediaFiles:
                item['file'] != null ? List<File>.from(item['file']) : [],
          );
          checkingsToSend.add(checking);
        }
      }

      List<Map<String, dynamic>> jsonList =
          checkingsToSend.map((checking) => checking.toJson()).toList();
      await _checkingRepository.createCheckingRepository(jsonList);

      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Terminé"),
            content: Text("Les informations ont été envoyées avec succès."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    } catch (e) {
      print('Erreur lors de l\'envoi des informations : $e');
    }
  }

  void _addToSelectedItems(Checking checking) {
    final inspectionId = checking.inspectionId ?? 7;

    final existingItemIndex = _selectedItems.indexWhere((item) =>
        item['category_id'] == checking.categoryId &&
        item['inspection_id'] == inspectionId);

    if (existingItemIndex >= 0) {
      _selectedItems[existingItemIndex]['color'] = checking.color;
      _selectedItems[existingItemIndex]['file'] = checking.mediaFiles;
    } else {
      _selectedItems.add({
        'color': checking.color,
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
            final List<Checking> currentCategories =
                _checkings.skip(_currentCategoryIndex).take(3).toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: currentCategories.length,
                    itemBuilder: (context, index) {
                      final checking = currentCategories[index];
                      Category? category;
                      if (checking.categoryId != null) {
                        final categoryIndex = checking.categoryId! - 1;
                        if (categoryIndex >= 0 &&
                            categoryIndex < categories.length) {
                          category = categories[categoryIndex];
                        }
                      }

                      return Card(
                        margin: EdgeInsets.symmetric(vertical: 8.0),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${category?.name ?? 'Inconnue'}',
                                style: TextStyle(fontSize: 15),
                              ),
                              ColorSelectionGrid(
                                colorOptions: Checking.colorOptions,
                                selectedColor: checking.color,
                                onColorSelected: (newColor) {
                                  setState(() {
                                    checking.color = newColor;
                                    _addToSelectedItems(checking);
                                  });
                                },
                              ),
                              SizedBox(height: 8.0),
                              MediaButtons(checking: checking, picker: _picker),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: _previousCategory,
                      child: Text('Précédent'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (_currentCategoryIndex + 3 >= _checkings.length) {
                          _finishSelection();
                        } else {
                          _nextCategory();
                        }
                      },
                      child: Text(
                        _currentCategoryIndex + 3 >= _checkings.length
                            ? 'Envoyer'
                            : 'Suivant',
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
