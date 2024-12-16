import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:flutter/material.dart';

String? selectedConsommation;

class DescriptionAnnonce extends StatefulWidget {
  final TextEditingController priceController;
  final TextEditingController descriptionController;
  final GlobalKey<FormState> formKey;
  const DescriptionAnnonce({
    required this.priceController,
    required this.descriptionController,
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

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
