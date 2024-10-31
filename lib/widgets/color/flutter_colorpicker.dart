import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class ColorPickerDemo extends StatefulWidget {
  final TextEditingController
      couleurController; // Ajoutez le contrôleur de couleur

  ColorPickerDemo({required this.couleurController}); // Constructeur

  @override
  _ColorPickerDemoState createState() => _ColorPickerDemoState();
}

class _ColorPickerDemoState extends State<ColorPickerDemo> {
  Color _selectedColor = Colors.white; // Couleur par défaut

  void _pickColor(BuildContext context) async {
    Color? pickedColor = await showDialog<Color>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Choisissez une couleur'),
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: _selectedColor,
            onColorChanged: (color) => setState(() => _selectedColor = color),
            showLabel: true,
            pickerAreaHeightPercent: 0.8,
          ),
        ),
        actions: [
          TextButton(
            child: Text('Sélectionner'),
            onPressed: () {
              // Mettre à jour le contrôleur de couleur avec la couleur sélectionnée
              widget.couleurController.text =
                  '#${_selectedColor.value.toRadixString(16).substring(2)}';
              Navigator.of(context).pop(_selectedColor);
            },
          ),
          TextButton(
            child: Text('Annuler'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () => _pickColor(context),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(4),
          ),
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Center(
            child: Text(
              'Couleur: ${widget.couleurController.text.isEmpty ? 'Aucune couleur sélectionnée' : widget.couleurController.text}',
              style: TextStyle(color: _selectedColor),
            ),
          ),
        ),
      ),
    );
  }
}
