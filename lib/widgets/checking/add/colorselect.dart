import 'package:flutter/material.dart';

class ColorSelectionGrid extends StatefulWidget {
  final List<String> colorOptions;
  final String? selectedColor;
  final Function(String) onColorSelected;

  ColorSelectionGrid({
    required this.colorOptions,
    required this.selectedColor,
    required this.onColorSelected,
  });

  @override
  _ColorSelectionGridState createState() => _ColorSelectionGridState();
}

class _ColorSelectionGridState extends State<ColorSelectionGrid> {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10.0,
      runSpacing: 10.0,
      children: widget.colorOptions.map((color) {
        final isSelected = widget.selectedColor == color;
        return GestureDetector(
          onTap: () {
            widget.onColorSelected(color);
            setState(() {}); // Met à jour l'affichage de la sélection
          },
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _getColorFromString(color),
              border: Border.all(
                color: isSelected ? Colors.black : Colors.transparent,
                width: 2.0,
              ),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Checkbox(
                value: isSelected,
                onChanged: (bool? value) {
                  if (value == true) {
                    widget.onColorSelected(color);
                  }
                  setState(() {});
                },
                activeColor: Colors.white,
                checkColor: Colors.black,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  // Gérer à la fois les couleurs hexadécimales et les noms de couleurs prédéfinis
  Color _getColorFromString(String colorString) {
    if (colorString.startsWith('#')) {
      return Color(_getColorFromHex(colorString));
    } else {
      return _getPredefinedColor(colorString) ?? Colors.grey;
    }
  }

  // Fonction pour convertir une couleur hexadécimale en int
  int _getColorFromHex(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF' + hexColor; // Ajoute l'opacité maximale si manquante
    }
    return int.parse(hexColor, radix: 16);
  }

  // Fonction pour obtenir les couleurs Flutter prédéfinies
  Color? _getPredefinedColor(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'red':
        return Colors.red;
      case 'blue':
        return Colors.blue;
      case 'green':
        return Colors.green;
      case 'yellow':
        return Colors.yellow;
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      // Ajoutez d'autres couleurs prédéfinies si nécessaire
      default:
        return null;
    }
  }
}
