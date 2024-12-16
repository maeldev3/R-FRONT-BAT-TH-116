import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomeFieldAnnonce extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String idErr;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  const CustomeFieldAnnonce({
    required this.controller,
    required this.labelText,
    required this.idErr,
    this.inputFormatters,
    this.validator,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: controller,
          inputFormatters: inputFormatters,
          decoration: InputDecoration(
            labelText: labelText,
            errorStyle: TextStyle(color: Colors.red),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0), // Rayon des coins
              borderSide: BorderSide(
                color: Colors.grey, // Couleur de la bordure par défaut
                width: 1.5, // Épaisseur de la bordure
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(
                color: Colors.blue, // Couleur de la bordure en focus
                width: 2.0,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(
                color: Colors.red, // Couleur de la bordure en cas d'erreur
                width: 1.5,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(
                color: Colors.red, // Couleur en focus avec une erreur
                width: 2.0,
              ),
            ),
          ),
          validator: (value) {
            final error = validator?.call(value);
            if (error != null) {
              print('Erreur dans $idErr: $error');
            }
            return error;
          },
        ),
        SizedBox(height: 8.0), // Espacement entre les champs si besoin
      ],
    );
  }
}
