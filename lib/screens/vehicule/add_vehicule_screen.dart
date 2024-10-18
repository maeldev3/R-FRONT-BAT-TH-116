// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter/material.dart';
// import '../../repositories/vehicle_repository.dart';
// import '../../repositories/brand_repository.dart';
// import '../../models/vehicle.dart';
// import '../../models/brand.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:flutter/services.dart'; // Nécessaire pour InputFormatter
// import 'package:fluttertoast/fluttertoast.dart';
// import '../../main.dart';
// import '../../repositories/model_repository.dart';
// import '../../models/model_marque.dart';
// import '../../widgets/vehucle/add/brand_dropdown.dart';

// class AddVehicleScreen extends StatefulWidget {
//   @override
//   _AddVehicleScreenState createState() => _AddVehicleScreenState();
// }

// class _AddVehicleScreenState extends State<AddVehicleScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _vehicleRepository = VehicleRepository();
//   final _brandRepository = BrandRepository();
//   final _modelbrandRepository = ModelBrandRepository();
//   List<Brand> brands = [];
//   List<ModelBrand> modelsvehicule = [];
//   bool isLoading = true;
//   String? selectedValue; // Valeur sélectionnée

//   String? selectedMarque; // Stockage pour la marque sélectionnée
//   String? selectedModele;

//   final TextEditingController _marqueController = TextEditingController();
//   final TextEditingController _modeleController = TextEditingController();
//   final TextEditingController _anneeController = TextEditingController();
//   final TextEditingController _immatriculationController =
//       TextEditingController();
//   final TextEditingController _kilometrageController = TextEditingController();
//   final TextEditingController _moteurController = TextEditingController();
//   final TextEditingController _puissanceController = TextEditingController();
//   final TextEditingController _historiqueServicesController =
//       TextEditingController();
//   final TextEditingController _descriptionController = TextEditingController();

//   final ImagePicker _picker = ImagePicker();
//   Brand? _selectedBrand;
//   List<File> _selectedImages = [];

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//     fetchBrands();
//     fetchModelbrand();
//   }

//   Future<void> _requestPermissions() async {
//     final cameraStatus = await Permission.camera.status;
//     final storageStatus = await Permission.storage.status;

//     if (!cameraStatus.isGranted) {
//       await Permission.camera.request();
//     }

//     if (!storageStatus.isGranted) {
//       await Permission.storage.request();
//     }
//   }

//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImages.add(File(pickedFile.path));
//       });
//     }
//   }

//   Future<void> _captureImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImages.add(File(pickedFile.path));
//       });
//     }
//   }

//   void fetchBrands() async {
//     setState(() {
//       isLoading = true;
//     });
//     try {
//       List<Brand> fetchedBrand = await _brandRepository.fetchBrands();
//       setState(() {
//         brands = fetchedBrand;
//         isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Erreur lors du chargement des marques : $error'),
//         ),
//       );
//     }
//   }

