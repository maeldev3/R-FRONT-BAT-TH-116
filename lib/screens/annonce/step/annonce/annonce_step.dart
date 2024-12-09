import 'package:automoto/screens/annonce/step/vehicule/dropdownfield.dart';
import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/vehucle/add/consommation.dart';
import 'package:automoto/widgets/vehucle/add/typevender.dart';
import 'package:automoto/widgets/vehucle/consommation/consommation.dart';
import 'package:automoto/widgets/vehucle/typevendeur/typevendeur.dart';
import 'package:flutter/material.dart';

String? selectedConsommation;

class AnnonceStep extends StatefulWidget {
  final TextEditingController titleController;
  final TextEditingController priceController;
  final TextEditingController indicateurPriceController;
  final TextEditingController descriptionController;
  final TextEditingController transcationTypeController;
  final TextEditingController typeVenderController;
  const AnnonceStep({
    required this.titleController,
    required this.priceController,
    required this.indicateurPriceController,
    required this.descriptionController,
    required this.transcationTypeController,
    required this.typeVenderController,
    Key? key,
  }) : super(key: key);

  @override
  _AnnonceStepState createState() => _AnnonceStepState();
}

class _AnnonceStepState extends State<AnnonceStep> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _validateField(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer $fieldName';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Titre Field
          CustomeFieldVehiculeAnnonce(
            controller: widget.titleController,
            label: 'Titre',
            validator: (value) => _validateField(value, 'Titre'),
          ),

          // Prix Field
          CustomeFieldVehiculeAnnonce(
            controller: widget.priceController,
            label: 'Prix',
            validator: (value) => _validateField(value, 'Prix'),
          ),

          // Description Field
          CustomeFieldVehiculeAnnonce(
            controller: widget.descriptionController,
            label: 'Description',
            validator: (value) => _validateField(value, 'Description'),
          ),

          // Transaction Type Dropdown
          CustomDropdown(
            value: widget.transcationTypeController.text.isNotEmpty
                ? widget.transcationTypeController.text
                : null,
            hintText: 'Sélectionnez une option',
            labelText: 'Type de transaction',
            items: const [
              DropdownMenuItem(
                value: 'depot',
                child: Text('Deposer'),
              ),
              DropdownMenuItem(
                value: 'achat',
                child: Text('Vendre'),
              ),
              DropdownMenuItem(
                value: 'echange',
                child: Text('Echanger'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                widget.transcationTypeController.text = value ?? '';
              });
            },
          ),

          const SizedBox(height: 10),

          CustomDropdown(
            value: widget.indicateurPriceController.text.isNotEmpty
                ? widget.indicateurPriceController.text
                : null,
            hintText: 'Sélectionnez un indicateur de prix',
            labelText: 'Indicateur de prix',
            items: const [
              DropdownMenuItem(
                value: 'Offre équitable',
                child: Text('Offre équitable'),
              ),
              DropdownMenuItem(
                value: 'Bonne Affaire',
                child: Text('Bonne Affaire'),
              ),
              DropdownMenuItem(
                value: 'Très bonne Affaire',
                child: Text('Très bonne Affaire'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                widget.indicateurPriceController.text = value ?? '';
              });
            },
          ),

          const SizedBox(height: 10),

          Typevender(
            selectedEnergy: selectedConsommation,
            energies: data_vender,
            onChanged: (value) {
              setState(() {
                selectedConsommation = value;
                widget.typeVenderController.text = selectedConsommation ?? '';
              });
            },
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
