import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/vehucle/add/data/energie.dart';
import 'package:automoto/widgets/vehucle/add/energy_selection.dart';
import 'package:automoto/widgets/vehucle/add/select_brand_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Infogeneralvehicul extends StatefulWidget {
  // final TextEditingController immatriculationController;
  // final String brandController;
  // final String modelController;
  // final String brandIdController;
  final TextEditingController yearController;
  final TextEditingController boiteVitessController;
  final TextEditingController typedecarburantController;
  final TextEditingController dateEncirculationController;
  final TextEditingController controllerTechniqueController;

  const Infogeneralvehicul({
    // required this.immatriculationController,
    // required this.brandController,
    // required this.modelController,
    // required this.brandIdController,
    required this.yearController,
    required this.boiteVitessController,
    required this.typedecarburantController,
    required this.dateEncirculationController,
    required this.controllerTechniqueController,
    Key? key,
  }) : super(key: key);

  @override
  _ImatriculationVehiculeState createState() => _ImatriculationVehiculeState();
}

class _ImatriculationVehiculeState extends State<Infogeneralvehicul> {
  String? selectedEnergy;
  late String selectedBrand;
  late String selectedModel;
  late String selectedBrandId;

  @override
  void initState() {
    super.initState();
    // selectedBrand = widget.brandController ?? '';
    // selectedModel = widget.modelController ?? '';
    // selectedBrandId = widget.brandIdController ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // const SizedBox(height: 5),
        // CustomeFieldVehiculeAnnonce(
        //   controller: widget.immatriculationController,
        //   label: 'Numéro d’immatriculation',
        //   required: true,
        //   validator: (String? value) {
        //     if (value == null || value.trim().isEmpty) {
        //       return 'Veuillez entrer l\'immatriculation';
        //     }
        //     if (!RegExp(r'^[A-Z]{2}-\d{3}-[A-Z]{2}$')
        //         .hasMatch(value.toUpperCase())) {
        //       return 'Format invalide. Exemple : AB-123-CD';
        //     }
        //     return null;
        //   },
        // ),
        // const SizedBox(height: 5),
        // SelectBrandModel(
        //   onBrandSelected: (marque) {
        //     setState(() {
        //       selectedBrand = marque ?? ''; // Utiliser une chaîne vide si null
        //     });
        //   },
        //   onModelSelected: (modele) {
        //     setState(() {
        //       selectedModel = modele ?? ''; // Utiliser une chaîne vide si null
        //     });
        //   },
        //   onBrandIdSelected: (id) {
        //     setState(() {
        //       selectedBrandId = id ?? ''; // Utiliser une chaîne vide si null
        //     });
        //   },
        // ),
        CustomeFieldVehiculeAnnonce(
          controller: widget.yearController,
          label: 'Année modèle',
          inputType:
              TextInputType.datetime, // Change to datetime for date input
          validator: (String? value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer l\'année du modèle';
            }
            // Vérifier que l'année est un nombre valide
            final int? year = int.tryParse(value);
            if (year == null) {
              return 'Veuillez entrer une année valide';
            }
            final currentYear = DateTime.now().year;
            // Vérifier que l'année ne dépasse pas l'année actuelle
            if (year > currentYear) {
              return 'L\'année ne peut pas être supérieure à l\'année actuelle';
            }
            return null; // Si aucune erreur, retourner null
          },
        ),
        const SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: widget.dateEncirculationController,
          label: 'Date de 1ère mise en circulation',
          inputType: TextInputType.number,
        ),
        const SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: widget.controllerTechniqueController,
          label: 'Date de fin de validité du contrôle technique',
          inputType: TextInputType.number,
        ),
        const SizedBox(height: 5),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Label pour les boutons radio
            Text(
              'Boîte de vitesse',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),

            // Première option Radio
            RadioListTile<String>(
              title: Text('Automatique'),
              value: 'Automatique',
              groupValue: widget.boiteVitessController.text.isNotEmpty
                  ? widget.boiteVitessController.text
                  : null,
              onChanged: (value) {
                setState(() {
                  widget.boiteVitessController.text = value ?? '';
                });
              },
            ),

            // Deuxième option Radio
            RadioListTile<String>(
              title: Text('Manuelle'),
              value: 'Manuelle',
              groupValue: widget.boiteVitessController.text.isNotEmpty
                  ? widget.boiteVitessController.text
                  : null,
              onChanged: (value) {
                setState(() {
                  widget.boiteVitessController.text = value ?? '';
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 5),
        EnergySelection(
          selectedEnergy: selectedEnergy,
          energies: data_energies,
          onChanged: (value) {
            setState(() {
              selectedEnergy = value;
              widget.typedecarburantController.text = selectedEnergy ?? '';
            });
          },
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}

// Classe pour le TextInputFormatter personnalisé
class _DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Si la longueur de la saisie est 2 (mois complet), ajoutez un slash
    if (newValue.text.length == 2 && !oldValue.text.contains('/')) {
      // Ajouter un slash après les deux premiers chiffres (mois)
      String newText = newValue.text.substring(0, 2) + '/';
      return TextEditingValue(
        text: newText,
        selection: TextSelection.collapsed(offset: newText.length),
      );
    }
    return newValue;
  }
}
