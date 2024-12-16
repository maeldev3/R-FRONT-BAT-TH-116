import 'package:flutter/material.dart';

class ColorSelectionPage extends StatefulWidget {
  @override
  _ColorSelectionPageState createState() => _ColorSelectionPageState();
}

class _ColorSelectionPageState extends State<ColorSelectionPage> {
  String? searchQuery;
  final List<Map<String, dynamic>> colors = [
    {'name': 'Argent', 'color': Colors.grey.shade300},
    {'name': 'Beige', 'color': Colors.brown.shade100},
    {'name': 'Blanc', 'color': Colors.white},
    {'name': 'Bleu', 'color': Colors.blue},
    {'name': 'Bronze', 'color': Colors.brown},
    {'name': 'Brun', 'color': Colors.brown.shade800},
    {'name': 'Gris', 'color': Colors.grey},
    {'name': 'Jaune', 'color': Colors.yellow},
    {'name': 'Mauve', 'color': Colors.purple},
    {'name': 'Noir', 'color': Colors.black},
    {'name': 'Or', 'color': Colors.amber},
    {'name': 'Orange', 'color': Colors.orange},
    {'name': 'Rouge', 'color': Colors.red},
    {'name': 'Vert', 'color': Colors.green},
  ];

  // Liste pour stocker les couleurs sélectionnées
  List<String> selectedColors = [];

  List<Map<String, dynamic>> get filteredColors {
    if (searchQuery == null || searchQuery!.isEmpty) {
      return colors;
    }
    return colors
        .where((color) =>
            color['name'].toLowerCase().contains(searchQuery!.toLowerCase()))
        .toList();
  }

