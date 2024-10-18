// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import '../../models/checking/checking.dart';
// import '../../repositories/category_repository.dart';
// import '../../models/category/category.dart';
// import '../../widgets/checking/add/checkbox.dart';

// class CategoryCheckingScreen extends StatefulWidget {
//   @override
//   _CategoryCheckingScreenState createState() => _CategoryCheckingScreenState();
// }

// class _CategoryCheckingScreenState extends State<CategoryCheckingScreen> {
//   final List<Checking> _checkings = List.generate(58, (index) {
//     return Checking(categoryId: index + 1);
//   });

//   late Future<List<Category>> _categories;

//   @override
//   void initState() {
//     super.initState();
//     final categoryRepository = CategoryRepository();
//     _categories = categoryRepository.fetchCategories();
//   }

//   final ImagePicker _picker = ImagePicker();
//   int _currentCategoryIndex = 0;

//   Future<void> _addMediaFile(Checking checking) async {
//     final pickedFiles = await _picker.pickMultiImage();
//     if (pickedFiles != null) {
//       for (var file in pickedFiles) {
//         checking.addMediaFile(File(file.path));
//       }
//       setState(() {});
//     }
//   }

//   void _updateColor(Checking checking, String color) {
//     checking.color = color;
//     setState(() {});
//   }

//   void _nextCategory() {
//     setState(() {
//       // Passer à la catégorie suivante en affichant 3 catégories à la fois
//       if (_currentCategoryIndex + 3 < _checkings.length) {
//         _currentCategoryIndex += 3;
//       } else {
//         _currentCategoryIndex = 0; // Réinitialiser si à la fin
//       }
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

//             // Limiter les catégories à afficher
//             final List<Checking> currentCategories = _checkings
//                 .skip(_currentCategoryIndex)
//                 .take(3)
//                 .toList(); // Affiche 3 catégories à la fois

//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: currentCategories.length,
//                     itemBuilder: (context, index) {
//                       final checking = currentCategories[index];

//                       // Vérifiez si categoryId est null avant d'accéder à categories
//                       Category? category;
//                       if (checking.categoryId != null) {
//                         final categoryIndex = checking.categoryId! -
//                             1; // Utiliser l'opérateur '!' pour indiquer que ce n'est pas null
//                         if (categoryIndex >= 0 &&
//                             categoryIndex < categories.length) {
//                           category = categories[
//                               categoryIndex]; // Assurez-vous que l'index est valide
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
//                               DropdownButton<String>(
//                                 value: checking.color,
//                                 hint: Text('Sélectionnez la couleur'),
//                                 onChanged: (String? newValue) {
//                                   if (newValue != null) {
//                                     _updateColor(checking, newValue);
//                                   }
//                                 },
//                                 items:
//                                     Checking.colorOptions.map((String color) {
//                                   return DropdownMenuItem<String>(
//                                     value: color,
//                                     child: Text(color),
//                                   );
//                                 }).toList(),
//                               ),
//                               SizedBox(height: 8.0),
//                               Text('Médias :',
//                                   style:
//                                       TextStyle(fontWeight: FontWeight.bold)),
//                               SizedBox(height: 4.0),
//                               if (checking.mediaFiles != null &&
//                                   checking.mediaFiles!.isNotEmpty)
//                                 Wrap(
//                                   spacing: 8.0,
//                                   children: checking.mediaFiles!.map((file) {
//                                     return Container(
//                                       width: 100,
//                                       height: 100,
//                                       decoration: BoxDecoration(
//                                         image: DecorationImage(
//                                           image: FileImage(file),
//                                           fit: BoxFit.cover,
//                                         ),
//                                         border: Border.all(color: Colors.grey),
//                                       ),
//                                     );
//                                   }).toList(),
//                                 ),
//                               SizedBox(height: 8.0),
//                               ElevatedButton(
//                                 onPressed: () => _addMediaFile(checking),
//                                 child: Text('Ajouter Média'),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 ElevatedButton(
//                   onPressed: _nextCategory,
//                   child: Text('Suivant'), // Passer à la prochaine catégorie
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart'; // N'oubliez pas d'importer ce package
// import '../../models/checking/checking.dart';
// import '../../repositories/category_repository.dart';
// import '../../models/category/category.dart';

// class CategoryCheckingScreen extends StatefulWidget {
//   @override
//   _CategoryCheckingScreenState createState() => _CategoryCheckingScreenState();
// }

// class _CategoryCheckingScreenState extends State<CategoryCheckingScreen> {
//   final List<Checking> _checkings = List.generate(58, (index) {
//     return Checking(categoryId: index + 1);
//   });

//   late Future<List<Category>> _categories;
//   final ImagePicker _picker = ImagePicker();
//   int _currentCategoryIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//     final categoryRepository = CategoryRepository();
//     _categories = categoryRepository.fetchCategories();
//   }

//   Future<void> _requestPermissions() async {
//     await [Permission.camera, Permission.storage].request();
//   }

//   Future<void> _addMediaFile(Checking checking) async {
//     // Permet de choisir plusieurs images
//     final pickedFiles = await _picker.pickMultiImage();
//     if (pickedFiles != null) {
//       for (var file in pickedFiles) {
//         checking.addMediaFile(File(file.path));
//       }
//       setState(() {});
//     }
//   }

