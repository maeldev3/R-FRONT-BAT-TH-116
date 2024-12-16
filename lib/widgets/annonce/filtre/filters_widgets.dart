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

// void showModelSelection(
//     BuildContext context, List<String> models, Function(String?) onChanged) {
//   showModalBottomSheet(
//     context: context,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//     ),
//     builder: (BuildContext context) {
//       return StatefulBuilder(
//         builder: (BuildContext context, setState) {
//           TextEditingController searchController = TextEditingController();
//           List<String> filteredModels = models;

//           // Fonction pour filtrer les modèles selon la recherche
//           void filterModels(String query) {
//             setState(() {
//               filteredModels = models
//                   .where((model) =>
//                       model.toLowerCase().contains(query.toLowerCase()))
//                   .toList();
//             });
//           }

//           return Container(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Bar de recherche et bouton de fermeture
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Barre de recherche
//                     Expanded(
//                       child: TextField(
//                         controller: searchController,
//                         onChanged: filterModels,
//                         decoration: InputDecoration(
//                           hintText: 'Rechercher marque ou modèle...',
//                           prefixIcon: Icon(Icons.search),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(8.0),
//                           ),
//                         ),
//                       ),
//                     ),
//                     // Bouton de fermeture
//                     // IconButton(
//                     //   icon: Icon(Icons.close),
//                     //   onPressed: () {
//                     //     Navigator.pop(context);
//                     //   },
//                     // ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 // Liste des modèles filtrée
//                 ListView.builder(
//                   shrinkWrap: true,
//                   itemCount: filteredModels.length,
//                   itemBuilder: (BuildContext context, int index) {
//                     return ListTile(
//                       leading: const Icon(Icons.directions_car),
//                       title: Text(filteredModels[index]),
//                       trailing: Icon(Icons.arrow_forward), // Flèche
//                       onTap: () {
//                         onChanged(filteredModels[index]);
//                         Navigator.pop(context);
//                       },
//                     );
//                   },
//                 ),
//               ],
//             ),
//           );
//         },
//       );
//     },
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
                  fontSize: 14,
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

Widget buildColorButton(String label, Color color) {
  return OutlinedButton(
    style: OutlinedButton.styleFrom(
      side: BorderSide(color: Colors.grey.shade300, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      backgroundColor: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
    ),
    onPressed: () {},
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
            // fontWeight: FontWeight.w500,
            fontSize: 12.0,
          ),
        ),
      ],
    ),
  );
}