//   void fetchModelbrand() async {
//     setState(() {
//       isLoading = true;
//     });
//     try {
//       List<ModelBrand> fetchedModelVehicule =
//           await _modelbrandRepository.fetchModelbrand();
//       setState(() {
//         modelsvehicule = fetchedModelVehicule;
//         isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Erreur lors du chargement des model marque : $error'),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Ajouter un Véhicule',
//             style: TextStyle(color: const Color.fromARGB(255, 35, 34, 34))),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 // SearchableDropdownExample(),
//                 // SearchChoicesExample(),
//                 SearchChoicesExample(
//                   onBrandSelected: (marque) {
//                     setState(() {
//                       selectedMarque = marque;
//                     });
//                   },
//                   onModelSelected: (modele) {
//                     setState(() {
//                       selectedModele = modele;
//                     });
//                   },
//                 ),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: _buildTextField(
//                         controller: _anneeController,
//                         label: 'Année',
//                         inputType: TextInputType.number,
//                         inputFormatters: [
//                           FilteringTextInputFormatter.digitsOnly,
//                           LengthLimitingTextInputFormatter(
//                               4), // Limite à 4 chiffres
//                         ],
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Veuillez entrer une année';
//                           }
//                           int? year = int.tryParse(value);
//                           int currentYear = DateTime.now().year;
//                           if (year == null ||
//                               year < 1700 ||
//                               year > currentYear) {
//                             return 'Veuillez entrer une année valide (1700 - $currentYear)';
//                           }
//                           return null;
//                         },
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: _buildTextField(
//                         controller: _immatriculationController,
//                         label: 'Immatriculation',
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Veuillez entrer une immatriculation';
//                           }
//                           return null;
//                         },
//                       ),
//                     ),
//                   ],
//                 ),

//                 // Champ pour le kilométrage et le type de moteur
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: _buildTextField(
//                         controller: _kilometrageController,
//                         label: 'Kilométrage',
//                         inputType: TextInputType.number,
//                         inputFormatters: [
//                           FilteringTextInputFormatter.digitsOnly,
//                         ],
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Veuillez entrer le kilométrage';
//                           }
//                           if (int.tryParse(value) == null) {
//                             return 'Veuillez entrer un nombre valide';
//                           }
//                           return null;
//                         },
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: _buildTextField(
//                         controller: _moteurController,
//                         label: 'Moteur',
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Veuillez entrer le type de moteur';
//                           }
//                           return null;
//                         },
//                       ),
//                     ),
//                   ],
//                 ),

//                 // Champ pour la puissance et l'historique des services
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: _buildTextField(
//                         controller: _puissanceController,
//                         label: 'Puissance',
//                         inputType: TextInputType.number,
//                         inputFormatters: [
//                           FilteringTextInputFormatter.digitsOnly,
//                         ],
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Veuillez entrer la puissance';
//                           }
//                           if (int.tryParse(value) == null) {
//                             return 'Veuillez entrer un nombre valide';
//                           }
//                           return null;
//                         },
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: _buildTextField(
//                         controller: _historiqueServicesController,
//                         label: 'Historique des Services',
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Veuillez entrer l\'historique des services';
//                           }
//                           return null;
//                         },
//                       ),
//                     ),
//                   ],
//                 ),

//                 // Champ pour la description
//                 _buildTextField(
//                   controller: _descriptionController,
//                   label: 'Description',
//                   maxLines: 3,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Veuillez entrer une description';
//                     }
//                     return null;
//                   },
//                 ),

//                 SizedBox(height: 20),

//                 // Affichage des images dans un GridView
//                 _selectedImages.isNotEmpty
//                     ? GridView.builder(
//                         shrinkWrap: true,
//                         physics: NeverScrollableScrollPhysics(),
//                         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 3, // 3 images par ligne
//                           crossAxisSpacing: 10,
//                           mainAxisSpacing: 10,
//                         ),
//                         itemCount: _selectedImages.length,
//                         itemBuilder: (context, index) {
//                           return ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Image.file(
//                               _selectedImages[index],
//                               fit: BoxFit.cover,
//                             ),
//                           );
//                         },
//                       )
//                     : Text('Aucune image sélectionnée.',
//                         style: TextStyle(color: Colors.grey)),

//                 SizedBox(height: 20),

//                 // Buttons for picking and capturing images
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     ElevatedButton.icon(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueAccent,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8)),
//                       ),
//                       icon: Icon(Icons.photo_library, color: Colors.white),
//                       label: Text('Galerie',
//                           style: TextStyle(color: Colors.white)),
//                       onPressed: _pickImage,
//                     ),
//                     ElevatedButton.icon(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueAccent,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8)),
//                       ),
//                       icon: Icon(Icons.camera_alt, color: Colors.white),
//                       label:
//                           Text('Caméra', style: TextStyle(color: Colors.white)),
//                       onPressed: _captureImage,
//                     ),
//                   ],
//                 ),

//                 SizedBox(height: 30),

//                 // Submit button
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10)),
//                   ),
//                   onPressed: _submitForm,
//                   child: Text('Ajouter le Véhicule',
//                       style: TextStyle(color: Colors.white)),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildBrandDropdown() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: DropdownButtonFormField<Brand>(
//         value: _selectedBrand, // Utiliser la marque sélectionnée
//         items: brands.map((brand) {
//           return DropdownMenuItem<Brand>(
//             value: brand,
//             child: Text(brand.name ??
//                 'Unknown'), // Vérifiez que brand.name n'est pas null
//           );
//         }).toList(),
//         onChanged: (Brand? newValue) {
//           setState(() {
//             _selectedBrand = newValue; // Assigner l'objet de type Brand
//           });
//         },
//         decoration: InputDecoration(
//           labelText: 'Marque',
//           filled: true,
//           fillColor: Colors.grey[100],
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide.none,
//           ),
//           contentPadding:
//               EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
//         ),
//         validator: (value) {
//           if (value == null) {
//             return 'Veuillez sélectionner une marque';
//           }
//           return null;
//         },
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     TextInputType? inputType,
//     List<TextInputFormatter>? inputFormatters,
//     String? Function(String?)? validator,
//     int? maxLines, // Paramètre pour le nombre maximum de lignes
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: inputType,
//         inputFormatters: inputFormatters,
//         maxLines: maxLines ?? 1, // Définit le nombre de lignes, par défaut 1
//         decoration: InputDecoration(
//           labelText: label,
//           filled: true,
//           fillColor: Colors.grey[100],
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide.none,
//           ),
//           contentPadding:
//               EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
//         ),
//         validator: validator ??
//             (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Veuillez entrer $label';
//               }
//               return null;
//             },
//       ),
//     );
//   }

//   void _submitForm() async {
//     if (_formKey.currentState?.validate() ?? false) {
//       final vehicle = Vehicle(
//         marque: selectedMarque,
//         modele: selectedModele,
//         annee: _anneeController.text,
//         immatriculation: _immatriculationController.text,
//         kilometrage: _kilometrageController.text,
//         moteur: _moteurController.text,
//         puissance: _puissanceController.text,
//         historique_services: _historiqueServicesController.text,
//         description: _descriptionController.text,
//         images: _selectedImages
//             .map((file) => VehicleImage(url: file.path))
//             .toList(),
//       );

//       try {
//         await _vehicleRepository.createVehicle(vehicle, _selectedImages);

//         Fluttertoast.showToast(
//           msg: "Véhicule ajouté avec succès !",
//           toastLength: Toast.LENGTH_SHORT,
//           gravity: ToastGravity.BOTTOM,
//           backgroundColor: Colors.black54,
//           textColor: Colors.white,
//           fontSize: 16.0,
//         );

//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => HomeScreen(),
//           ),
//         );

//         _formKey.currentState?.reset();
//         setState(() {
//           _selectedImages.clear(); // Reset la liste des images
//         });
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Erreur lors de l\'ajout du véhicule: $e')),
//         );
//       }
//     }
//   }
// }

