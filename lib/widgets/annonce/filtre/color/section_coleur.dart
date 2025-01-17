// import 'package:flutter/material.dart';

// class ColorFilterSection extends StatelessWidget {
//   final String title;
//   final bool isSectionVisible;
//   final Function(String, String) addTabToItems;
//   final VoidCallback navigateToColorSelection;
//   final VoidCallback navigateToColorInterieur;
//   final List<Widget> Function(List<String>, Function(String)) buildFilterChips;
//   final Widget Function(String, Color, String, Function(String))
//       buildColorButton;
//   final String selectedColor;

//   const ColorFilterSection({
//     Key? key,
//     required this.title,
//     required this.isSectionVisible,
//     required this.addTabToItems,
//     required this.navigateToColorSelection,
//     required this.navigateToColorInterieur,
//     required this.buildFilterChips,
//     required this.buildColorButton,
//     required this.selectedColor,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 8),
//         Text("La couleur de l'exterieur"),
//         if (isSectionVisible)
//           Container(
//             margin: const EdgeInsets.only(top: 8.0),
//             padding: const EdgeInsets.symmetric(vertical: 8.0),
//             alignment: Alignment.topLeft,
//             child: Wrap(
//               spacing: 8.0,
//               runSpacing: 4.0,
//               children: [
//                 buildColorButton("Noir", Colors.black, selectedColor,
//                     (color) => addTabToItems(color, 'exterieur')),
//                 buildColorButton("Gris", Colors.grey, selectedColor,
//                     (color) => addTabToItems(color, 'exterieur')),
//                 buildColorButton("Argent", Colors.blueGrey, selectedColor,
//                     (color) => addTabToItems(color, 'exterieur')),
//                 buildColorButton("Blanc", Colors.white, selectedColor,
//                     (color) => addTabToItems(color, 'exterieur')),
//                 buildColorButton("Bleu", Colors.blue, selectedColor,
//                     (color) => addTabToItems(color, 'exterieur')),
//                 InkWell(
//                   onTap: navigateToColorSelection,
//                   child: Container(
//                     margin: const EdgeInsets.only(top: 14.0),
//                     child: const Text(
//                       'Plus',
//                       style: TextStyle(color: Colors.blue, fontSize: 11),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         const SizedBox(height: 8),
//         Text("Peinture"),
//         // buildFilterChips(["Métallisé"], addTabToItems),
//         const SizedBox(height: 10),
//         Text("La couleur de l'intérieur"),
//         if (isSectionVisible)
//           Container(
//             margin: const EdgeInsets.only(top: 8.0),
//             padding: const EdgeInsets.symmetric(vertical: 8.0),
//             alignment: Alignment.topLeft,
//             child: Wrap(
//               spacing: 8.0,
//               runSpacing: 4.0,
//               children: [
//                 buildColorButton(
//                     "Fauve",
//                     const Color(0xFFC19A6B),
//                     selectedColor,
//                     (color) => addTabToItems(color, 'interieur')),
//                 buildColorButton(
//                     "Ivoire",
//                     const Color(0xFFFFFFF0),
//                     selectedColor,
//                     (color) => addTabToItems(color, 'interieur')),
//                 buildColorButton(
//                     "Marron",
//                     const Color(0xFFA52A2A),
//                     selectedColor,
//                     (color) => addTabToItems(color, 'interieur')),
//                 buildColorButton(
//                     "Rouge",
//                     const Color(0xFFFF0000),
//                     selectedColor,
//                     (color) => addTabToItems(color, 'interieur')),
//                 buildColorButton(
//                     "Beige",
//                     const Color(0xFFFFE4C4),
//                     selectedColor,
//                     (color) => addTabToItems(color, 'interieur')),
//                 InkWell(
//                   onTap: navigateToColorInterieur,
//                   child: Container(
//                     margin: const EdgeInsets.only(top: 14.0),
//                     child: const Text(
//                       'Plus',
//                       style: TextStyle(color: Colors.blue, fontSize: 11),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//       ],
//     );
//   }
// }
