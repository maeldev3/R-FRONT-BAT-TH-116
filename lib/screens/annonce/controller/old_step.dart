// // import 'package:automoto/screens/annonce/step/annonce/annonce_step.dart';
// // import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
// // import 'package:automoto/widgets/vehucle/add/select_brand_model.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';

// // class CreateAnnonceScreen extends StatefulWidget {
// //   @override
// //   _CreateAnnonceScreenState createState() => _CreateAnnonceScreenState();
// // }

// // class _CreateAnnonceScreenState extends State<CreateAnnonceScreen> {
// //   int _currentStep = 0;

// //   final TextEditingController _immatriculationController =
// //       TextEditingController();
// //   final TextEditingController _vinController = TextEditingController();
// //   final TextEditingController _moteurController = TextEditingController();
// //   final TextEditingController _kilometrageController = TextEditingController();
// //   final TextEditingController _titleController = TextEditingController();
// //   final TextEditingController _priceController = TextEditingController();
// //   final TextEditingController _typePortController = TextEditingController();
// //   final TextEditingController _puissanceFiscalController =
// //       TextEditingController();
// //   final TextEditingController _nbrPlaceController = TextEditingController();
// //   final TextEditingController _boiteVitesseController = TextEditingController();

// //   String? selectedMarque;
// //   String? selectedBrandId;
// //   String? selectedModele;

// //   String? _selectedType;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Créer une Annonce'),
// //       ),
// //       body: Stepper(
// //         type: StepperType.vertical,
// //         currentStep: _currentStep,
// //         onStepContinue: () {
// //           if (_currentStep < 4) {
// //             setState(() {
// //               _currentStep++;
// //             });
// //           } else {
// //             // Envoi du formulaire
// //             if (_validateForm()) {
// //               print("Formulaire soumis !");
// //             }
// //           }
// //         },
// //         onStepCancel: () {
// //           if (_currentStep > 0) {
// //             setState(() {
// //               _currentStep--;
// //             });
// //           }
// //         },
// //         steps: [
// //           Step(
// //             title: Row(
// //               children: [
// //                 Icon(Icons.directions_car, color: Colors.blue),
// //                 SizedBox(width: 8),
// //                 Text('Information vehicule'),
// //               ],
// //             ),
// //             content: AnnonceStep(
// //                 titleController: _titleController,
// //                 priceController: _priceController,
// //                 indicateurPriceController: _priceController,
// //                 descriptionController: _priceController),
// //             isActive: _currentStep >= 0,
// //           ),
// //           // Step 2: Choix du type de véhicule
// //           Step(
// //             title: Row(
// //               children: [
// //                 Icon(Icons.category, color: Colors.blue),
// //                 SizedBox(width: 8),
// //                 Text('Type Véhicule'),
// //               ],
// //             ),
// //             content: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text('Type de véhicule',
// //                     style:
// //                         TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
// //                 SizedBox(height: 8),
// //                 Row(
// //                   children: ['Moto', 'Voiture'].map((type) {
// //                     return Expanded(
// //                       child: RadioListTile<String>(
// //                         title: Text(type),
// //                         value: type,
// //                         groupValue: _selectedType,
// //                         onChanged: (value) {
// //                           setState(() {
// //                             _selectedType = value!;
// //                           });
// //                         },
// //                       ),
// //                     );
// //                   }).toList(),
// //                 ),
// //                 if (_selectedType == null)
// //                   Padding(
// //                     padding: const EdgeInsets.only(top: 8.0),
// //                     child: Text(
// //                       'Veuillez choisir un type',
// //                       style: TextStyle(color: Colors.red, fontSize: 12),
// //                     ),
// //                   ),
// //               ],
// //             ),
// //             isActive: _currentStep >= 1,
// //           ),

// //           // Step 3: Informations complémentaires
// //           Step(
// //             title: Row(
// //               children: [
// //                 Icon(Icons.directions_car, color: Colors.blue),
// //                 SizedBox(width: 8),
// //                 Text('Véhicule'),
// //               ],
// //             ),
// //             content: Column(
// //               children: [
// //                 SelectBrandModel(
// //                   onBrandSelected: (marque) {
// //                     setState(() {
// //                       selectedMarque = marque;
// //                     });
// //                   },
// //                   onModelSelected: (modele) {
// //                     setState(() {
// //                       selectedModele = modele;
// //                     });
// //                   },
// //                   onBrandIdSelected: (modele) {
// //                     setState(() {
// //                       selectedBrandId = modele;
// //                     });
// //                   },
// //                 ),

