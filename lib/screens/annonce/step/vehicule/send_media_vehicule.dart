// import 'dart:io';
// import 'package:automoto/services/image_service.dart';
// import 'package:automoto/widgets/vehucle/add/image_buttons.dart';
// import 'package:automoto/widgets/vehucle/add/image_grid.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';

// String? selectedConsommation;

// class SendMediaVehicule extends StatefulWidget {
//   final ValueNotifier<List<File>>
//       imagesController; // Utilisez un ValueNotifier pour stocker une liste de fichiers
//   final GlobalKey<FormState> formKey;

//   const SendMediaVehicule({
//     required this.imagesController,
//     required this.formKey,
//     Key? key,
//   }) : super(key: key);

//   @override
//   _SendMediaVehiculeState createState() => _SendMediaVehiculeState();
// }

// class _SendMediaVehiculeState extends State<SendMediaVehicule> {
//   final ImageService _imageService = ImageService();
//   final ImagePicker _picker = ImagePicker();

//   @override
//   void initState() {
//     super.initState();
//     _imageService.requestPermissions();
//   }

//   // Fonction pour ajouter une image à la liste
//   void _addImage(File file) {
//     widget.imagesController.value.add(file);
//     widget.imagesController
//         .notifyListeners(); // Notifier le changement de valeur
//   }

//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       final file = File(pickedFile.path);
//       _addImage(file);
//     }
//   }

//   Future<void> _captureImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       final file = File(pickedFile.path);
//       _addImage(file);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: widget.formKey,
//       child: Column(
//         children: [

//           ValueListenableBuilder<List<File>>(
//             valueListenable: widget.imagesController,
//             builder: (context, images, _) {
//               if (images.isEmpty) {
//                 return Center(
//                   child: Text(
//                     'Aucune image sélectionnée',
//                     style: TextStyle(fontSize: 16, color: Colors.grey),
//                   ),
//                 );
//               }

//               return GridView.builder(
//                 shrinkWrap:
//                     true, // Cela évite que la grille prenne toute la hauteur disponible
//                 physics:
//                     NeverScrollableScrollPhysics(), // Empêche le défilement, car la liste est déjà dans un parent scrollable
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                   crossAxisSpacing: 10.0, // Espacement horizontal
//                   mainAxisSpacing: 10.0, // Espacement vertical
//                   childAspectRatio: 1.0, // Rendre chaque image carrée
//                 ),
//                 itemCount: images.length,
//                 itemBuilder: (context, index) {
//                   final image = images[index];

//                   return GestureDetector(
//                     onTap: () {
//                       // Vous pouvez ajouter une action au clic sur l'image si nécessaire
//                     },
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(10),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.grey
//                               .shade200, // Couleur de fond si l'image est manquante ou en erreur
//                           borderRadius: BorderRadius.circular(10),
//                           border: Border.all(
//                               color: Colors.grey.shade400,
//                               width: 1), // Bordure pour un aspect net
//                         ),
//                         child:
//                             image.existsSync() // Vérifie si l'image existe bien
//                                 ? Image.file(
//                                     image,
//                                     fit: BoxFit
//                                         .cover, // L'image prend tout l'espace disponible
//                                   )
//                                 : Icon(
//                                     Icons.image_not_supported,
//                                     color: Colors.grey.shade600,
//                                     size: 40,
//                                   ),
//                       ),
//                     ),
//                   );
//                 },
//               );
//             },
//           ),
//           ImageGrid(
//             images: widget.imagesController.value,
//             onRemoveImage: (index) {
//               setState(() {
//                 widget.imagesController.value.removeAt(index);
//               });
//             },
//           ),
//           SizedBox(height: 20),
//           ImageButtons(
//             onPickImage: _pickImage,
//             onCaptureImage: _captureImage,
//             // images: [
//             //   AssetImage('assets/images/car.jpg'),
//             //   null, // Place-holder pour tester
//             // ],
//           ),
//           const SizedBox(height: 20),
//         ],
//       ),
//     );
//   }
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:automoto/services/image_service.dart';
// import 'package:automoto/widgets/vehucle/add/image_buttons.dart';
// import 'package:automoto/widgets/vehucle/add/image_grid.dart';

// class SendMediaVehicule extends StatefulWidget {
//   final ValueNotifier<List<File>> imagesController;
//   final GlobalKey<FormState> formKey;

//   const SendMediaVehicule({
//     required this.imagesController,
//     required this.formKey,
//     Key? key,
//   }) : super(key: key);

//   @override
//   _SendMediaVehiculeState createState() => _SendMediaVehiculeState();
// }

// class _SendMediaVehiculeState extends State<SendMediaVehicule> {
//   final ImageService _imageService = ImageService();
//   final ImagePicker _picker = ImagePicker();

//   @override
//   void initState() {
//     super.initState();
//     _imageService.requestPermissions();
//   }

//   // Fonction pour ajouter une image à la liste
//   void _addImage(File file) {
//     widget.imagesController.value.add(file);
//     widget.imagesController
//         .notifyListeners(); // Notifier le changement de valeur
//   }

//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       final file = File(pickedFile.path);
//       _addImage(file);
//     }
//   }

