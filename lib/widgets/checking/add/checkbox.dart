import 'package:flutter/material.dart';

class StaticCheckboxes extends StatefulWidget {
  @override
  _StaticCheckboxesState createState() => _StaticCheckboxesState();
}

class _StaticCheckboxesState extends State<StaticCheckboxes> {
  // Liste des couleurs disponibles
  final List<String> colorOptions = ['Red', 'Green', 'Yellow'];
  // Ensemble pour stocker les couleurs sélectionnées
  Set<String> selectedColors = {};

  void _updateColor(String color, bool isChecked) {
    setState(() {
      if (isChecked) {
        selectedColors.add(color);
      } else {
        selectedColors.remove(color);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Checkboxes Statique'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: colorOptions.map((color) {
            return CheckboxListTile(
              title: Text(color),
              value: selectedColors.contains(color),
              onChanged: (bool? isChecked) {
                if (isChecked != null) {
                  _updateColor(color, isChecked);
                }
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