import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import '../../repositories/vehicle_repository.dart';
import '../../repositories/brand_repository.dart';
import '../../models/vehicle.dart';
import '../../models/brand.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../main.dart';
import '../../repositories/model_repository.dart';
import '../../models/model_marque.dart';
import '../../widgets/vehucle/add/brand_dropdown.dart';

class AddVehicleScreen extends StatefulWidget {
  @override
  _AddVehicleScreenState createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _vehicleRepository = VehicleRepository();
  final _brandRepository = BrandRepository();
  final _modelbrandRepository = ModelBrandRepository();
  List<Brand> brands = [];
  List<ModelBrand> modelsvehicule = [];
  bool isLoading = true;
  String? selectedValue; // Valeur sélectionnée

  String? selectedMarque; // Stockage pour la marque sélectionnée
  String? selectedModele;

  final TextEditingController _anneeController = TextEditingController();
  final TextEditingController _immatriculationController =
      TextEditingController();
  final TextEditingController _kilometrageController = TextEditingController();
  final TextEditingController _moteurController = TextEditingController();
  final TextEditingController _puissanceController = TextEditingController();
  final TextEditingController _historiqueServicesController =
      TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  Brand? _selectedBrand;
  List<File> _selectedImages = [];
  String? selectedEnergy; // Variable pour stocker l'énergie sélectionnée

