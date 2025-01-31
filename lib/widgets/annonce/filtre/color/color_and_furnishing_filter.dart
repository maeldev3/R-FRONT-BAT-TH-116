// import 'package:flutter/material.dart';

// class FilterService {
//   // Méthode pour ajouter ou retirer un élément d'une liste
//   bool toggleItem(List<String> list, String item) {
//     if (list.contains(item)) {
//       list.remove(item);
//       return false; // Retourne false si l'élément a été supprimé
//     } else {
//       list.add(item);
//       return true; // Retourne true si l'élément a été ajouté
//     }
//   }

//   // Méthode pour appliquer la logique spécifique basée sur le type
//   void manageFilter({
//     required String type,
//     required String item,
//     required List<String> exteriorColors,
//     required List<String> interiorColors,
//     required List<String> garniture,
//     required List<String> emissionC02,
//     required VoidCallback fetchAnnonces,
//     required VoidCallback scrollToEnd,
//     ValueSetter<String?>?
//         setSelectedColor, // Optionnel pour gérer la couleur sélectionnée
//   }) {
//     switch (type) {
//       case 'exterieur':
//         bool isAdded = toggleItem(exteriorColors, item);
//         setSelectedColor?.call(isAdded ? item : null);
//         break;

//       case 'interieur':
//         bool isAdded = toggleItem(interiorColors, item);
//         setSelectedColor?.call(isAdded ? item : null);
//         break;

//       case 'garniture':
//         toggleItem(garniture, item);
//         break;

//       case 'emission_co2':
//         toggleItem(emissionC02, item);
//         print('Emission CO2 : $item');
//         break;

//       default:
//         print('Type inconnu : $type');
//     }

//     fetchAnnonces(); // Actualiser les données après modification
//     scrollToEnd(); // Optionnel : faire défiler vers le bas
//   }
// }
