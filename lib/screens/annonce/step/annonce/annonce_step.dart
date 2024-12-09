import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/annonce/cutome_field_annonce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AnnonceStep extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController priceController;
  final TextEditingController indicateurPriceController;
  final TextEditingController descriptionController;
  const AnnonceStep({
    required this.titleController,
    required this.priceController,
    required this.indicateurPriceController,
    required this.descriptionController,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomeFieldVehiculeAnnonce(
          controller: titleController,
          label: 'Titre',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer Titre';
            }
            return null;
          },
        ),
        CustomeFieldVehiculeAnnonce(
          controller: priceController,
          label: 'Prix',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer Prix';
            }
            return null;
          },
        ),
        CustomeFieldVehiculeAnnonce(
          controller: indicateurPriceController,
          label: 'Indicateur de prix',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer l\'immatriculation';
            }
            return null;
          },
        ),
        CustomeFieldVehiculeAnnonce(
          controller: descriptionController,
          label: 'description',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer description';
            }
            return null;
          },
        ),
      ],
    );
  }
}