  void resetSelection() {
    setState(() {
      selectedColors.clear();
      searchQuery = null;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Text(
              'Additif de Couleur',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: "Chercher",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: filteredColors.map((color) {
                  return CheckboxListTile(
                    title: Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          margin: EdgeInsets.only(right: 16),
                          decoration: BoxDecoration(
                            color: color['color'],
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                        ),
                        Text(
                          color['name'],
                          style: TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    value: selectedColors.contains(color['name']),
                    onChanged: (bool? isChecked) {
                      setState(() {
                        if (isChecked == true) {
                          selectedColors.add(color['name']);
                        } else {
                          selectedColors.remove(color['name']);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: resetSelection,
                  icon: Icon(Icons.cancel,
                      color: Colors.white), // Icône pour Annuler
                  label: Text(
                    "Annuler",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey, // Couleur de fond gris
                    padding: EdgeInsets.symmetric(
                        vertical: 10, horizontal: 15), // Espacement
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8), // Coins arrondis
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Couleurs sélectionnées : ${selectedColors.join(', ')}",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w400),
                        ),
                      ),
                    );
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.check, color: Colors.white), // Icône pour OK
                  label: Text(
                    "OK",
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, // Couleur de fond bleu
                    padding: EdgeInsets.symmetric(
                        vertical: 12, horizontal: 20), // Espacement
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8), // Coins arrondis
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Center(
              child: Text(
                "Couleurs sélectionnées : ${selectedColors.join(', ')}",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class ColorSelectionPage extends StatefulWidget {
//   @override
//   _ColorSelectionPageState createState() => _ColorSelectionPageState();
// }

// class _ColorSelectionPageState extends State<ColorSelectionPage> {
//   String? searchQuery;
//   final List<Map<String, dynamic>> colors = [
//     {'name': 'Argent', 'color': Colors.grey.shade300},
//     {'name': 'Beige', 'color': Colors.brown.shade100},
//     {'name': 'Blanc', 'color': Colors.white},
//     {'name': 'Bleu', 'color': Colors.blue},
//     {'name': 'Bronze', 'color': Colors.brown},
//     {'name': 'Brun', 'color': Colors.brown.shade800},
//     {'name': 'Gris', 'color': Colors.grey},
//     {'name': 'Jaune', 'color': Colors.yellow},
//     {'name': 'Mauve', 'color': Colors.purple},
//     {'name': 'Noir', 'color': Colors.black},
//     {'name': 'Or', 'color': Colors.amber},
//     {'name': 'Orange', 'color': Colors.orange},
//     {'name': 'Rouge', 'color': Colors.red},
//     {'name': 'Vert', 'color': Colors.green},
//   ];

//   List<String> selectedColors = [];

//   List<Map<String, dynamic>> get filteredColors {
//     if (searchQuery == null || searchQuery!.isEmpty) {
//       return colors;
//     }
//     return colors
//         .where((color) =>
//             color['name'].toLowerCase().contains(searchQuery!.toLowerCase()))
//         .toList();
//   }

//   void resetSelection() {
//     setState(() {
//       selectedColors.clear();
//       searchQuery = null;
//     });
//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 30),
//             Text(
//               'Additif de Couleur',
//               style: TextStyle(fontSize: 20),
//             ),
//             const SizedBox(height: 16),
//             TextField(
//               decoration: InputDecoration(
//                 labelText: "Chercher",
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(),
//               ),
//               onChanged: (value) {
//                 setState(() {
//                   searchQuery = value;
//                 });
//               },
//             ),
//             SizedBox(height: 16),
//             Expanded(
//               child: ListView(
//                 children: filteredColors.map((color) {
//                   return CheckboxListTile(
//                     title: Row(
//                       children: [
//                         Container(
//                           width: 24,
//                           height: 24,
//                           margin: EdgeInsets.only(right: 16),
//                           decoration: BoxDecoration(
//                             color: color['color'],
//                             shape: BoxShape.circle,
//                             border: Border.all(color: Colors.grey.shade300),
//                           ),
//                         ),
//                         Text(
//                           color['name'],
//                           style: TextStyle(
//                             fontSize: 14,
//                           ),
//                         ),
//                       ],
//                     ),
//                     value: selectedColors.contains(color['name']),
//                     onChanged: (bool? isChecked) {
//                       setState(() {
//                         if (isChecked == true) {
//                           selectedColors.add(color['name']);
//                         } else {
//                           selectedColors.remove(color['name']);
//                         }
//                       });
//                     },
//                   );
//                 }).toList(),
//               ),
//             ),
//             SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 ElevatedButton.icon(
//                   onPressed: resetSelection,
//                   icon: Icon(Icons.cancel,
//                       color: Colors.white), // Icône pour Annuler
//                   label: Text(
//                     "Annuler",
//                     style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.white),
//                   ),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey, // Couleur de fond gris
//                     padding: EdgeInsets.symmetric(
//                         vertical: 10, horizontal: 15), // Espacement
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8), // Coins arrondis
//                     ),
//                   ),
//                 ),
//                 ElevatedButton.icon(
//                   onPressed: () {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           "Couleurs sélectionnées : ${selectedColors.join(', ')}",
//                           style: TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.w400),
//                         ),
//                       ),
//                     );
//                     Navigator.pop(context);
//                   },
//                   icon: Icon(Icons.check, color: Colors.white), // Icône pour OK
//                   label: Text(
//                     "OK",
//                     style: TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.white),
//                   ),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue, // Couleur de fond bleu
//                     padding: EdgeInsets.symmetric(
//                         vertical: 12, horizontal: 20), // Espacement
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8), // Coins arrondis
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//             Center(
//               child: Text(
//                 "Couleurs sélectionnées : ${selectedColors.join(', ')}",
//                 style: TextStyle(fontSize: 18),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// void showColorSelectionDialog(BuildContext context) {
//   showDialog(
//     context: context,
//     builder: (context) {
//       return AlertDialog(
//         shape: RoundedRectangleBorder(
//           borderRadius:
//               BorderRadius.circular(15), // Coins arrondis pour le dialog
//         ),
//         title: Text("Sélectionner une couleur"),
//         content: ColorSelectionPage(),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             child: Text("Fermer"),
//           ),
//         ],
//       );
//     },
//   );
// }
