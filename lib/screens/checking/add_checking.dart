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
// import '../../widgets/checking/add/Observation.dart';
// import '../../../repositories/observation_repository.dart';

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
//   bool _isLoading = false; // Nouvel état de chargement
//   bool _isCheckboxChecked = false;

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//     final categoryRepository = CategoryRepository();
//     _categories = categoryRepository.fetchCategories();
//     _checkingRepository = CheckingRepository(ApiCheckings());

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
//     // Vérifier que toutes les catégories visibles ont une couleur sélectionnée
//     bool allCategoriesChecked = true;

//     final currentCategories =
//         _checkings.skip(_currentCategoryIndex).take(2).toList();
//     for (var checking in currentCategories) {
//       if (checking.color == null) {
//         allCategoriesChecked = false;
//         break;
//       }
//     }

//     if (allCategoriesChecked) {
//       setState(() {
//         if (_currentCategoryIndex + 2 < _checkings.length) {
//           _currentCategoryIndex += 2;
//         } else {
//           _currentCategoryIndex = 0;
//         }
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content:
//               Text('Veuillez sélectionner une couleur pour chaque catégorie.'),
//         ),
//       );
//     }
//   }

//   void _previousCategory() {
//     setState(() {
//       if (_currentCategoryIndex - 2 >= 0) {
//         _currentCategoryIndex -= 2;
//       } else {
//         _currentCategoryIndex = 0;
//       }
//     });
//   }

//   Future<void> _finishSelection() async {
//     // Vérifiez que chaque catégorie visible a une couleur sélectionnée
//     bool allColorsSelected = true;

//     final currentCategories =
//         _checkings.skip(_currentCategoryIndex).take(2).toList();
//     for (var checking in currentCategories) {
//       if (checking.color == null) {
//         allColorsSelected = false;
//         break;
//       }
//     }

//     // Si toutes les couleurs sont sélectionnées, continuez avec l'envoi
//     if (!allColorsSelected) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//               'Veuillez sélectionner une couleur pour chaque catégorie visible.'),
//         ),
//       );
//       return; // Sortir de la méthode si une couleur est manquante
//     }

//     if (_selectedItems.isEmpty) {
//       // Avertissement si aucune catégorie n'est sélectionnée
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Veuillez sélectionner au moins une catégorie.'),
//         ),
//       );
//       return;
//     }

//     setState(() {
//       _isLoading = true; // Démarre l'animation de chargement
//     });

//     List<Checking> checkingsToSend = [];

//     try {
//       for (var item in _selectedItems) {
//         if (item != null) {
//           final checking = Checking(
//             color: item['color'],
//             categoryId: item['category_id'],
//             inspectionId: item['inspection_id'],
//             mediaFiles:
//                 item['file'] != null ? List<File>.from(item['file']) : [],
//           );
//           checkingsToSend.add(checking);
//         }
//       }

//       List<Map<String, dynamic>> jsonList =
//           checkingsToSend.map((checking) => checking.toJson()).toList();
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
//     } finally {
//       setState(() {
//         _isLoading = false; // Arrête l'animation de chargement
//       });
//     }
//   }

//   void _addToSelectedItems(Checking checking) {
//     final inspectionId = checking.inspectionId ?? 7;

//     final existingItemIndex = _selectedItems.indexWhere((item) =>
//         item['category_id'] == checking.categoryId &&
//         item['inspection_id'] == inspectionId);

//     if (existingItemIndex >= 0) {
//       _selectedItems[existingItemIndex]['color'] = checking.color;
//       _selectedItems[existingItemIndex]['file'] = checking.mediaFiles;
//     } else {
//       _selectedItems.add({
//         'color': checking.color,
//         'category_id': checking.categoryId,
//         'inspection_id': inspectionId,
//         'file': checking.mediaFiles,
//       });
//     }

