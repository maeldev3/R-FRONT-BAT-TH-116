// import 'package:automoto/screens/annonce/step/annonce/annonce_step.dart';
// import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
// import 'package:automoto/widgets/vehucle/add/select_brand_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class CreateAnnonceScreen extends StatefulWidget {
//   @override
//   _CreateAnnonceScreenState createState() => _CreateAnnonceScreenState();
// }

// class _CreateAnnonceScreenState extends State<CreateAnnonceScreen> {
//   int _currentStep = 0;

//   final TextEditingController _immatriculationController =
//       TextEditingController();
//   final TextEditingController _vinController = TextEditingController();
//   final TextEditingController _moteurController = TextEditingController();
//   final TextEditingController _kilometrageController = TextEditingController();
//   final TextEditingController _titleController = TextEditingController();
//   final TextEditingController _priceController = TextEditingController();
//   final TextEditingController _typePortController = TextEditingController();
//   final TextEditingController _puissanceFiscalController =
//       TextEditingController();
//   final TextEditingController _nbrPlaceController = TextEditingController();
//   final TextEditingController _boiteVitesseController = TextEditingController();

//   String? selectedMarque;
//   String? selectedBrandId;
//   String? selectedModele;

//   String? _selectedType;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Créer une Annonce'),
//       ),
//       body: Stepper(
//         type: StepperType.vertical,
//         currentStep: _currentStep,
//         onStepContinue: () {
//           if (_currentStep < 4) {
//             setState(() {
//               _currentStep++;
//             });
//           } else {
//             // Envoi du formulaire
//             if (_validateForm()) {
//               print("Formulaire soumis !");
//             }
//           }
//         },
//         onStepCancel: () {
//           if (_currentStep > 0) {
//             setState(() {
//               _currentStep--;
//             });
//           }
//         },
//         steps: [
//           Step(
//             title: Row(
//               children: [
//                 Icon(Icons.directions_car, color: Colors.blue),
//                 SizedBox(width: 8),
//                 Text('Information vehicule'),
//               ],
//             ),
//             content: AnnonceStep(
//                 titleController: _titleController,
//                 priceController: _priceController,
//                 indicateurPriceController: _priceController,
//                 descriptionController: _priceController),
//             isActive: _currentStep >= 0,
//           ),
//           // Step 2: Choix du type de véhicule
//           Step(
//             title: Row(
//               children: [
//                 Icon(Icons.category, color: Colors.blue),
//                 SizedBox(width: 8),
//                 Text('Type Véhicule'),
//               ],
//             ),
//             content: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text('Type de véhicule',
//                     style:
//                         TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                 SizedBox(height: 8),
//                 Row(
//                   children: ['Moto', 'Voiture'].map((type) {
//                     return Expanded(
//                       child: RadioListTile<String>(
//                         title: Text(type),
//                         value: type,
//                         groupValue: _selectedType,
//                         onChanged: (value) {
//                           setState(() {
//                             _selectedType = value!;
//                           });
//                         },
//                       ),
//                     );
//                   }).toList(),
//                 ),
//                 if (_selectedType == null)
//                   Padding(
//                     padding: const EdgeInsets.only(top: 8.0),
//                     child: Text(
//                       'Veuillez choisir un type',
//                       style: TextStyle(color: Colors.red, fontSize: 12),
//                     ),
//                   ),
//               ],
//             ),
//             isActive: _currentStep >= 1,
//           ),

//           // Step 3: Informations complémentaires
//           Step(
//             title: Row(
//               children: [
//                 Icon(Icons.directions_car, color: Colors.blue),
//                 SizedBox(width: 8),
//                 Text('Véhicule'),
//               ],
//             ),
//             content: Column(
//               children: [
//                 SelectBrandModel(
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
//                   onBrandIdSelected: (modele) {
//                     setState(() {
//                       selectedBrandId = modele;
//                     });
//                   },
//                 ),

//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CustomeFieldVehiculeAnnonce(
//                       controller: _kilometrageController,
//                       label: 'Kilométrage',
//                       inputType: TextInputType.number,
//                       inputFormatters: [
//                         FilteringTextInputFormatter.digitsOnly,
//                       ],
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Veuillez entrer le kilométrage';
//                         }
//                         if (int.tryParse(value) == null) {
//                           return 'Veuillez entrer un nombre valide';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(width: 10), // Espacement vertical entre les champs
//                     CustomeFieldVehiculeAnnonce(
//                       controller: _moteurController,
//                       label: 'Moteur',
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Veuillez entrer le type de moteur';
//                         }
//                         return null;
//                       },
//                     ),
//                   ],
//                 ),

