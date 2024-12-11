import 'package:automoto/screens/annonce/step/vehicule/dropdownfield.dart';
import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/vehucle/add/consommation.dart';
import 'package:automoto/widgets/vehucle/add/typevender.dart';
import 'package:automoto/widgets/vehucle/add/data/consommation/consommation.dart';
import 'package:automoto/widgets/vehucle/add/data/typevendeur/typevendeur.dart';
import 'package:flutter/material.dart';

String? selectedConsommation;

class DescriptionAnnonce extends StatefulWidget {
  // final TextEditingController titleController;
  final TextEditingController priceController;
  // final TextEditingController indicateurPriceController;
  final TextEditingController descriptionController;
  final TextEditingController transcationTypeController;
  // final TextEditingController typeVenderController;
  final GlobalKey<FormState> formKey;
  const DescriptionAnnonce({
    // required this.titleController,
    required this.priceController,
    // required this.indicateurPriceController,
    required this.descriptionController,
    required this.transcationTypeController,
    // required this.typeVenderController,
    required this.formKey,
    Key? key,
  }) : super(key: key);

  @override
  _AnnonceStepState createState() => _AnnonceStepState();
}

class _AnnonceStepState extends State<DescriptionAnnonce> {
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
      key: widget.formKey,
      child: Column(
        children: [
          // Titre Field
          // CustomeFieldVehiculeAnnonce(
          //   controller: widget.titleController,
          //   label: "Quel est le titre de l/'annonce",
          //   required: true, // Le champ est requis (avec étoile)
          //   validator: (value) => _validateField(value, 'Titre'),
          // ),

          // Prix Field
          CustomeFieldVehiculeAnnonce(
            controller: widget.priceController,
            label: 'Votre prix de vente',
            required: true, // Le champ est requis (avec étoile)
            validator: (value) => _validateField(value, 'Prix'),
          ),

          // Description Field
          CustomeFieldVehiculeAnnonce(
            controller: widget.descriptionController,
            label: 'Description de l\'annonce',
            required: true, // Le champ est requis (avec étoile)
            validator: (value) => _validateField(value, 'Description'),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Type de l'annonce",
                style: TextStyle(
                  fontSize: 12,
                  // fontWeight: FontWeight.bold,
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
            ],
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