//     // Vérification si des items sont sélectionnés
//     setState(() {
//       _isCheckboxChecked = _selectedItems.isNotEmpty;
//     });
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
//                 _checkings.skip(_currentCategoryIndex).take(2).toList();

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
//                               Text(
//                                 '${checking?.categoryId ?? 'Inconnue'}',
//                                 style: TextStyle(fontSize: 15),
//                               ),
//                               SizedBox(height: 8.0),
//                               ColorSelectionGrid(
//                                 colorOptions: Checking.colorOptions,
//                                 selectedColor: checking.color,
//                                 onColorSelected: (newColor) {
//                                   setState(() {
//                                     checking.color = newColor;
//                                     _addToSelectedItems(checking);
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
//                     if (_currentCategoryIndex > 0)
//                       ElevatedButton(
//                         onPressed: _previousCategory,
//                         child: Text('Précédent'),
//                       ),
//                     ElevatedButton(
//                       onPressed: _isLoading
//                           ? null
//                           : () {
//                               // Vérifie si une catégorie a été cochée avant de continuer
//                               if (_currentCategoryIndex + 2 >=
//                                   _checkings.length) {
//                                 _finishSelection();
//                               } else {
//                                 _nextCategory();
//                               }
//                             },
//                       child: _isLoading
//                           ? CircularProgressIndicator(
//                               valueColor:
//                                   AlwaysStoppedAnimation<Color>(Colors.white),
//                             )
//                           : Text(
//                               _currentCategoryIndex + 2 >= _checkings.length
//                                   ? 'Envoyer'
//                                   : 'Suivant',
//                             ),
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
// import '../../../widgets/checking/add/Observation.dart';
// import '../../../repositories/observation_repository.dart';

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
//   bool _isLoading = false; // Nouvel état de chargement
//   bool _isCheckboxChecked = false;

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//     final categoryRepository = CategoryRepository();
//     _categories = categoryRepository.fetchCategories();
//     _checkingRepository = CheckingRepository(ApiCheckings());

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
//     // Vérifier que toutes les catégories visibles ont une couleur sélectionnée
//     bool allCategoriesChecked = true;
//     final currentCategories =
//         _checkings.skip(_currentCategoryIndex).take(2).toList();

//     for (var checking in currentCategories) {
//       if (checking.color == null) {
//         allCategoriesChecked = false;
//         break;
//       }
//     }

//     if (allCategoriesChecked) {
//       setState(() {
//         if (_currentCategoryIndex + 2 < _checkings.length) {
//           _currentCategoryIndex += 2;
//         } else {
//           _currentCategoryIndex = 0;
//         }
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content:
//               Text('Veuillez sélectionner une couleur pour chaque catégorie.'),
//         ),
//       );
//     }
//   }

//   void _previousCategory() {
//     setState(() {
//       if (_currentCategoryIndex - 2 >= 0) {
//         _currentCategoryIndex -= 2;
//       } else {
//         _currentCategoryIndex = 0;
//       }
//     });
//   }

//   Future<void> _finishSelection() async {
//     // Vérifiez que chaque catégorie visible a une couleur sélectionnée
//     bool allColorsSelected = true;
//     final currentCategories =
//         _checkings.skip(_currentCategoryIndex).take(2).toList();

//     for (var checking in currentCategories) {
//       if (checking.color == null) {
//         allColorsSelected = false;
//         break;
//       }
//     }

//     if (!allColorsSelected) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//               'Veuillez sélectionner une couleur pour chaque catégorie visible.'),
//         ),
//       );
//       return; // Sortir de la méthode si une couleur est manquante
//     }

//     if (_selectedItems.isEmpty) {
//       // Avertissement si aucune catégorie n'est sélectionnée
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Veuillez sélectionner au moins une catégorie.'),
//         ),
//       );
//       return;
//     }

//     setState(() {
//       _isLoading = true; // Démarre l'animation de chargement
//     });

//     List<Checking> checkingsToSend = [];

//     try {
//       for (var item in _selectedItems) {
//         if (item != null) {
//           final checking = Checking(
//             color: item['color'],
//             categoryId: item['category_id'],
//             inspectionId: item['inspection_id'],
//             mediaFiles:
//                 item['file'] != null ? List<File>.from(item['file']) : [],
//           );
//           checkingsToSend.add(checking);
//         }
//       }

//       List<Map<String, dynamic>> jsonList =
//           checkingsToSend.map((checking) => checking.toJson()).toList();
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
//     } finally {
//       setState(() {
//         _isLoading = false; // Arrête l'animation de chargement
//       });
//     }
//   }

//   void _addToSelectedItems(Checking checking) {
//     final inspectionId = checking.inspectionId ?? 7;

//     final existingItemIndex = _selectedItems.indexWhere((item) =>
//         item['category_id'] == checking.categoryId &&
//         item['inspection_id'] == inspectionId);

//     if (existingItemIndex >= 0) {
//       _selectedItems[existingItemIndex]['color'] = checking.color;
//       _selectedItems[existingItemIndex]['file'] = checking.mediaFiles;
//     } else {
//       _selectedItems.add({
//         'color': checking.color,
//         'category_id': checking.categoryId,
//         'inspection_id': inspectionId,
//         'file': checking.mediaFiles,
//       });
//     }

