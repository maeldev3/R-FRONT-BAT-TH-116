import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData prefixIcon;
  final bool isRequired;
  final TextInputType? keyboardType;

  const CustomTextFormField({
    Key? key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.prefixIcon,
    this.isRequired = false,
    this.keyboardType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(prefixIcon),
        border: const OutlineInputBorder(),
      ),
      validator: isRequired
          ? (value) =>
              value == null || value.isEmpty ? 'Ce champ est requis' : null
          : null,
    );
  }
}
