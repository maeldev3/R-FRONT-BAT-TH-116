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
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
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

// Widget buildFilterChips(List<String> items) {
//   return Wrap(
//     spacing: 6.0, // Espacement horizontal entre les Chips
//     runSpacing: 2.0, // Espacement vertical entre les lignes de Chips
//     children: items
//         .map((item) => Chip(
//               label: Text(
//                 item,
//                 style: const TextStyle(
//                   color: Colors.black87,
//                   fontSize: 12.0, // Taille de la police ajustée
//                 ),
//               ),
//               backgroundColor: Colors.grey.shade200, // Couleur de fond
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(50), // Bordure ovale
//               ),
//               padding: const EdgeInsets.symmetric(
//                 vertical: 2.0, // Espacement vertical interne (hauteur)
//                 horizontal: 10.0, // Espacement horizontal interne (largeur)
//               ),
//             ))
//         .toList(),
//   );
// }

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

Widget buildColorButton(label, color, Function(String) onPressed) {
  return OutlinedButton(
    style: OutlinedButton.styleFrom(
      side: BorderSide(color: Colors.grey.shade300, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      backgroundColor: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
    ),
    onPressed: () =>
        onPressed(label), // Appel de la fonction pour ajouter l'élément
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 8.0),
        Text(
          label,
          style: TextStyle(
            color: Colors.black,
            fontSize: 12.0,
          ),
        ),
      ],
    ),
  );
}

Widget buildFilterChips(List<String> items, Function(String) onPressed) {
  return Wrap(
    spacing: 6.0, // Espacement horizontal entre les Chips
    runSpacing: 2.0, // Espacement vertical entre les lignes de Chips
    children: items.map((item) {
      return GestureDetector(
        onTap: () =>
            onPressed(item), // Utilisation de onTap au lieu de onPressed
        child: Chip(
          label: Text(
            item,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 12.0, // Taille de la police ajustée
            ),
          ),
          backgroundColor: Colors.grey.shade200, // Couleur de fond
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50), // Bordure ovale
          ),
          padding: const EdgeInsets.symmetric(
            vertical: 2.0, // Espacement vertical interne (hauteur)
            horizontal: 10.0, // Espacement horizontal interne (largeur)
          ),
        ),
      );
    }).toList(),
  );
}



// Widget buildColorButton(String label, Color color) {
//   return OutlinedButton(
//     style: OutlinedButton.styleFrom(
//       side: BorderSide(color: Colors.grey.shade300, width: 1.5),
//       shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(
//               30.0)), // Ajustement pour une forme plus ovale
//       backgroundColor: Colors.white,
//       padding: EdgeInsets.symmetric(
//           horizontal: 16.0,
//           vertical: 8.0), // Augmentation de la hauteur pour plus de forme ovale
//     ),
//     onPressed: () {},
//     child: Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Container(
//           width:
//               16, // Augmentation de la taille du cercle pour plus de visibilité
//           height: 16,
//           decoration: BoxDecoration(
//             color: color,
//             shape: BoxShape.circle,
//           ),
//         ),
//         SizedBox(width: 12.0), // Augmenter l'espace entre le cercle et le texte
//         Text(
//           label,
//           style: TextStyle(
//             color: Colors.black,
//             fontSize:
//                 14.0, // Légèrement plus grand pour correspondre à la taille du bouton
//           ),
//         ),
//       ],
//     ),
//   );
// }