//     // Vérification si des items sont sélectionnés
//     setState(() {
//       _isCheckboxChecked = _selectedItems.isNotEmpty;
//     });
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
//                 _checkings.skip(_currentCategoryIndex).take(2).toList();
//             // final subCategories = categories
//             //     .where(
//             //       (cat) => cat.parentId != null,
//             //     )
//             //     .toList();

//             // // Récupérer les sous-catégories
//             final subCategories =
//                 categories.where((cat) => cat.parentId != null).toList();

//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _buildParentCategory(currentCategories, categories),
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: currentCategories.length,
//                     itemBuilder: (context, index) {
//                       return _buildCheckingCard(
//                           currentCategories[index], subCategories);
//                     },
//                   ),
//                 ),
//                 _buildNavigationButtons(),
//                 if (_isLoading) CircularProgressIndicator(),
//                 ElevatedButton(
//                   onPressed: _finishSelection,
//                   child: Text('Terminer la Sélection'),
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildParentCategory(
//       List<Checking> currentCategories, List<Category> categories) {
//     if (currentCategories.isEmpty) return SizedBox.shrink();

//     // Récupérer l'ID de la catégorie du premier élément de currentCategories
//     // Ajouter 1 pour obtenir l'ID de la sous-catégorie
//     final checking = currentCategories[0];
//     final categoryId = (checking.categoryId ?? 0);
//     print(checking.categoryId);
//     print(categoryId);

//     // Récupérer la catégorie enfant en fonction de l'ID
//     final childCategory = categories.firstWhere(
//       (cat) => cat.parentId == categoryId,
//       orElse: () => Category(id: -1, name: 'Catégorie Enfant Inconnue'),
//     );
//     print('$childCategory');

//     // Récupérer la catégorie parent en fonction de l'ID de la catégorie enfant
//     final parentCategory = categories.firstWhere(
//       (cat) => cat.id == childCategory.parentId,
//       orElse: () => Category(id: -1, name: 'Catégorie Parent Inconnue'),
//     );
//     print('$parentCategory');

//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Text(
//         '${parentCategory.name}',
//         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//       ),
//     );
//   }

//   Widget _buildCheckingCard(Checking checking, List<Category> categories) {
//     Category? category;

//     if (checking.categoryId != null) {
//       final categoryIndex = checking.categoryId! - 1;
//       if (categoryIndex >= 0 && categoryIndex < categories.length) {
//         category = categories[categoryIndex];
//       }
//     }

//     return Card(
//       margin: EdgeInsets.symmetric(vertical: 8.0),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('${category?.name ?? 'Inconnue'}',
//                 style: TextStyle(fontSize: 15)),
//             Text('${category?.id ?? 'Inconnue'}',
//                 style: TextStyle(fontSize: 15)),
//             SizedBox(height: 8.0),
//             ColorSelectionGrid(
//               colorOptions: Checking.colorOptions,
//               selectedColor: checking.color,
//               onColorSelected: (newColor) {
//                 setState(() {
//                   checking.color = newColor;
//                   _addToSelectedItems(checking);
//                 });
//               },
//             ),
//             SizedBox(height: 8.0),
//             MediaButtons(checking: checking, picker: _picker),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNavigationButtons() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         if (_currentCategoryIndex > 0)
//           ElevatedButton(
//             onPressed: _previousCategory,
//             child: Text('Précédent'),
//           ),
//         ElevatedButton(
//           onPressed: _nextCategory,
//           child: Text('Suivant'),
//         ),
//       ],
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
// import '../../../widgets/checking/add/Observation.dart';
// import 'dart:convert'; // Importer le package pour la conversion JSON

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
//   bool _isLoading = false;
//   List<Category> parentCategories = [];
//   final _catParentRepository = CategoryRepository();

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//     final categoryRepository = CategoryRepository();
//     _categories = categoryRepository.fetchCategories();
//     _checkingRepository = CheckingRepository(ApiCheckings());
//     _fetchParentCategories();
//     // _categories.then((categories) {
//     //   setState(() {
//     //     _checkings = List.generate(categories.length, (index) {
//     //       return Checking(categoryId: index + 1);
//     //     });
//     //   });
//     // });

//     _categories.then((categories) {
//       setState(() {
//         _checkings = List.generate(categories.length, (index) {
//           // Récupérer l'id, le parent_id et d'autres propriétés si nécessaire
//           final category = categories[index];
//           return Checking(
//               categoryId: index + 1, // Id de la catégorie
//               parentId: categories[index].parentId);
//         });
//       });
//     });
//   }

//   Future<void> _requestPermissions() async {
//     await [Permission.camera, Permission.storage].request();
//   }

//   Future<void> _fetchParentCategories() async {
//     try {
//       List<Category> fetchedParentCategories =
//           await _catParentRepository.fetchParentCategories();
//       setState(() {
//         parentCategories = fetchedParentCategories;
//       });
//     } catch (e) {
//       print('Erreur lors de la récupération des catégories parentes: $e');
//     }
//   }

//   void _nextCategory() {
//     bool allCategoriesChecked = _checkings
//         .skip(_currentCategoryIndex)
//         .take(1)
//         .every((checking) => checking.color != null);

//     if (allCategoriesChecked) {
//       setState(() {
//         _currentCategoryIndex = (_currentCategoryIndex + 1) % _checkings.length;
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text(
//                 'Veuillez sélectionner une couleur pour chaque catégorie.')),
//       );
//     }
//   }

//   void _previousCategory() {
//     setState(() {
//       _currentCategoryIndex =
//           (_currentCategoryIndex - 1).clamp(0, _checkings.length - 1);
//     });
//   }

//   Future<void> _finishSelection() async {
//     bool allColorsSelected = _checkings
//         .skip(_currentCategoryIndex)
//         .take(1)
//         .every((checking) => checking.color != null);

//     if (!allColorsSelected) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text(
//                 'Veuillez sélectionner une couleur pour chaque catégorie visible.')),
//       );
//       return;
//     }

//     if (_selectedItems.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text('Veuillez sélectionner au moins une catégorie.')),
//       );
//       return;
//     }

//     setState(() {
//       _isLoading = true;
//     });

//     List<Checking> checkingsToSend = [];

//     try {
//       for (var item in _selectedItems) {
//         final checking = Checking(
//           color: item['color'],
//           observation: item['observation'],
//           categoryId: item['category_id'],
//           inspectionId: item['inspection_id'],
//           mediaFiles: item['file'] != null ? List<File>.from(item['file']) : [],
//         );
//         checkingsToSend.add(checking);
//       }

//       List<Map<String, dynamic>> jsonList =
//           checkingsToSend.map((checking) => checking.toJson()).toList();
//       await _checkingRepository.createCheckingRepository(jsonList);

//       _showCompletionDialog();
//     } catch (e) {
//       print('Erreur lors de l\'envoi des informations : $e');
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }

//   void _showCompletionDialog() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Terminé"),
//           content: Text("Les informations ont été envoyées avec succès."),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: Text("OK"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _addToSelectedItems(Checking checking) {
//     final inspectionId = checking.inspectionId ?? 1;

//     final existingItemIndex = _selectedItems.indexWhere((item) =>
//         item['category_id'] == checking.categoryId &&
//         item['inspection_id'] == inspectionId);

//     if (existingItemIndex >= 0) {
//       _selectedItems[existingItemIndex]['color'] = checking.color;
//       _selectedItems[existingItemIndex]['observation'] = checking.observation;
//       _selectedItems[existingItemIndex]['file'] = checking.mediaFiles;
//     } else {
//       _selectedItems.add({
//         'color': checking.color,
//         'observation': checking.observation, // Ajoutez cette ligne
//         'category_id': checking.categoryId,
//         'inspection_id': inspectionId,
//         'file': checking.mediaFiles,
//       });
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
//             final currentCategories =
//                 _checkings.skip(_currentCategoryIndex).take(1).toList();

//             final subCategories =
//                 categories.where((cat) => cat.parentId != null).toList();

//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _buildParentCategory(currentCategories),
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: currentCategories.length,
//                     itemBuilder: (context, index) {
//                       return _buildCheckingCard(
//                           currentCategories[index], subCategories);
//                     },
//                   ),
//                 ),
//                 _buildNavigationButtons(),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildParentCategory(List<Checking> currentCategories) {
//     if (currentCategories.isEmpty) return SizedBox.shrink();

//     if (currentCategories.isEmpty) return SizedBox.shrink();

//     final checking = currentCategories[0];
//     final categoryId = checking.categoryId ?? 0;
//     final parentId = checking.parentId ?? 0; // Récupération du parentId ici

//     // print('Category ID: $categoryId');
//     // print('Parent ID: $parentId'); // Affichage du parentId

//     List<Map<String, dynamic>> jsonList =
//         parentCategories.map((category) => category.toJson()).toList();

//     // Convertit la liste de maps en JSON
//     String jsonString = jsonEncode(jsonList);

//     // Affiche le JSON dans la console
//     // print('Catégories parentes en JSON : $jsonString');

//     final parentCategory = parentCategories.firstWhere(
//       (category) => category.id == parentId,
//       orElse: () => Category(
//           id: 0,
//           name: 'Inconnu',
//           parentId: null), // Valeur par défaut si non trouvé
//     );

//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Text(
//         '${parentCategory.name}', // Affiche le nom de la catégorie parent
//         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//       ),
//     );
//   }

//   Widget _buildCheckingCard(Checking checking, List<Category> categories) {
//     Category? category;

//     if (checking.categoryId != null) {
//       final categoryIndex = checking.categoryId! - 1;

//       // Vérifier si categoryIndex est valide
//       if (categoryIndex >= 0 && categoryIndex < categories.length) {
//         category = categories[categoryIndex];
//       } else {
//         category = Category(id: -1, name: 'Catégorie Inconnue');
//       }
//     }

//     return Card(
//       margin: EdgeInsets.symmetric(vertical: 8.0),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('${category?.name ?? 'unconnu'}',
//                 style: TextStyle(fontSize: 15)),
//             Text('${category?.id ?? 'unconnu'}',
//                 style: TextStyle(fontSize: 15)),
//             SizedBox(height: 20),
//             ColorSelectionGrid(
//               colorOptions: Checking.colorOptions,
//               selectedColor: checking.color,
//               onColorSelected: (newColor) {
//                 setState(() {
//                   checking.color = newColor;
//                   _addToSelectedItems(checking);
//                 });
//               },
//             ),
//             SizedBox(height: 20),
//             ObservationList(
//               categoryId: category?.id ?? 0,
//               onObservationSelected: (observation) {
//                 setState(() {
//                   checking.observation = observation.description;
//                   _addToSelectedItems(checking);
//                 });
//               },
//             ),
//             SizedBox(height: 20),
//             MediaButtons(checking: checking, picker: _picker),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNavigationButtons() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         // Bouton précédent uniquement si l'index n'est pas 0
//         if (_currentCategoryIndex > 0)
//           ElevatedButton(
//             onPressed: _previousCategory,
//             child: Text('Précédent'),
//           ),

//         // Si la catégorie actuelle est la dernière, afficher le bouton "Envoyer"
//         if (_currentCategoryIndex >= _checkings.length - 1)
//           ElevatedButton(
//             onPressed: _isLoading
//                 ? null
//                 : _finishSelection, // Désactiver si en chargement
//             child: _isLoading
//                 ? Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       SizedBox(
//                         width: 20,
//                         height: 20,
//                         child: CircularProgressIndicator(strokeWidth: 2),
//                       ),
//                       SizedBox(width: 10),
//                       Text('Envoi en cours...'),
//                     ],
//                   )
//                 : Text('Envoyer'),
//           )
//         else
//           // Si ce n'est pas la dernière catégorie, afficher le bouton "Suivant"
//           ElevatedButton(
//             onPressed: _nextCategory,
//             child: Text('Suivant'),
//           ),
//       ],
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
import '../../../widgets/checking/add/Observation.dart';
import 'dart:convert'; // Importer le package pour la conversion JSON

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
    // _categories.then((categories) {
    //   setState(() {
    //     _checkings = List.generate(categories.length, (index) {
    //       return Checking(categoryId: index + 1);
    //     });
    //   });
    // });

    _categories.then((categories) {
      setState(() {
        _checkings = List.generate(categories.length, (index) {
          // Récupérer l'id, le parent_id et d'autres propriétés si nécessaire
          final category = categories[index];
          return Checking(
              categoryId: index + 1, // Id de la catégorie
              parentId: categories[index].parentId);
        });
      });
    });
  }

  Future<void> _requestPermissions() async {
    await [Permission.camera, Permission.storage].request();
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

  // void _nextCategory() {
  //   bool allCategoriesChecked = _checkings
  //       .skip(_currentCategoryIndex)
  //       .take(1)
  //       .every((checking) => checking.color != null);

  //   if (allCategoriesChecked) {
  //     setState(() {
  //       _currentCategoryIndex = (_currentCategoryIndex + 1) % _checkings.length;
  //     });
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //           content: Text(
  //               'Veuillez sélectionner une couleur pour chaque catégorie.')),
  //     );
  //   }
  // }

  // void _previousCategory() {
  //   setState(() {
  //     _currentCategoryIndex =
  //         (_currentCategoryIndex - 1).clamp(0, _checkings.length - 1);
  //   });
  // }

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
  }

  void _addToSelectedItems(Checking checking) {
    final inspectionId = checking.inspectionId ?? 1;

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
        'observation': checking.observation, // Ajoutez cette ligne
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

    if (currentCategories.isEmpty) return SizedBox.shrink();

    final checking = currentCategories[0];
    final categoryId = checking.categoryId ?? 0;
    final parentId = checking.parentId ?? 0; // Récupération du parentId ici

    List<Map<String, dynamic>> jsonList =
        parentCategories.map((category) => category.toJson()).toList();
    // Convertit la liste de maps en JSON
    String jsonString = jsonEncode(jsonList);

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

  // Widget _buildCheckingCard(Checking checking, List<Category> categories) {
  //   Category? category;

  //   if (checking.categoryId != null) {
  //     final categoryIndex = checking.categoryId! - 1;

  //     // Vérifier si categoryIndex est valide
  //     if (categoryIndex >= 0 && categoryIndex < categories.length) {
  //       category = categories[categoryIndex];
  //     } else {
  //       category = Category(id: -1, name: 'Catégorie Inconnue');
  //     }
  //   }

  //   return Card(
  //     margin: EdgeInsets.symmetric(vertical: 8.0),
  //     child: Padding(
  //       padding: const EdgeInsets.all(16.0),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Text('${category?.name ?? 'unconnu'}',
  //               style: TextStyle(fontSize: 15)),
  //           Text('${category?.id ?? 'unconnu'}',
  //               style: TextStyle(fontSize: 15)),
  //           SizedBox(height: 20),
  //           ColorSelectionGrid(
  //             colorOptions: Checking.colorOptions,
  //             selectedColor: checking.color,
  //             onColorSelected: (newColor) {
  //               setState(() {
  //                 checking.color = newColor;
  //                 _addToSelectedItems(checking);
  //               });
  //             },
  //           ),
  //           SizedBox(height: 20),
  //           ObservationList(
  //             categoryId: category?.id ?? 0,
  //             onObservationSelected: (observation) {
  //               setState(() {
  //                 checking.observation = observation.description;
  //                 _addToSelectedItems(checking);
  //               });
  //             },
  //           ),
  //           Text('${category?.id ?? 'unconnu'}',
  //               style: TextStyle(fontSize: 15)),
  //           SizedBox(height: 20),
  //           MediaButtons(checking: checking, picker: _picker),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildCheckingCard(Checking checking, List<Category> categories) {
    Category? category;

    if (checking.categoryId != null) {
      final categoryIndex = checking.categoryId! - 1;

      // Vérifier si categoryIndex est valide
      if (categoryIndex >= 0 && categoryIndex < categories.length) {
        category = categories[categoryIndex];
      } else {
        category = Category(id: -1, name: 'Catégorie Inconnue');
      }
    }

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${category?.name ?? 'unconnu'}',
                style: TextStyle(fontSize: 15)),
            SizedBox(height: 20),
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
            SizedBox(height: 20),
            ObservationList(
              // categoryId: checking.categoryId ?? 0, // Updated here
              categoryId: category?.id ?? 0, // Updated here
              onObservationSelected: (observation) {
                setState(() {
                  checking.observation = observation.description;
                  _addToSelectedItems(checking);
                });
              },
            ),
            MediaButtons(checking: checking, picker: _picker),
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
            child: Text('Précédent'),
          ),

        // Si la catégorie actuelle est la dernière, afficher le bouton "Envoyer"
        if (_currentCategoryIndex >= _checkings.length - 1)
          ElevatedButton(
            onPressed: _isLoading
                ? null
                : _finishSelection, // Désactiver si en chargement
            child: _isLoading
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      SizedBox(width: 10),
                      Text('Envoi en cours...'),
                    ],
                  )
                : Text('Envoyer'),
          )
        else
          // Si ce n'est pas la dernière catégorie, afficher le bouton "Suivant"
          ElevatedButton(
            onPressed: _nextCategory,
            child: Text('Suivant'),
          ),
      ],
    );
  }
}
