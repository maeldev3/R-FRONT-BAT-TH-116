import 'package:automoto/models/filter_item.dart';
import 'package:flutter/material.dart';

class MaRecherche extends StatelessWidget {
  final String title;
  // final List<String> items;
  final List<FilterItem> items; // Mise à jour ici

  final ScrollController scrollController;
  final Function(FilterItem) onItemDeleted;
  final String emptyMessage; // Message pour les listes vides
  final Color dividerColor; // Couleur de la ligne

  const MaRecherche({
    Key? key,
    required this.title,
    required this.items,
    required this.scrollController,
    required this.onItemDeleted,
    this.emptyMessage = 'Aucun filtre sélectionné.',
    this.dividerColor = Colors.grey,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Titre
        Padding(
          padding: const EdgeInsets.only(bottom: 2.0),
          child: Text(
            '$title (${items.length}):',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),

        // Liste horizontale des filtres ou message vide
        if (items.isNotEmpty)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            controller: scrollController,
            child: Wrap(
              spacing: 8.0,
              children: items.map((item) {
                return Chip(
                  label: Text(
                    item!.name!,
                    style: const TextStyle(fontSize: 14.0),
                  ),
                  deleteIcon: const Icon(Icons.close),
                  onDeleted: () => onItemDeleted(item),
                  backgroundColor:
                      Colors.grey.shade200, // Couleur personnalisée
                  elevation: 2, // Ombre
                );
              }).toList(),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline,
                  color: Colors.grey,
                  size: 18,
                ),
                const SizedBox(width: 8.0),
                Text(
                  emptyMessage,
                  style: const TextStyle(
                    fontSize: 12.0,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

        // Ligne horizontale (HR)
        Padding(
          padding: const EdgeInsets.only(top: 2.0),
          child: Divider(
            thickness: 1.5,
            color: dividerColor,
            indent: 16.0,
            endIndent: 16.0,
          ),
        ),
      ],
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:automoto/models/filter_item.dart';
// class MaRecherche extends StatelessWidget {
//   final String title;
//   final List<FilterItem> items;
//   final ScrollController scrollController;
//   final Function(FilterItem) onItemDeleted;
//   final String emptyMessage;
//   final Color dividerColor;

//   const MaRecherche({
//     Key? key,
//     required this.title,
//     required this.items,
//     required this.scrollController,
//     required this.onItemDeleted,
//     this.emptyMessage = 'Aucun filtre sélectionné.',
//     this.dividerColor = Colors.grey,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return CustomScrollView(
//       controller: scrollController,
//       slivers: [
//         SliverToBoxAdapter(
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 2.0),
//             child: Text(
//               '$title (${items.length}):',
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black87,
//               ),
//             ),
//           ),
//         ),
//         if (items.isNotEmpty)
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 8.0),
//               child: Wrap(
//                 spacing: 8.0,
//                 children: items.map((item) {
//                   return Chip(
//                     label: Text(
//                       item.name!,
//                       style: const TextStyle(fontSize: 14.0),
//                     ),
//                     deleteIcon: const Icon(Icons.close),
//                     onDeleted: () => onItemDeleted(item),
//                     backgroundColor: Colors.grey.shade200,
//                     elevation: 2,
//                   );
//                 }).toList(),
//               ),
//             ),
//           )
//         else
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(vertical: 16.0),
//               child: Row(
//                 children: [
//                   const Icon(
//                     Icons.info_outline,
//                     color: Colors.grey,
//                     size: 18,
//                   ),
//                   const SizedBox(width: 8.0),
//                   Text(
//                     emptyMessage,
//                     style: const TextStyle(
//                       fontSize: 12.0,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         SliverToBoxAdapter(
//           child: Padding(
//             padding: const EdgeInsets.only(top: 2.0),
//             child: Divider(
//               thickness: 1.5,
//               color: dividerColor,
//               indent: 16.0,
//               endIndent: 16.0,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