// //                 Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     CustomeFieldVehiculeAnnonce(
// //                       controller: _kilometrageController,
// //                       label: 'Kilométrage',
// //                       inputType: TextInputType.number,
// //                       inputFormatters: [
// //                         FilteringTextInputFormatter.digitsOnly,
// //                       ],
// //                       validator: (value) {
// //                         if (value == null || value.isEmpty) {
// //                           return 'Veuillez entrer le kilométrage';
// //                         }
// //                         if (int.tryParse(value) == null) {
// //                           return 'Veuillez entrer un nombre valide';
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                     SizedBox(width: 10), // Espacement vertical entre les champs
// //                     CustomeFieldVehiculeAnnonce(
// //                       controller: _moteurController,
// //                       label: 'Moteur',
// //                       validator: (value) {
// //                         if (value == null || value.isEmpty) {
// //                           return 'Veuillez entrer le type de moteur';
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                   ],
// //                 ),

// //                 // Champ pour le kilométrage et le type de moteur
// //                 Column(
// //                   mainAxisAlignment: MainAxisAlignment.start,
// //                   children: [
// //                     CustomeFieldVehiculeAnnonce(
// //                       controller: _typePortController,
// //                       label: 'Nombre port',
// //                       inputType: TextInputType.number,
// //                       inputFormatters: [
// //                         FilteringTextInputFormatter.digitsOnly,
// //                       ],
// //                       validator: (value) {
// //                         if (value == null || value.isEmpty) {
// //                           return 'Veuillez entrer le type port';
// //                         }
// //                         if (int.tryParse(value) == null) {
// //                           return 'Veuillez entrer un nombre valide';
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                     SizedBox(width: 10),
// //                     CustomeFieldVehiculeAnnonce(
// //                       controller: _puissanceFiscalController,
// //                       label: 'Puissance fiscal',
// //                       inputType: TextInputType.number,
// //                       inputFormatters: [
// //                         FilteringTextInputFormatter.digitsOnly,
// //                       ],
// //                       validator: (value) {
// //                         if (value == null || value.isEmpty) {
// //                           return 'Veuillez entrer puissance fiscal';
// //                         }
// //                         if (int.tryParse(value) == null) {
// //                           return 'Veuillez entrer un nombre valide';
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                   ],
// //                 ),

// //                 // Champ pour le kilométrage et le type de moteur
// //                 Column(
// //                   mainAxisAlignment: MainAxisAlignment.start,
// //                   children: [
// //                     CustomeFieldVehiculeAnnonce(
// //                       controller: _nbrPlaceController,
// //                       label: 'Nombre de place',
// //                       inputType: TextInputType.number,
// //                       inputFormatters: [
// //                         FilteringTextInputFormatter.digitsOnly,
// //                       ],
// //                       validator: (value) {
// //                         if (value == null || value.isEmpty) {
// //                           return 'Veuillez entrer Nombre de place';
// //                         }
// //                         if (int.tryParse(value) == null) {
// //                           return 'Veuillez entrer un nombre valide';
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                     SizedBox(width: 10),
// //                     DropdownButtonFormField<String>(
// //                       value: _boiteVitesseController.text.isNotEmpty
// //                           ? _boiteVitesseController.text
// //                           : null,
// //                       decoration: InputDecoration(
// //                         labelText: 'Boite de vitesse',
// //                         filled: true,
// //                         // fillColor: Colors.grey[100],
// //                         border: OutlineInputBorder(
// //                           borderRadius: BorderRadius.circular(8),
// //                           borderSide: BorderSide.none,
// //                         ),
// //                       ),
// //                       items: [
// //                         DropdownMenuItem(
// //                           value: 'Automatique',
// //                           child: Text('Automatique'),
// //                         ),
// //                         DropdownMenuItem(
// //                           value: 'Manuelle',
// //                           child: Text('Manuelle'),
// //                         ),
// //                       ],
// //                       onChanged: (value) {
// //                         setState(() {
// //                           _boiteVitesseController.text = value!;
// //                         });
// //                       },
// //                       validator: (value) {
// //                         if (value == null || value.isEmpty) {
// //                           return 'Veuillez choisir un type de boite de vitesse';
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                   ],
// //                 ),
// //               ],
// //             ),
// //             isActive: _currentStep >= 2,
// //           ),
// //           // Step 4: Informations sur l'annonce
// //           Step(
// //             title: Row(
// //               children: [
// //                 Icon(Icons.settings, color: Colors.blue),
// //                 SizedBox(width: 8),
// //                 Text('Equipement'),
// //               ],
// //             ),
// //             content: AnnonceStep(
// //                 titleController: _titleController,
// //                 priceController: _priceController,
// //                 indicateurPriceController: _priceController,
// //                 descriptionController: _priceController),
// //             isActive: _currentStep >= 3,
// //           ),