//   Future<void> _captureImage(Checking checking) async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       checking.addMediaFile(File(pickedFile.path));
//       setState(() {});
//     }
//   }

//   Future<void> _captureVideo(Checking checking) async {
//     final pickedFile = await _picker.pickVideo(source: ImageSource.camera);
//     if (pickedFile != null) {
//       checking.addMediaFile(File(pickedFile
//           .path)); // Vous pouvez gérer les vidéos de manière similaire aux images
//       setState(() {});
//     }
//   }

//   void _nextCategory() {
//     setState(() {
//       if (_currentCategoryIndex + 3 < _checkings.length) {
//         _currentCategoryIndex += 3;
//       } else {
//         _currentCategoryIndex = 0; // Réinitialiser si à la fin
//       }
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
//             final List<Checking> currentCategories = _checkings
//                 .skip(_currentCategoryIndex)
//                 .take(3)
//                 .toList(); // Affiche 3 catégories à la fois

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
//                               DropdownButton<String>(
//                                 value: checking.color,
//                                 hint: Text('Sélectionnez la couleur'),
//                                 onChanged: (String? newValue) {
//                                   if (newValue != null) {
//                                     checking.color = newValue;
//                                     setState(() {});
//                                   }
//                                 },
//                                 items:
//                                     Checking.colorOptions.map((String color) {
//                                   return DropdownMenuItem<String>(
//                                     value: color,
//                                     child: Text(color),
//                                   );
//                                 }).toList(),
//                               ),
//                               SizedBox(height: 8.0),
//                               Text('Médias :',
//                                   style:
//                                       TextStyle(fontWeight: FontWeight.bold)),
//                               SizedBox(height: 4.0),
//                               if (checking.mediaFiles != null &&
//                                   checking.mediaFiles!.isNotEmpty)
//                                 Wrap(
//                                   spacing: 8.0,
//                                   children: checking.mediaFiles!.map((file) {
//                                     return Container(
//                                       width: 100,
//                                       height: 100,
//                                       decoration: BoxDecoration(
//                                         image: DecorationImage(
//                                           image: FileImage(file),
//                                           fit: BoxFit.cover,
//                                         ),
//                                         border: Border.all(color: Colors.grey),
//                                       ),
//                                     );
//                                   }).toList(),
//                                 ),
//                               SizedBox(height: 8.0),
//                               Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceEvenly,
//                                 children: [
//                                   ElevatedButton.icon(
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.blueAccent,
//                                       shape: RoundedRectangleBorder(
//                                           borderRadius:
//                                               BorderRadius.circular(8)),
//                                     ),
//                                     icon: Icon(Icons.photo_library,
//                                         color: Colors.white),
//                                     label: Text('',
//                                         style: TextStyle(color: Colors.white)),
//                                     onPressed: () => _addMediaFile(checking),
//                                   ),
//                                   ElevatedButton.icon(
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.blueAccent,
//                                       shape: RoundedRectangleBorder(
//                                           borderRadius:
//                                               BorderRadius.circular(8)),
//                                     ),
//                                     icon: Icon(Icons.camera_alt,
//                                         color: Colors.white),
//                                     label: Text('',
//                                         style: TextStyle(color: Colors.white)),
//                                     onPressed: () => _captureImage(checking),
//                                   ),
//                                   ElevatedButton.icon(
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.blueAccent,
//                                       shape: RoundedRectangleBorder(
//                                           borderRadius:
//                                               BorderRadius.circular(8)),
//                                     ),
//                                     icon: Icon(Icons.videocam,
//                                         color: Colors.white),
//                                     label: Text('',
//                                         style: TextStyle(color: Colors.white)),
//                                     onPressed: () => _captureVideo(checking),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//                 ElevatedButton(
//                   onPressed: _nextCategory,
//                   child: Text('Suivant'), // Passer à la prochaine catégorie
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

class CategoryCheckingScreen extends StatefulWidget {
  @override
  _CategoryCheckingScreenState createState() => _CategoryCheckingScreenState();
}

class _CategoryCheckingScreenState extends State<CategoryCheckingScreen> {
  final List<Checking> _checkings = List.generate(58, (index) {
    return Checking(categoryId: index + 1);
  });

  late Future<List<Category>> _categories;
  final ImagePicker _picker = ImagePicker();
  int _currentCategoryIndex = 0;

  @override
  void initState() {
    super.initState();
    _requestPermissions();
    final categoryRepository = CategoryRepository();
    _categories = categoryRepository.fetchCategories();
  }

  Future<void> _requestPermissions() async {
    await [Permission.camera, Permission.storage].request();
  }

  void _nextCategory() {
    setState(() {
      if (_currentCategoryIndex + 3 < _checkings.length) {
        _currentCategoryIndex += 3;
      } else {
        _currentCategoryIndex = 0; // Réinitialiser si à la fin
      }
    });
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
                              DropdownButton<String>(
                                value: checking.color,
                                hint: Text('Sélectionnez la couleur'),
                                onChanged: (String? newValue) {
                                  if (newValue != null) {
                                    checking.color = newValue;
                                    setState(() {});
                                  }
                                },
                                items:
                                    Checking.colorOptions.map((String color) {
                                  return DropdownMenuItem<String>(
                                    value: color,
                                    child: Text(color),
                                  );
                                }).toList(),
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
                ElevatedButton(
                  onPressed: _nextCategory,
                  child: Text('Suivant'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
