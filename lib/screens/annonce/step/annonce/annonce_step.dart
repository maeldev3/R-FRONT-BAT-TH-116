// import 'package:automoto/screens/annonce/step/vehicule/dropdownfield.dart';
// import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
// import 'package:automoto/widgets/vehucle/add/typevender.dart';
// import 'package:automoto/widgets/vehucle/add/data/typevendeur/typevendeur.dart';
// import 'package:flutter/material.dart';

// String? selectedConsommation;

// final GlobalKey<FormState> _annonceStepFormKey = GlobalKey<FormState>();

// class AnnonceStep extends StatefulWidget {
//   final TextEditingController titleController;
//   final TextEditingController indicateurPriceController;
//   final TextEditingController typeVenderController;
//   const AnnonceStep({
//     required this.titleController,
//     required this.indicateurPriceController,
//     required this.typeVenderController,
//     Key? key,
//   }) : super(key: key);

//   @override
//   _AnnonceStepState createState() => _AnnonceStepState();
// }

// class _AnnonceStepState extends State<AnnonceStep> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

//   String? _validateField(String? value, String fieldName) {
//     if (value == null || value.isEmpty) {
//       return 'Veuillez entrer $fieldName';
//     }
//     return null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: _annonceStepFormKey,
//       child: Column(
//         children: [
//           // Titre Field
//           CustomeFieldVehiculeAnnonce(
//             controller: widget.titleController,
//             label: "Quel est le titre de l'annonce",
//             required: true, // Le champ est requis (avec étoile)
//             validator: (value) => _validateField(value, 'Titre'),
//           ),

//           const SizedBox(height: 10),
//           const SizedBox(height: 10),

//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 0.0),
//             decoration: BoxDecoration(
//               color: Color(0xFFE7E0E8), // Couleur de fond du champ
//               borderRadius: BorderRadius.circular(10), // Bords arrondis
//               border: Border.all(
//                 color: Colors.grey.shade300, // Bordure de champ
//                 width: 1,
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Text(
//                 //   'Indicateur de prix',
//                 //   style: TextStyle(
//                 //     fontSize: 12,
//                 //     color: Colors.black,
//                 //   ),
//                 // ),
//                 CustomDropdown(
//                   value: widget.indicateurPriceController.text.isNotEmpty
//                       ? widget.indicateurPriceController.text
//                       : null,
//                   hintText: 'Sélectionnez un indicateur de prix',
//                   labelText: 'Indicateur de prix',
//                   items: const [
//                     DropdownMenuItem(
//                       value: 'Offre équitable',
//                       child: Text(
//                         'Offre équitable',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                     DropdownMenuItem(
//                       value: 'Bonne Affaire',
//                       child: Text(
//                         'Bonne Affaire',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                     DropdownMenuItem(
//                       value: 'Très bonne Affaire',
//                       child: Text(
//                         'Très bonne Affaire',
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                   ],
//                   onChanged: (value) {
//                     setState(() {
//                       widget.indicateurPriceController.text = value ?? '';
//                     });
//                   },
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: 15),

//           Typevender(
//             selectedEnergy: selectedConsommation,
//             energies: data_vender,
//             onChanged: (value) {
//               setState(() {
//                 selectedConsommation = value;
//                 widget.typeVenderController.text = selectedConsommation ?? '';
//               });
//             },
//           ),

//           const SizedBox(height: 20),
//         ],
//       ),
//     );
//   }
// }

import 'package:automoto/screens/annonce/step/vehicule/dropdownfield.dart';
import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/vehucle/add/typevender.dart';
import 'package:automoto/widgets/vehucle/add/data/typevendeur/typevendeur.dart';
import 'package:flutter/material.dart';

String? selectedtypeVendeur;
String? _typeVenderError; // State variable for error message

class AnnonceStep extends StatefulWidget {
  final TextEditingController titleController;
  final TextEditingController indicateurPriceController;
  final TextEditingController typeVenderController;
  final TextEditingController transcationTypeController;
  final TextEditingController contredemandeTypeController;
  final GlobalKey<FormState> formKey; // Clé globale pour le formulaire

