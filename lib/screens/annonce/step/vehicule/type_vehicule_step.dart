import 'package:flutter/material.dart';

class TypeVehiculeStep extends StatefulWidget {
  final String? selectedType;
  final ValueChanged<String?> onTypeSelected;
  final GlobalKey<FormState> formKey; // Clé globale pour le formulaire

  const TypeVehiculeStep({
    required this.selectedType,
    required this.onTypeSelected,
    required this.formKey,
    Key? key,
  }) : super(key: key);

  @override
  _TypeVehiculeStepState createState() => _TypeVehiculeStepState();
}

class _TypeVehiculeStepState extends State<TypeVehiculeStep> {
  @override
  Widget build(BuildContext context) {
    return Form(
        key: widget.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: ['Moto', 'Voiture'].map((type) {
                return Expanded(
                  child: RadioListTile<String>(
                    title: Text(
                      type,
                      style: TextStyle(fontSize: 12),
                    ),
                    value: type,
                    groupValue: widget.selectedType,
                    onChanged: (String? value) {
                      widget.onTypeSelected(value);
                    },
                  ),
                );
              }).toList(),
            ),
            if (widget.selectedType == null)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: const Text(
                  'Veuillez choisir un type',
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
          ],
        ));
  }
}
