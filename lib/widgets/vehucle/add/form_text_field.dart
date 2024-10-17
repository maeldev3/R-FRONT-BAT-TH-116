import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FormTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType? inputType;
  final List<String>? validators;

  FormTextField({
    required this.controller,
    required this.label,
    this.inputType,
    this.validators,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        inputFormatters: inputType == TextInputType.number
            ? [FilteringTextInputFormatter.digitsOnly]
            : null,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (validators != null &&
              validators!.contains('required') &&
              (value == null || value.isEmpty)) {
            return 'Veuillez entrer $label';
          }
          if (validators!.contains('year')) {
            int? year = int.tryParse(value!);
            int currentYear = DateTime.now().year;
            if (year == null || year < 1700 || year > currentYear) {
              return 'Année invalide';
            }
          }
          return null;
        },
      ),
    );
  }
}