// //           Step(
// //             title: Row(
// //               children: [
// //                 Icon(Icons.settings, color: Colors.blue),
// //                 SizedBox(width: 8),
// //                 Text('optionEquipement'),
// //               ],
// //             ),
// //             content: AnnonceStep(
// //                 titleController: _titleController,
// //                 priceController: _priceController,
// //                 indicateurPriceController: _priceController,
// //                 descriptionController: _priceController),
// //             isActive: _currentStep >= 4,
// //           ),

// //           // Step 5: Localisation
// //           Step(
// //             title: Text('Localisation'),
// //             content: Column(
// //               children: [
// //                 Text('Ajoutez une carte ici ou un sélecteur d\'adresse'),
// //               ],
// //             ),
// //             isActive: _currentStep >= 5,
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   bool _validateForm() {
// //     // Ajoutez vos validations ici
// //     return true;
// //   }
// // }

// import 'package:automoto/api/api_annonce.dart';
// import 'package:automoto/screens/annonce/controller/controllers.dart';
// import 'package:automoto/screens/annonce/step/annonce/description_annonce.dart';
// import 'package:automoto/screens/annonce/step/vehicule/all_equipement.dart';
// import 'package:automoto/screens/annonce/step/vehicule/consomation_vehicule.dart';
// import 'package:automoto/screens/annonce/step/vehicule/infogeneralvehicul.dart';
// import 'package:automoto/screens/annonce/step/vehicule/map_annonce_vehicule.dart';
// import 'package:automoto/services/step/annonce/step_annonce.dart';
// import 'package:flutter/material.dart';
// import 'package:automoto/screens/annonce/step/vehicule/other_infos_vehicule.dart';
// import 'package:automoto/screens/annonce/step/vehicule/type_vehicule_step.dart';
// import 'package:automoto/widgets/vehucle/add/data/energie.dart';
// import 'package:automoto/widgets/vehucle/add/energy_selection.dart';
// import 'package:automoto/screens/annonce/step/annonce/annonce_step.dart';
// import 'package:automoto/screens/annonce/step/vehicule/ImatriculationVehicule.dart';
// import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
// import 'package:automoto/widgets/vehucle/add/select_brand_model.dart';

// class CreateAnnonceScreen extends StatefulWidget {
//   @override
//   _CreateAnnonceScreenState createState() => _CreateAnnonceScreenState();
// }

// class _CreateAnnonceScreenState extends State<CreateAnnonceScreen> {
//   int _currentStep = 0;
//   bool isLoading = false; // Variable pour suivre l'état de chargement
//   List<Map<String, String>> annonces = []; // Liste pour stocker les annonces
//   final AnnonceApiService _apiAnnonce = AnnonceApiService();
//   final GlobalKey<FormState> _formKeyStep1 = GlobalKey<FormState>();
//   final GlobalKey<FormState> _formKeyStep2 = GlobalKey<FormState>();
//   final GlobalKey<FormState> _formKeyStep3 = GlobalKey<FormState>();
//   final GlobalKey<FormState> _formKeyStep4 = GlobalKey<FormState>();
//   final GlobalKey<FormState> _formKeyStep5 = GlobalKey<FormState>();
//   final GlobalKey<FormState> _formKeyStep6 = GlobalKey<FormState>();
//   final GlobalKey<FormState> _formKeyStep7 = GlobalKey<FormState>();

//   final Map<String, TextEditingController> _controllers = {
//     'immatriculation': TextEditingController(),
//     'vin': TextEditingController(),
//     'moteur': TextEditingController(),
//     'kilometrage': TextEditingController(),
//     'title': TextEditingController(),
//     'price': TextEditingController(),
//     'typePort': TextEditingController(),
//     'puissanceFiscal': TextEditingController(),
//     'nbrPlace': TextEditingController(),
//     'boiteVitesse': TextEditingController(),
//     'nbrePort': TextEditingController(),
//     'year': TextEditingController(),
//     'puissance_dni': TextEditingController(),
//     'puissance_fiscal': TextEditingController(),
//     'type_de_carburant': TextEditingController(),
//     'cosommation': TextEditingController(),
//     'couleur_interieur': TextEditingController(),
//     'couleur_exterieur': TextEditingController(),
//     'type_vehicule': TextEditingController(),
//     'niveu_equipement': TextEditingController(),
//     'description': TextEditingController(),
//     'indicateur_price': TextEditingController(),
//     'type_de_vender': TextEditingController(),
//     'trasaction_type': TextEditingController(),
//     'garage_id': TextEditingController(),
//     'crit_airs': TextEditingController(),
//     'selerie': TextEditingController(),
//     'date_en_circulation': TextEditingController(),
//     'date_control_technique': TextEditingController(),
//     'permis': TextEditingController(),
//     'caracteristique': TextEditingController(),
//     'etat_vehicule': TextEditingController(),
//     'emission_c02': TextEditingController(),
//     'contre_demande': TextEditingController(),
//   };

//   String? _selectedType;
//   String? selectedMarque, selectedBrandId, selectedModele;
//   List<Step>? _steps;

//   @override
//   void dispose() {
//     for (var controller in _controllers.values) {
//       controller.dispose();
//     }
//     // FormControllers.disposeControllers();
//     super.dispose();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _steps = _generateSteps(); // Générer une seule fois.
//   }

//   List<Step> _generateSteps() {
//     return [
//       _buildStep(
//         title: _buildStepTitle(Icons.description, 'Détails de l’Annonce', 0),
//         content: AnnonceStep(
//           titleController: _controllers['title']!,
//           indicateurPriceController: _controllers['indicateur_price']!,
//           typeVenderController: _controllers['type_de_vender']!,
//           transcationTypeController: _controllers['trasaction_type']!,
//           contredemandeTypeController: _controllers['contre_demande']!,
//           formKey: _formKeyStep1,
//         ),
//         isActive: _currentStep >= 0,
//       ),

//       _buildStep(
//         title: _buildStepTitle(Icons.category, 'Category', 1),
//         content: TypeVehiculeStep(
//           selectedType: _selectedType,
//           onTypeSelected: (type) {
//             setState(() {
//               _selectedType = type;
//             });
//           },
//           formKey: _formKeyStep2,
//         ),
//         isActive: _currentStep >= 1,
//       ),
//       _buildStep(
//         title: _buildStepTitle(
//             Icons.directions_car, 'Infos du Véhicule - Partie 1', 2),
//         content: _buildVehicleDetails(),
//         isActive: _currentStep >= 2,
//       ),
//       _buildStep(
//         title: _buildStepTitle(
//             Icons.car_repair, 'Infos du Véhicule - Partie 2', 3),
//         content: OtherInfosVehicule(
//           kilometrageController: _controllers['kilometrage']!,
//           numberPlaceController: _controllers['nbrPlace']!,
//           numberPrtController: _controllers['nbrePort']!,
//           puissanceController: _controllers['puissance_dni']!,
//           puissanceFiscalController: _controllers['puissance_fiscal']!,
//           permisController: _controllers['permis']!,
//         ),
//         isActive: _currentStep >= 3,
//       ),
//       _buildStep(
//         title: _buildStepTitle(Icons.speed, 'Infos du Véhicule - Partie 3', 4),
//         content: ConsomationVehicule(
//           consommationcontroller: _controllers['cosommation']!,
//           couleurExterieurController: _controllers['couleur_interieur']!,
//           couleurInterieurController: _controllers['couleur_exterieur']!,
//           typeVehiculeController: _controllers['type_vehicule']!,
//           niveauEquipementController: _controllers['niveu_equipement']!,
//           sellerieController: _controllers['selerie']!,
//         ),
//         isActive: _currentStep >= 4,
//       ),
//       _buildStep(
//         title: _buildStepTitle(Icons.build, 'Infos du Véhicule - Partie 4', 5),
//         content: AllEquipement(
//           onSelectionChanged: (selectedEquipments) {
//             print(selectedEquipments);
//           },
//           critaireControllers: _controllers['crit_airs']!,
//           caracteristiqueController: _controllers['caracteristique']!,
//           etatVehiculeController: _controllers['etat_vehicule']!,
//           emissionC02Controller: _controllers['emission_c02']!,
//         ),
//         isActive: _currentStep >= 5,
//       ),

//       _buildStep(
//         title: _buildStepTitle(Icons.description, 'Descrition de l’Annonce', 6),
//         content: DescriptionAnnonce(
//           // titleController: _controllers['title']!,
//           priceController: _controllers['price']!,
//           // indicateurPriceController: _controllers['indicateur_price']!,
//           descriptionController: _controllers['description']!,
//           transcationTypeController: _controllers['trasaction_type']!,
//           // typeVenderController: _controllers['type_de_vender']!
//         ),
//         isActive: _currentStep >= 6,
//       ),

//       // _buildStep(
//       //   title: _buildStepTitle(Icons.map, 'Localisation', 7),
//       //   content: MapAddressPicker(), // Ajoutez votre composant ici
//       //   isActive: _currentStep >= 6,
//       // ),
//     ];
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Créer une Annonce')),
//       body: Stepper(
//         type: StepperType.vertical,
//         currentStep: _currentStep,
//         onStepContinue: _handleStepContinue,
//         onStepCancel: _handleStepCancel,
//         steps: _generateSteps(),
//         controlsBuilder: (context, details) {
//           final isLastStep = _currentStep == (_generateSteps().length - 1);

//           return Row(
//             children: [
//               if (!isLastStep)
//                 ElevatedButton(
//                   onPressed: details.onStepContinue,
//                   style: ElevatedButton.styleFrom(
//                     foregroundColor: Colors.white,
//                     backgroundColor: Colors.blue, // couleur du texte
//                   ),
//                   child: const Text("Continuer"),
//                 ),
//               if (isLastStep)
//                 ElevatedButton(
//                   onPressed: _submitForm,
//                   style: ElevatedButton.styleFrom(
//                     foregroundColor: Colors.white,
//                     backgroundColor: Colors.green, // couleur du texte
//                   ),
//                   child: const Text("Envoyer"),
//                 ),
//               TextButton(
//                 onPressed: details.onStepCancel,
//                 style: TextButton.styleFrom(
//                   foregroundColor: Colors.grey, // couleur du texte
//                 ),
//                 child: const Text("Retour"),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }

//   // void _handleStepContinue() {
//   //   final currentFormKey = _currentStep == 0 ? _formKeyStep1 : null;

//   //   if (currentFormKey != null && !currentFormKey.currentState!.validate()) {
//   //     return;
//   //   }

//   //   if (_currentStep < _generateSteps().length - 1) {
//   //     setState(() {
//   //       _currentStep++;
//   //     });
//   //   } else {
//   //     _submitForm(); // Soumettre à la dernière étape
//   //   }
//   // }

//   void _handleStepContinue() {
//     // Liste des clés des formulaires de chaque étape
//     final formKeys = [
//       _formKeyStep1,
//       _formKeyStep2,
//       // _formKeyStep3,
//       // _formKeyStep4,
//       // _formKeyStep5,
//       // _formKeyStep6,
//       // _formKeyStep7,
//     ];

//     // Utilisation du StepService pour gérer la validation et le changement d'étape
//     StepAnnonce.handleStepContinue(
//       _currentStep, // Étape actuelle
//       formKeys, // Liste des clés des formulaires
//       setState, // Appeler setState pour actualiser l'UI
//       _submitForm, // Soumettre le formulaire si c'est la dernière étape
//       (newStep) {
//         setState(() {
//           _currentStep = newStep;
//         });
//       },
//     );
//   }

//   void _handleStepCancel() {
//     if (_currentStep > 0) {
//       setState(() {
//         _currentStep--;
//       });
//     }
//   }

//   Step _buildStep(
//       {required Widget title,
//       required Widget content,
//       required bool isActive}) {
//     return Step(
//       title: title,
//       content: content,
//       isActive: isActive,
//       state: isActive ? StepState.editing : StepState.indexed,
//     );
//   }

//   Widget _buildStepTitle(IconData icon, String text, int index) {
//     final isActive = _currentStep == index;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: isActive ? Colors.green.withOpacity(0.1) : Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(
//           color: isActive ? Colors.green : Colors.grey.shade300,
//           width: 1,
//         ),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: isActive ? Colors.green : Colors.grey),
//           const SizedBox(width: 8),
//           Text(
//             text,
//             style: TextStyle(
//               color: isActive ? Colors.green : Colors.grey,
//               fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Widget _buildStepTitle(IconData icon, String text, int index) {
//   //   final isActive = _currentStep == index;

//   //   return Row(
//   //     children: [
//   //       AnimatedContainer(
//   //         duration: const Duration(milliseconds: 300),
//   //         padding: const EdgeInsets.all(4),
//   //         decoration: BoxDecoration(
//   //           shape: BoxShape.circle,
//   //           color: isActive ? Colors.green : Colors.grey.shade300,
//   //         ),
//   //         child: Icon(icon, color: Colors.white),
//   //       ),
//   //       const SizedBox(width: 8),
//   //       Text(
//   //         text,
//   //         style: TextStyle(
//   //           color: isActive ? Colors.green : Colors.grey,
//   //           fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }

//   bool _validateForm() {
//     return true;
//   }

//   Widget _buildVehicleDetails() {
//     return Column(
//       children: [
//         CustomeFieldVehiculeAnnonce(
//           controller: _controllers['immatriculation']!,
//           label: 'Numéro d’immatriculation',
//           validator: (String? value) {
//             if (value == null || value.trim().isEmpty) {
//               return 'Veuillez entrer l\'immatriculation';
//             }
//             // Expression régulière pour valider le format de la plaque (par exemple : AB-123-CD)
//             if (!RegExp(r'^[A-Z]{2}-\d{3}-[A-Z]{2}$')
//                 .hasMatch(value.toUpperCase())) {
//               return 'Format de l\'immatriculation invalide. Exemple : AB-123-CD';
//             }
//             return null;
//           },
//         ),
//         SizedBox(height: 5),
//         SelectBrandModel(
//           onBrandSelected: (marque) => setState(() => selectedMarque = marque),
//           onModelSelected: (modele) => setState(() => selectedModele = modele),
//           onBrandIdSelected: (id) => setState(() => selectedBrandId = id),
//         ),
//         const SizedBox(height: 15),
//         Infogeneralvehicul(
//           yearController: _controllers['year']!,
//           boiteVitessController: _controllers['boiteVitesse']!,
//           typedecarburantController: _controllers['type_de_carburant']!,
//           dateEncirculationController: _controllers['date_en_circulation']!,
//           controllerTechniqueController:
//               _controllers['date_control_technique']!,
//         )
//       ],
//     );
//   }

//   Future<void> _submitForm() async {
//     final nouvelleAnnonce = {
//       'indicateur_price': _controllers['indicateur_price']?.text ?? '',
//       'description': _controllers['description']?.text ?? '',
//       'trasaction_type': _controllers['trasaction_type']?.text ?? '',
//       'type_de_vender': _controllers['type_de_vender']?.text ?? '',
//       'title': _controllers['title']!.text,
//       'price': _controllers['price']!.text,
//       'garage_id': _controllers['price']!.text,
//     };

//     // Ajoutez la nouvelle annonce dans le tableau
//     annonces.add(nouvelleAnnonce);

//     final formData = {
//       'immatriculation': _controllers['immatriculation']!.text,
//       'vin': _controllers['vin']!.text,
//       'kilometrage': _controllers['kilometrage']!.text,
//       'nombre_de_place': _controllers['nbrPlace']!.text,
//       'boite_de_vitesse': _controllers['boiteVitesse']!.text,
//       'nombre_de_porte': _controllers['nbrePort']!.text,
//       'annee': _controllers['year']!.text,
//       'puissance': _controllers['puissance_dni']!.text,
//       'puissance_fiscale': _controllers['puissance_fiscal']!.text,
//       'type_carburant': _controllers['type_de_carburant']!.text,
//       'consommation': _controllers['cosommation']!.text,
//       'couleur_interieur': _controllers['couleur_interieur']!.text,
//       'couleur_exterieur': _controllers['couleur_exterieur']!.text,
//       'type_vehicule': _controllers['type_vehicule']!.text,
//       'niveau_equipement': _controllers['niveu_equipement']!.text,
//       'marque': selectedMarque,
//       'modele': selectedModele,
//       'model_id': selectedBrandId,
//       'crit_airs': _controllers['crit_airs']!.text,
//       'annonces': annonces
//     };

//     try {
//       final response = await _apiAnnonce.sendAnnonce(formData);
//       print("Annonce envoyée avec succès : ${response.body}");
//     } catch (e) {
//       print("Erreur lors de l'envoi de l'annonce : $e");
//     }

//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Résumé des informations"),
//           content: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: formData.entries.map((entry) {
//                 return Text("${entry.key}: ${entry.value}");
//               }).toList(),
//             ),
//           ),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//               child: Text("OK"),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