  final List<String> energies = [
    'Diesel',
    'Essence',
    'Électrique',
    'Hybrides',
    'Hybrides rechargeables',
    'Hybrides non rechargeables',
    'Bicarburation essence / GPL',
    'Bicarburation essence bioéthanol',
    'Autres énergies alternatives'
  ];

  @override
  void initState() {
    super.initState();
    _requestPermissions();
    fetchBrands();
    fetchModelbrand();
  }

  Future<void> _requestPermissions() async {
    final cameraStatus = await Permission.camera.status;
    final storageStatus = await Permission.storage.status;

    if (!cameraStatus.isGranted) {
      await Permission.camera.request();
    }

    if (!storageStatus.isGranted) {
      await Permission.storage.request();
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImages.add(File(pickedFile.path));
      });
    }
  }

  Future<void> _captureImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _selectedImages.add(File(pickedFile.path));
      });
    }
  }

  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Brand> fetchedBrand = await _brandRepository.fetchBrands();
      setState(() {
        brands = fetchedBrand;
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

  void fetchModelbrand() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<ModelBrand> fetchedModelVehicule =
          await _modelbrandRepository.fetchModelbrand();
      setState(() {
        modelsvehicule = fetchedModelVehicule;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des model marque : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajouter un Véhicule',
            style: TextStyle(color: const Color.fromARGB(255, 35, 34, 34))),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _anneeController,
                        label: 'Année',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(
                              4), // Limite à 4 chiffres
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer une année';
                          }
                          int? year = int.tryParse(value);
                          int currentYear = DateTime.now().year;
                          if (year == null ||
                              year < 1700 ||
                              year > currentYear) {
                            return 'Veuillez entrer une année valide (1700 - $currentYear)';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _buildTextField(
                        controller: _immatriculationController,
                        label: 'Immatriculation',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer une immatriculation';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                SearchChoicesExample(
                  onBrandSelected: (marque) {
                    setState(() {
                      selectedMarque = marque;
                    });
                  },
                  onModelSelected: (modele) {
                    setState(() {
                      selectedModele = modele;
                    });
                  },
                ),

                // Champ pour le kilométrage et le type de moteur
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _kilometrageController,
                        label: 'Kilométrage',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer le kilométrage';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Veuillez entrer un nombre valide';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: _buildTextField(
                        controller: _moteurController,
                        label: 'Moteur',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer le type de moteur';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),

                // Champ pour la puissance et l'historique des services
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _puissanceController,
                        label: 'Puissance',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer la puissance';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Veuillez entrer un nombre valide';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // DropdownButtonFormField<String>(
                          //   value: selectedEnergy,
                          //   hint: Text('Energie'),
                          //   items: energies.map((energy) {
                          //     return DropdownMenuItem<String>(
                          //       value: energy,
                          //       child: Text(energy),
                          //     );
                          //   }).toList(),
                          //   onChanged: (value) {
                          //     setState(() {
                          //       selectedEnergy = value;
                          //       _historiqueServicesController.text =
                          //           selectedEnergy ?? '';
                          //     });
                          //   },
                          //   validator: (value) {
                          //     if (value == null || value.isEmpty) {
                          //       return 'Veuillez sélectionner une énergie';
                          //     }
                          //     return null;
                          //   },
                          //   decoration: InputDecoration(
                          //     labelText: 'Énergie',
                          //     filled: true,
                          //     fillColor: Colors.grey[100],
                          //     border: OutlineInputBorder(
                          //       borderRadius: BorderRadius.circular(8),
                          //       borderSide: BorderSide.none,
                          //     ),
                          //   ),
                          // ),
                          Container(
                            width:
                                300, // Ajustez cette largeur selon vos besoins
                            child: DropdownButtonFormField<String>(
                              value: selectedEnergy,
                              hint: Text('Energie'),
                              items: energies.map((energy) {
                                return DropdownMenuItem<String>(
                                  value: energy,
                                  child: Text(
                                    energy,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: true,
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  selectedEnergy = value;
                                  _historiqueServicesController.text =
                                      selectedEnergy ?? '';
                                });
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Veuillez sélectionner une énergie';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: 'Énergie',
                                filled: true,
                                fillColor: Colors.grey[100],
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              isExpanded: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // SizedBox(height: 20),
                    // Expanded(
                    //   child: _buildTextField(
                    //     controller: _historiqueServicesController,
                    //     label: 'Energie',
                    //     validator: (value) {
                    //       if (value == null || value.isEmpty) {
                    //         return 'Veuillez entrer l\'historique des services';
                    //       }
                    //       return null;
                    //     },
                    //   ),
                    // ),
                  ],
                ),

                // Champ pour la description
                _buildTextField(
                  controller: _descriptionController,
                  label: 'Description',
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez entrer une description';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),

                // Affichage des images dans un GridView
                _selectedImages.isNotEmpty
                    ? GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3, // 3 images par ligne
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: _selectedImages.length,
                        itemBuilder: (context, index) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(
                              _selectedImages[index],
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      )
                    : Text('Aucune image sélectionnée.',
                        style: TextStyle(color: Colors.grey)),

                SizedBox(height: 20),

                // Buttons for picking and capturing images
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      icon: Icon(Icons.photo_library, color: Colors.white),
                      label: Text('Galerie',
                          style: TextStyle(color: Colors.white)),
                      onPressed: _pickImage,
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      icon: Icon(Icons.camera_alt, color: Colors.white),
                      label:
                          Text('Caméra', style: TextStyle(color: Colors.white)),
                      onPressed: _captureImage,
                    ),
                  ],
                ),

                SizedBox(height: 30),

                // Submit button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _submitForm,
                  child: Text('Envoyer', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrandDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<Brand>(
        value: _selectedBrand, // Utiliser la marque sélectionnée
        items: brands.map((brand) {
          return DropdownMenuItem<Brand>(
            value: brand,
            child: Text(brand.name ??
                'Unknown'), // Vérifiez que brand.name n'est pas null
          );
        }).toList(),
        onChanged: (Brand? newValue) {
          setState(() {
            _selectedBrand = newValue; // Assigner l'objet de type Brand
          });
        },
        decoration: InputDecoration(
          labelText: 'Marque',
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        ),
        validator: (value) {
          if (value == null) {
            return 'Veuillez sélectionner une marque';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType? inputType,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
    int? maxLines, // Paramètre pour le nombre maximum de lignes
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        inputFormatters: inputFormatters,
        maxLines: maxLines ?? 1, // Définit le nombre de lignes, par défaut 1
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        ),
        validator: validator ??
            (value) {
              if (value == null || value.isEmpty) {
                return 'Veuillez entrer $label';
              }
              return null;
            },
      ),
    );
  }

  void _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      final vehicle = Vehicle(
        marque: selectedMarque,
        modele: selectedModele,
        annee: _anneeController.text,
        immatriculation: _immatriculationController.text,
        kilometrage: _kilometrageController.text,
        moteur: _moteurController.text,
        puissance: _puissanceController.text,
        historique_services: _historiqueServicesController.text,
        description: _descriptionController.text,
        images: _selectedImages
            .map((file) => VehicleImage(url: file.path))
            .toList(),
      );

      try {
        await _vehicleRepository.createVehicle(vehicle, _selectedImages);

        Fluttertoast.showToast(
          msg: "Véhicule ajouté avec succès !",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.black54,
          textColor: Colors.white,
          fontSize: 16.0,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HomeScreen(),
          ),
        );

        _formKey.currentState?.reset();
        setState(() {
          _selectedImages.clear(); // Reset la liste des images
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de l\'ajout du véhicule: $e')),
        );
      }
    }
  }
}