//   Future<void> _captureImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       final file = File(pickedFile.path);
//       _addImage(file);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: widget.formKey,
//       child: Column(
//         children: [
//           // Affichage du compteur d'images
//           ValueListenableBuilder<List<File>>(
//             valueListenable: widget.imagesController,
//             builder: (context, images, _) {
//               return Text(
//                 'Images sélectionnées : ${images.length}',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               );
//             },
//           ),

//           SizedBox(height: 10), // Espacement avant la grille

//           // Affichage des images avec croix pour suppression
//           ValueListenableBuilder<List<File>>(
//             valueListenable: widget.imagesController,
//             builder: (context, images, _) {
//               if (images.isEmpty) {
//                 return Center(
//                   child: Text(
//                     'Aucune image sélectionnée',
//                     style: TextStyle(fontSize: 16, color: Colors.grey),
//                   ),
//                 );
//               }

//               return GridView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 3,
//                   crossAxisSpacing: 10.0,
//                   mainAxisSpacing: 10.0,
//                   childAspectRatio: 1.0,
//                 ),
//                 itemCount: images.length,
//                 itemBuilder: (context, index) {
//                   final image = images[index];

//                   return Stack(
//                     children: [
//                       // Image affichée avec bordure et fond
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(10),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.grey.shade200,
//                             borderRadius: BorderRadius.circular(10),
//                             border: Border.all(
//                                 color: Colors.grey.shade400, width: 1),
//                           ),
//                           child: image.existsSync()
//                               ? Image.file(
//                                   image,
//                                   fit: BoxFit.cover,
//                                 )
//                               : Icon(
//                                   Icons.image_not_supported,
//                                   color: Colors.grey.shade600,
//                                   size: 40,
//                                 ),
//                         ),
//                       ),

//                       // Croix pour supprimer l'image
//                       Positioned(
//                         top: 5,
//                         right: 5,
//                         child: GestureDetector(
//                           onTap: () {
//                             setState(() {
//                               widget.imagesController.value.removeAt(index);
//                             });
//                           },
//                           child: Icon(
//                             Icons.close,
//                             color: Colors.red,
//                             size: 20,
//                           ),
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               );
//             },
//           ),

//           SizedBox(height: 20),

//           // Boutons pour ajouter des images
//           ImageButtons(
//             onPickImage: _pickImage,
//             onCaptureImage: _captureImage,
//           ),
//           const SizedBox(height: 20),
//         ],
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:automoto/services/image_service.dart';
import 'package:automoto/widgets/vehucle/add/image_buttons.dart';
import 'package:automoto/widgets/vehucle/add/image_grid.dart';

class SendMediaVehicule extends StatefulWidget {
  final ValueNotifier<List<File>> imagesController;
  final GlobalKey<FormState> formKey;

  const SendMediaVehicule({
    required this.imagesController,
    required this.formKey,
    Key? key,
  }) : super(key: key);

  @override
  _SendMediaVehiculeState createState() => _SendMediaVehiculeState();
}

class _SendMediaVehiculeState extends State<SendMediaVehicule> {
  final ImageService _imageService = ImageService();
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _imageService.requestPermissions();
  }

  // Fonction pour ajouter une image à la liste
  void _addImage(File file) {
    widget.imagesController.value.add(file);
    widget.imagesController
        .notifyListeners(); // Notifier le changement de valeur
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      _addImage(file);
    }
  }

  Future<void> _captureImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      _addImage(file);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          // Affichage du compteur d'images
          ValueListenableBuilder<List<File>>(
            valueListenable: widget.imagesController,
            builder: (context, images, _) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  'Images sélectionnées : ${images.length}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
              );
            },
          ),

          // Affichage des images avec croix pour suppression
          ValueListenableBuilder<List<File>>(
            valueListenable: widget.imagesController,
            builder: (context, images, _) {
              // if (images.isEmpty) {
              //   return Center(
              //     child: Text(
              //       'Aucune image sélectionnée',
              //       style: TextStyle(fontSize: 16, color: Colors.grey),
              //     ),
              //   );
              // }

              return GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  childAspectRatio: 1.0,
                ),
                itemCount: images.length,
                itemBuilder: (context, index) {
                  final image = images[index];

                  return Stack(
                    children: [
                      // Image affichée avec bordure et fond
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: Colors.grey.shade400, width: 1),
                          ),
                          child: image.existsSync()
                              ? Image.file(
                                  image,
                                  fit: BoxFit.cover,
                                )
                              : Icon(
                                  Icons.image_not_supported,
                                  color: Colors.grey.shade600,
                                  size: 40,
                                ),
                        ),
                      ),

                      // Croix pour supprimer l'image avec animation d'opacité
                      Positioned(
                        top: 5,
                        right: 5,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              widget.imagesController.value.removeAt(index);
                            });
                          },
                          child: AnimatedOpacity(
                            opacity: 1.0,
                            duration: Duration(milliseconds: 200),
                            child: Icon(
                              Icons.close,
                              color: Colors.red,
                              size: 24,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),

          SizedBox(height: 20),

          // Boutons pour ajouter des images
          ImageButtons(
            onPickImage: _pickImage,
            onCaptureImage: _captureImage,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