//                 // Champ pour le kilométrage et le type de moteur
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     CustomeFieldVehiculeAnnonce(
//                       controller: _typePortController,
//                       label: 'Nombre port',
//                       inputType: TextInputType.number,
//                       inputFormatters: [
//                         FilteringTextInputFormatter.digitsOnly,
//                       ],
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Veuillez entrer le type port';
//                         }
//                         if (int.tryParse(value) == null) {
//                           return 'Veuillez entrer un nombre valide';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(width: 10),
//                     CustomeFieldVehiculeAnnonce(
//                       controller: _puissanceFiscalController,
//                       label: 'Puissance fiscal',
//                       inputType: TextInputType.number,
//                       inputFormatters: [
//                         FilteringTextInputFormatter.digitsOnly,
//                       ],
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Veuillez entrer puissance fiscal';
//                         }
//                         if (int.tryParse(value) == null) {
//                           return 'Veuillez entrer un nombre valide';
//                         }
//                         return null;
//                       },
//                     ),
//                   ],
//                 ),

//                 // Champ pour le kilométrage et le type de moteur
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     CustomeFieldVehiculeAnnonce(
//                       controller: _nbrPlaceController,
//                       label: 'Nombre de place',
//                       inputType: TextInputType.number,
//                       inputFormatters: [
//                         FilteringTextInputFormatter.digitsOnly,
//                       ],
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Veuillez entrer Nombre de place';
//                         }
//                         if (int.tryParse(value) == null) {
//                           return 'Veuillez entrer un nombre valide';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(width: 10),
//                     DropdownButtonFormField<String>(
//                       value: _boiteVitesseController.text.isNotEmpty
//                           ? _boiteVitesseController.text
//                           : null,
//                       decoration: InputDecoration(
//                         labelText: 'Boite de vitesse',
//                         filled: true,
//                         // fillColor: Colors.grey[100],
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                       items: [
//                         DropdownMenuItem(
//                           value: 'Automatique',
//                           child: Text('Automatique'),
//                         ),
//                         DropdownMenuItem(
//                           value: 'Manuelle',
//                           child: Text('Manuelle'),
//                         ),
//                       ],
//                       onChanged: (value) {
//                         setState(() {
//                           _boiteVitesseController.text = value!;
//                         });
//                       },
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Veuillez choisir un type de boite de vitesse';
//                         }
//                         return null;
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             isActive: _currentStep >= 2,
//           ),
//           // Step 4: Informations sur l'annonce
//           Step(
//             title: Row(
//               children: [
//                 Icon(Icons.settings, color: Colors.blue),
//                 SizedBox(width: 8),
//                 Text('Equipement'),
//               ],
//             ),
//             content: AnnonceStep(
//                 titleController: _titleController,
//                 priceController: _priceController,
//                 indicateurPriceController: _priceController,
//                 descriptionController: _priceController),
//             isActive: _currentStep >= 3,
//           ),

//           Step(
//             title: Row(
//               children: [
//                 Icon(Icons.settings, color: Colors.blue),
//                 SizedBox(width: 8),
//                 Text('optionEquipement'),
//               ],
//             ),
//             content: AnnonceStep(
//                 titleController: _titleController,
//                 priceController: _priceController,
//                 indicateurPriceController: _priceController,
//                 descriptionController: _priceController),
//             isActive: _currentStep >= 4,
//           ),

//           // Step 5: Localisation
//           Step(
//             title: Text('Localisation'),
//             content: Column(
//               children: [
//                 Text('Ajoutez une carte ici ou un sélecteur d\'adresse'),
//               ],
//             ),
//             isActive: _currentStep >= 5,
//           ),
//         ],
//       ),
//     );
//   }

//   bool _validateForm() {
//     // Ajoutez vos validations ici
//     return true;
//   }
// }

import 'package:automoto/screens/annonce/step/vehicule/all_equipement.dart';
import 'package:automoto/screens/annonce/step/vehicule/consomation_vehicule.dart';
import 'package:automoto/screens/annonce/step/vehicule/infogeneralvehicul.dart';
import 'package:automoto/screens/annonce/step/vehicule/map_annonce_vehicule.dart';
import 'package:flutter/material.dart';
import 'package:automoto/screens/annonce/step/vehicule/other_infos_vehicule.dart';
import 'package:automoto/screens/annonce/step/vehicule/type_vehicule_step.dart';
import 'package:automoto/widgets/vehucle/add/energie.dart';
import 'package:automoto/widgets/vehucle/add/energy_selection.dart';
import 'package:automoto/screens/annonce/step/annonce/annonce_step.dart';
import 'package:automoto/screens/annonce/step/vehicule/ImatriculationVehicule.dart';
import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/vehucle/add/select_brand_model.dart';

class CreateAnnonceScreen extends StatefulWidget {
  @override
  _CreateAnnonceScreenState createState() => _CreateAnnonceScreenState();
}

class _CreateAnnonceScreenState extends State<CreateAnnonceScreen> {
  int _currentStep = 0;
  bool isLoading = false; // Variable pour suivre l'état de chargement
  List<Map<String, String>> annonces = []; // Liste pour stocker les annonces

  final Map<String, TextEditingController> _controllers = {
    'immatriculation': TextEditingController(),
    'vin': TextEditingController(),
    'moteur': TextEditingController(),
    'kilometrage': TextEditingController(),
    'title': TextEditingController(),
    'price': TextEditingController(),
    'typePort': TextEditingController(),
    'puissanceFiscal': TextEditingController(),
    'nbrPlace': TextEditingController(),
    'boiteVitesse': TextEditingController(),
    'nbrePort': TextEditingController(),
    'year': TextEditingController(),
    'puissance_dni': TextEditingController(),
    'puissance_fiscal': TextEditingController(),
    'type_de_carburant': TextEditingController(),
    'cosommation': TextEditingController(),
    'couleur_interieur': TextEditingController(),
    'couleur_exterieur': TextEditingController(),
    'type_vehicule': TextEditingController(),
    'niveu_equipement': TextEditingController(),
    'description': TextEditingController(),
    'indicateur_price': TextEditingController(),
    'type_de_vender': TextEditingController(),
    'trasaction_type': TextEditingController(),
  };

  String? _selectedType;
  String? selectedMarque, selectedBrandId, selectedModele;
  List<Step>? _steps;

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _steps = _generateSteps(); // Générer une seule fois.
  }

  List<Step> _generateSteps() {
    return [
      _buildStep(
        title: _buildStepTitle(Icons.assignment, 'Immatriculation', 0),
        content: ImatriculationVehicule(
          immatriculationController: _controllers['immatriculation']!,
          vinController: _controllers['vin']!,
        ),
        isActive: _currentStep >= 0,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.two_wheeler, 'Type Véhicule', 1),
        content: TypeVehiculeStep(
          selectedType: _selectedType,
          onTypeSelected: (type) {
            setState(() {
              _selectedType = type;
            });
          },
        ),
        isActive: _currentStep >= 1,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.directions_car, 'Vehicule', 2),
        content: _buildVehicleDetails(),
        isActive: _currentStep >= 2,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.directions_car, 'Vehicule 1', 3),
        content: OtherInfosVehicule(
          kilometrageController: _controllers['kilometrage']!,
          numberPlaceController: _controllers['nbrPlace']!,
          numberPrtController: _controllers['nbrePort']!,
          puissanceController: _controllers['puissance_dni']!,
          puissanceFiscalController: _controllers['puissance_fiscal']!,
        ),
        isActive: _currentStep >= 3,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.directions_car, 'Vehicule 2', 4),
        content: ConsomationVehicule(
          consommationcontroller: _controllers['cosommation']!,
          couleurExterieurController: _controllers['couleur_interieur']!,
          couleurInterieurController: _controllers['couleur_exterieur']!,
          typeVehiculeController: _controllers['type_vehicule']!,
          niveauEquipementController: _controllers['niveu_equipement']!,
        ),
        isActive: _currentStep >= 4,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.settings, 'Équipement', 5),
        content: AllEquipement(
          onSelectionChanged: (selectedEquipments) {
            print(selectedEquipments);
          },
        ),
        isActive: _currentStep >= 5,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.description, 'Annonce', 6),
        content: AnnonceStep(
            titleController: _controllers['title']!,
            priceController: _controllers['price']!,
            indicateurPriceController: _controllers['indicateur_price']!,
            descriptionController: _controllers['description']!,
            transcationTypeController: _controllers['trasaction_type']!,
            typeVenderController: _controllers['type_de_vender']!),
        isActive: _currentStep >= 6,
      ),
      // _buildStep(
      //   title: _buildStepTitle(Icons.map, 'Localisation', 7),
      //   content: MapAddressPicker(), // Ajoutez votre composant ici
      //   isActive: _currentStep >= 6,
      // ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer une Annonce')),
      body: Stepper(
        type: StepperType.vertical,
        currentStep: _currentStep,
        onStepContinue: _handleStepContinue,
        onStepCancel: _handleStepCancel,
        steps: _generateSteps(),
        controlsBuilder: (context, details) {
          final isLastStep = _currentStep == (_generateSteps().length - 1);

          return Row(
            children: [
              if (!isLastStep)
                ElevatedButton(
                  onPressed: details.onStepContinue,
                  child: const Text("Continuer"),
                ),
              if (isLastStep)
                ElevatedButton(
                  onPressed: _submitForm,
                  child: const Text("Envoyer"),
                ),
              TextButton(
                onPressed: details.onStepCancel,
                child: const Text("Retour"),
              ),
            ],
          );
        },
      ),
    );
  }

  void _handleStepContinue() {
    if (_currentStep < _generateSteps().length - 1) {
      setState(() {
        _currentStep++;
      });
    } else {
      _submitForm();
    }
  }

  void _handleStepCancel() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  Step _buildStep(
      {required Widget title,
      required Widget content,
      required bool isActive}) {
    return Step(
      title: title,
      content: content,
      isActive: isActive,
      state: isActive ? StepState.editing : StepState.indexed,
    );
  }

  // Widget _buildStepTitle(IconData icon, String text, int index) {
  //   final isActive = _currentStep == index;
  //   return Container(
  //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
  //     decoration: BoxDecoration(
  //       color: isActive ? Colors.green.withOpacity(0.1) : Colors.grey.shade100,
  //       borderRadius: BorderRadius.circular(8),
  //       border: Border.all(
  //         color: isActive ? Colors.green : Colors.grey.shade300,
  //         width: 1,
  //       ),
  //     ),
  //     child: Row(
  //       children: [
  //         Icon(icon, color: isActive ? Colors.green : Colors.grey),
  //         const SizedBox(width: 8),
  //         Text(
  //           text,
  //           style: TextStyle(
  //             color: isActive ? Colors.green : Colors.grey,
  //             fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildStepTitle(IconData icon, String text, int index) {
    final isActive = _currentStep == index;

    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? Colors.green : Colors.grey.shade300,
          ),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: isActive ? Colors.green : Colors.grey,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  bool _validateForm() {
    return true;
  }

  Widget _buildVehicleDetails() {
    return Column(
      children: [
        SelectBrandModel(
          onBrandSelected: (marque) => setState(() => selectedMarque = marque),
          onModelSelected: (modele) => setState(() => selectedModele = modele),
          onBrandIdSelected: (id) => setState(() => selectedBrandId = id),
        ),
        const SizedBox(height: 10),
        Infogeneralvehicul(
          yearController: _controllers['year']!,
          boiteVitessController: _controllers['boiteVitesse']!,
          typedecarburantController: _controllers['type_de_carburant']!,
        )
      ],
    );
  }

  void _submitForm() {
    // Récupérer les informations saisies dans les champs de texte
    final formData = {
      'Immatriculation': _controllers['immatriculation']!.text,
      'VIN': _controllers['vin']!.text,
      'Moteur': _controllers['moteur']!.text,
      'Kilométrage': _controllers['kilometrage']!.text,
      'Nombre de Place': _controllers['nbrPlace']!.text,
      'Boite de Vitesse': _controllers['boiteVitesse']!.text,
      'Nombre de Porte': _controllers['nbrePort']!.text,
      'Année': _controllers['year']!.text,
      'Puissance DNI': _controllers['puissance_dni']!.text,
      'Puissance Fiscal': _controllers['puissance_fiscal']!.text,
      'Type de Carburant': _controllers['type_de_carburant']!.text,
      'Consommation': _controllers['cosommation']!.text,
      'Couleur Intérieure': _controllers['couleur_interieur']!.text,
      'Couleur Extérieure': _controllers['couleur_exterieur']!.text,
      'Type de Véhicule': _controllers['type_vehicule']!.text,
      'Niveau Équipement': _controllers['niveu_equipement']!.text,
      'Marque': selectedMarque,
      'Modèle': selectedModele,
      'ID Marque': selectedBrandId,
      '_selectedType': _selectedType,
      //annonces
      'indicateur_price': _controllers['indicateur_price']?.text,
      'description': _controllers['description']?.text,
      'trasaction_type': _controllers['trasaction_type']?.text,
      'type_de_vender': _controllers['type_de_vender']?.text,
      'Title': _controllers['title']!.text,
      'Prix': _controllers['price']!.text,
    };

    final nouvelleAnnonce = {
      'indicateur_price': _controllers['indicateur_price']?.text ?? '',
      'description': _controllers['description']?.text ?? '',
      'trasaction_type': _controllers['trasaction_type']?.text ?? '',
      'type_de_vender': _controllers['type_de_vender']?.text ?? '',
      'Title': _controllers['title']!.text,
      'Prix': _controllers['price']!.text,
    };

    // Ajoutez la nouvelle annonce dans le tableau
    annonces.add(nouvelleAnnonce);

    // Affichage des informations dans la console (vous pouvez l'afficher dans un widget ou l'envoyer à un backend)
    print("Form Data: $formData");
    print("annonces: $annonces");
    // Optionnel: Si vous voulez afficher ces informations dans un dialogue ou un autre widget, vous pouvez les utiliser ici
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Résumé des informations"),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: formData.entries.map((entry) {
                return Text("${entry.key}: ${entry.value}");
              }).toList(),
            ),
          ),
          actions: <Widget>[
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
  }
}