  const AnnonceStep({
    required this.titleController,
    required this.indicateurPriceController,
    required this.typeVenderController,
    required this.transcationTypeController,
    required this.contredemandeTypeController,
    required this.formKey,
    Key? key,
  }) : super(key: key);

  @override
  _AnnonceStepState createState() => _AnnonceStepState();
}

class _AnnonceStepState extends State<AnnonceStep> {
  String? _validateField(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer $fieldName';
    }
    return null;
  }

  // Validate TypeVender Field
  void _validateTypeVender() {
    if (selectedtypeVendeur == null || selectedtypeVendeur!.isEmpty) {
      setState(() {
        _typeVenderError = 'Veuillez sélectionner un type de vendeur';
      });
    } else {
      setState(() {
        _typeVenderError = null; // Clear error if valid
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          // Titre Field
          CustomeFieldVehiculeAnnonce(
            controller: widget.titleController,
            label: "Quel est le titre de l'annonce",
            required: true,
            validator: (value) => _validateField(value, 'Titre'),
          ),

          const SizedBox(height: 10),

          // Indicateur de prix avec Dropdown
          Container(
            padding: const EdgeInsets.symmetric(vertical: 0.0),
            decoration: BoxDecoration(
              color: const Color(0xFFE7E0E8),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.grey.shade300,
                width: 1,
              ),
            ),
            child: CustomDropdown(
              value: widget.indicateurPriceController.text.isNotEmpty
                  ? widget.indicateurPriceController.text
                  : null,
              hintText: 'Sélectionnez un indicateur de prix',
              labelText: 'Indicateur de prix',
              items: const [
                DropdownMenuItem(
                  value: 'Offre équitable',
                  child:
                      Text('Offre équitable', style: TextStyle(fontSize: 14)),
                ),
                DropdownMenuItem(
                  value: 'Bonne Affaire',
                  child: Text('Bonne Affaire', style: TextStyle(fontSize: 14)),
                ),
                DropdownMenuItem(
                  value: 'Très bonne Affaire',
                  child: Text('Très bonne Affaire',
                      style: TextStyle(fontSize: 14)),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  widget.indicateurPriceController.text = value ?? '';
                });
              },
            ),
          ),

          const SizedBox(height: 15),

          // TypeVender Field with Error Handling
          Typevender(
            selectedEnergy: selectedtypeVendeur,
            data: data_vender,
            onChanged: (value) {
              setState(() {
                selectedtypeVendeur = value;
                widget.typeVenderController.text = selectedtypeVendeur ?? '';
                _validateTypeVender(); // Validate on change
              });
            },
            errorText: _typeVenderError, // Pass error to the widget
          ),
          const SizedBox(height: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Type de l'annonce",
                style: TextStyle(
                  fontSize: 12,
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.transcationTypeController.text = 'depot';
                      });
                    },
                    child: Row(
                      children: [
                        Radio<String>(
                          value: 'depot',
                          groupValue: widget.transcationTypeController.text,
                          onChanged: (value) {
                            setState(() {
                              widget.transcationTypeController.text =
                                  value ?? '';
                            });
                          },
                        ),
                        const Text('Offre'),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.transcationTypeController.text = 'achat';
                      });
                    },
                    child: Row(
                      children: [
                        Radio<String>(
                          value: 'achat',
                          groupValue: widget.transcationTypeController.text,
                          onChanged: (value) {
                            setState(() {
                              widget.transcationTypeController.text =
                                  value ?? '';
                            });
                          },
                        ),
                        const Text('Demande'),
                      ],
                    ),
                  ),
                ],
              ),
              if (widget.transcationTypeController.text == 'achat') ...[
                CustomeFieldVehiculeAnnonce(
                  controller: widget.contredemandeTypeController,
                  label: "Contre cette demande",
                  required: true,
                  validator: (value) =>
                      _validateField(value, 'Contre cette demande'),
                ),
              ],
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
