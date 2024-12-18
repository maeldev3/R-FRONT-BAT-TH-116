import 'package:automoto/widgets/annonce/filtre/list_brand.dart';
import 'package:flutter/material.dart';

Widget buildFilterSection({
  required String title,
  required Widget content,
  required IconData icon,
  required bool isSectionVisible,
  required Function() toggleVisibility,
  required String toggleText, // Nouveau paramètre pour le texte
}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    elevation: 2,
    margin: EdgeInsets.symmetric(vertical: 8.0),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.black),
              SizedBox(width: 8.0),
              Text(title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13.0,
                  )),
            ],
          ),
          SizedBox(height: 16.0),
          content,
          SizedBox(height: 16.0),
          // Afficher le texte passé en paramètre
          GestureDetector(
            onTap: toggleVisibility,
            child: Text(
              toggleText, // Utilisation du texte dynamique
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ],
      ),
    ),
  );
}

void showModelSelection(
    BuildContext context, List<String> models, Function(String?) onChanged) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (BuildContext context) {
      return ModelSelectionBottomSheet(
        models: models,
        onChanged: onChanged,
      );
    },
  );
}

Widget buildVignette(int value, Color color, selectedVignette) {
  return GestureDetector(
    // onTap: () {
    //   setState(() {
    //     selectedVignette = value;
    //   });
    // },
    child: CircleAvatar(
      radius: 15,
      backgroundColor: color,
      child: selectedVignette == value
          ? Icon(Icons.check, color: Colors.white, size: 18)
          : Text(
              value.toString(),
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
    ),
  );
}

Widget buildInputField(String hintText) {
  return Expanded(
    child: TextField(
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.0),
      ),
      keyboardType: TextInputType.number,
    ),
  );
}

// Fonction de filtre des marques et modèles
Widget buildModelMarqueFilter({
  required String label,
  required String? value,
  required List<String> items,
  required IconData icon,
  required Function(String?) onChanged,
  required BuildContext context,
}) {
  return GestureDetector(
    onTap: () => showModelSelection(
        context, items, onChanged), // Appel de la fonction showModelSelection
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value ?? '',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Icon(icon, color: Colors.white70),
        ],
      ),
    ),
  );
}

Widget buildColorButton(String label, Color color, String? selectedColor,
    Function(String) onPressed) {
  bool isSelected =
      selectedColor == label; // Vérifie si le bouton est sélectionné
  return OutlinedButton(
    style: OutlinedButton.styleFrom(
      side: BorderSide(color: Colors.grey.shade300, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      backgroundColor: isSelected
          ? color.withOpacity(0.2) // Fond différent pour le bouton sélectionné
          : Colors.grey.shade100, // Fond par défaut
      padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
    ),
    onPressed: () {
      onPressed(label); // Met à jour la couleur sélectionnée
    },
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color, // La couleur réelle affichée dans le cercle
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 8.0),
        Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.grey.shade700,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 12.0,
          ),
        ),
      ],
    ),
  );
}

// Widget buildColorButton(String label, Color color, String? selectedColor,
//     Function(String) onPressed) {
//   bool isSelected =
//       selectedColor == label; // Vérifie si le bouton est sélectionné
//   return OutlinedButton(
//     style: OutlinedButton.styleFrom(
//       side: BorderSide(color: Colors.grey.shade300, width: 1.5),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
//       backgroundColor: isSelected
//           ? Colors.black // Fond noir si sélectionné
//           : Colors.grey.shade100, // Fond par défaut
//       padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
//     ),
//     onPressed: () {
//       onPressed(label); // Met à jour la couleur sélectionnée
//     },
//     child: Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Container(
//           width: 14,
//           height: 14,
//           decoration: BoxDecoration(
//             color: isSelected
//                 ? Colors.white // Cercle blanc si sélectionné
//                 : color, // Couleur normale sinon
//             shape: BoxShape.circle,
//           ),
//         ),
//         SizedBox(width: 8.0),
//         Text(
//           label,
//           style: TextStyle(
//             color: isSelected
//                 ? Colors.white // Texte blanc si sélectionné
//                 : Colors.grey.shade700, // Texte normal sinon
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//             fontSize: 12.0,
//           ),
//         ),
//       ],
//     ),
//   );
// }

Widget buildFilterChips(List<String> items, Function(String) onPressed) {
  return Wrap(
    spacing: 6.0, // Espacement horizontal entre les Chips
    runSpacing: 3.0, // Espacement vertical entre les lignes de Chips
    children: items.map((item) {
      return GestureDetector(
        onTap: () =>
            onPressed(item), // Utilisation de onTap au lieu de onPressed
        child: Chip(
          label: Text(
            item,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 11.0, // Taille de la police ajustée
            ),
          ),
          backgroundColor: Colors.grey.shade200, // Couleur de fond
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50), // Bordure ovale
          ),
          padding: const EdgeInsets.symmetric(
            vertical: 0.0, // Espacement vertical interne (hauteur)
            horizontal: 10.0, // Espacement horizontal interne (largeur)
          ),
        ),
      );
    }).toList(),
  );
}

Widget buildFilterChipsList(List<String> items, Function(String) onPressed,
    List<String> selectedItems) {
  return Wrap(
    spacing: 6.0, // Espacement horizontal entre les Chips
    runSpacing: 3.0, // Espacement vertical entre les lignes de Chips
    children: items.map((item) {
      bool isSelected =
          selectedItems.contains(item); // Vérifie si l'élément est sélectionné
      return GestureDetector(
        onTap: () =>
            onPressed(item), // Appelle la fonction de gestion des clics
        child: Chip(
          label: Text(
            item,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Colors.black87, // Texte blanc si sélectionné
              fontSize: 11.0, // Taille de la police ajustée
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          backgroundColor: isSelected
              ? Colors.black // Fond noir si sélectionné
              : Colors.grey.shade200, // Fond par défaut sinon
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50), // Bordure ovale
          ),
          padding: const EdgeInsets.symmetric(
            vertical: 0.0, // Espacement vertical interne (hauteur)
            horizontal: 10.0, // Espacement horizontal interne (largeur)
          ),
        ),
      );
    }).toList(),
  );
}

// Widget pour les prix
Widget priceChip(String label, bool isSelected) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
    decoration: BoxDecoration(
      color: isSelected ? Colors.black : Colors.grey.shade200,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Container(
          height: 4,
          width: 60,
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    ),
  );
}

// Widget pour les filtres sous forme de Chip
Widget filterChip(String label, {IconData? icon, Color? iconColor}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(20.0),
    ),
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 16.0, color: iconColor ?? Colors.black),
          SizedBox(width: 4.0),
        ],
        Text(
          label,
          style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
        ),
      ],
    ),
  );
}

// Widget pour les sous-titres
Widget buildSectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Text(
      title,
      style: TextStyle(
        fontSize: 14.0,
        // fontWeight: FontWeight.bold,
      ),
    ),
  );
}
