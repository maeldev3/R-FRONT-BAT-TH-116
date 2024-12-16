// import 'package:flutter/material.dart';
// import 'package:automoto/widgets/annonce/filtre/filters_widgets.dart'; // Assurez-vous d'importer le bon fichier

// class FiltersPage extends StatefulWidget {
//   const FiltersPage({Key? key}) : super(key: key);

//   @override
//   _FiltersPageState createState() => _FiltersPageState();
// }

// class _FiltersPageState extends State<FiltersPage> {
//   bool isAlarmSelected = false;
//   bool isAntiDemarrageSelected = false;
//   RangeValues _priceRange = const RangeValues(1000, 10000);
//   bool isSectionVisible = true;
//   bool isConsommationSectionVisible = true;
//   String? _selectedModel;
//   String? _selectedBrand;
//   String? _selectedLocation;
//   String? _selectedPayment;

//   final List<String> _models = ['SUV', 'Berline', 'Moto'];
//   final List<String> _brands = ['Toyota', 'BMW', 'Harley-Davidson'];
//   final List<String> _locations = ['Paris', 'Lyon', 'Marseille'];
//   final List<String> _payments = ['Espèces', 'Carte', 'Virement'];

//   List<String> selectedColors = []; // Liste pour les couleurs sélectionnées
//   List<String> selectedEmissions =
//       []; // Liste pour les émissions Euro sélectionnées

//   int _totalResults = 54;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           '$_totalResults Résultats',
//           style: const TextStyle(
//             color: Colors.black,
//             fontSize: 14,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         iconTheme: const IconThemeData(color: Colors.black),
//         leading: IconButton(
//           icon: const Icon(Icons.close),
//           onPressed: () {
//             Navigator.of(context).pop();
//           },
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh, color: Colors.black),
//             onPressed: () {
//               setState(() {
//                 isAlarmSelected = false;
//                 isAntiDemarrageSelected = false;
//                 _priceRange = const RangeValues(1000, 10000);
//                 _selectedModel = null;
//                 _selectedBrand = null;
//                 _selectedLocation = null;
//                 _selectedPayment = null;
//                 selectedColors
//                     .clear(); // Réinitialiser les couleurs sélectionnées
//                 selectedEmissions
//                     .clear(); // Réinitialiser les émissions sélectionnées
//               });
//             },
//             tooltip: 'Réinitialiser les filtres',
//           ),
//         ],
//       ),
//       body: ListView(
//         padding: EdgeInsets.all(16.0),
//         children: [
//           // Affichage des filtres sélectionnés
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Wrap(
//               spacing: 8.0,
//               children: [
//                 if (selectedColors.isNotEmpty)
//                   ...selectedColors.map((color) {
//                     return Chip(
//                       label: Text(color),
//                       deleteIcon: Icon(Icons.close),
//                       onDeleted: () {
//                         setState(() {
//                           selectedColors.remove(
//                               color); // Retirer la couleur de la sélection
//                         });
//                       },
//                     );
//                   }).toList(),
//                 if (selectedEmissions.isNotEmpty)
//                   ...selectedEmissions.map((emission) {
//                     return Chip(
//                       label: Text(emission),
//                       deleteIcon: Icon(Icons.close),
//                       onDeleted: () {
//                         setState(() {
//                           selectedEmissions.remove(
//                               emission); // Retirer l'émission de la sélection
//                         });
//                       },
//                     );
//                   }).toList(),
//               ],
//             ),
//           ),
//           SizedBox(height: 16.0),
//           buildModelMarqueFilter(
//             label: 'Modèle & marque',
//             value: _selectedModel,
//             items: _models,
//             icon: Icons.directions_car,
//             onChanged: (value) => setState(() {
//               _selectedModel = value;
//             }),
//             context: context,
//           ),
//           SizedBox(height: 16.0),
//           buildFilterSection(
//             title: "Couleur et Garnissage Intérieur",
//             icon: Icons.color_lens,
//             content: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (isSectionVisible)
//                   Text("Additif de couleur",
//                       style: TextStyle(fontWeight: FontWeight.bold)),
//                 if (isSectionVisible)
//                   Wrap(
//                     spacing: 8.0,
//                     runSpacing: 8.0,
//                     children: [
//                       buildColorButton("Noir", Colors.black),
//                       buildColorButton("Rouge", Colors.red),
//                       buildColorButton("Blanc", Colors.white),
//                       buildColorButton("Bleu", Colors.blue),
//                       Text(
//                         'Plus',
//                         style: TextStyle(color: Colors.blue),
//                       ),
//                     ],
//                   ),
//                 SizedBox(height: 5.0),
//                 if (isSectionVisible)
//                   Text("Peinture",
//                       style: TextStyle(fontWeight: FontWeight.bold)),
//                 if (isSectionVisible)
//                   OutlinedButton(onPressed: () {}, child: Text('Métallisé')),
//               ],
//             ),
//             isSectionVisible: isSectionVisible,
//             toggleVisibility: () {
//               setState(() {
//                 isSectionVisible = !isSectionVisible;
//               });
//             },
//             toggleText: isSectionVisible
//                 ? "— Masquer tous les filtres inutilisés"
//                 : "— +Peinture",
//           ),
//           buildFilterSection(
//             title: "Consommation en énergie",
//             icon: Icons.energy_savings_leaf,
//             content: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (isConsommationSectionVisible)
//                   Row(
//                     children: [
//                       Chip(
//                         label: Text('Euro 4'),
//                       ),
//                       SizedBox(width: 3.0),
//                       Chip(
//                         label: Text('Euro 5'),
//                       ),
//                       SizedBox(width: 3.0),
//                       Chip(
//                         label: Text('Euro 6'),
//                       ),
//                       SizedBox(width: 10.0),
//                       Text(
//                         'Plus',
//                         style: TextStyle(color: Colors.blue),
//                       )
//                     ],
//                   )
//               ],
//             ),
//             isSectionVisible: isConsommationSectionVisible,
//             toggleVisibility: () {
//               setState(() {
//                 isConsommationSectionVisible = !isConsommationSectionVisible;
//               });
//             },
//             toggleText: isConsommationSectionVisible
//                 ? "— Masquer tous les filtres inutilisés"
//                 : "— +Norme d'émissions Euro, Catalyseur",
//           ),
//         ],
//       ),
//     );
//   }

//   // Ajoutez une méthode pour ajouter la couleur à la sélection
//   Widget buildColorButton(String colorName, Color color) {
//     return OutlinedButton(
//       onPressed: () {
//         setState(() {
//           if (!selectedColors.contains(colorName)) {
//             selectedColors.add(colorName); // Ajouter la couleur sélectionnée
//           }
//         });
//       },
//       child: Text(colorName),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:automoto/widgets/annonce/filtre/filters_widgets.dart'; // Assurez-vous d'importer le bon fichier

// class FiltersPage extends StatefulWidget {
//   const FiltersPage({Key? key}) : super(key: key);

//   @override
//   _FiltersPageState createState() => _FiltersPageState();
// }

// class _FiltersPageState extends State<FiltersPage> {
//   bool isAlarmSelected = false;
//   bool isAntiDemarrageSelected = false;
//   RangeValues _priceRange = const RangeValues(1000, 10000);
//   bool isSectionVisible = true;
//   bool isConsommationSectionVisible = true;
//   String? _selectedModel;
//   String? _selectedBrand;
//   String? _selectedLocation;
//   String? _selectedPayment;
//   List<String> selectedColors = []; // Liste pour les couleurs sélectionnées

//   final List<String> _models = ['SUV', 'Berline', 'Moto'];
//   final List<String> _brands = ['Toyota', 'BMW', 'Harley-Davidson'];
//   final List<String> _locations = ['Paris', 'Lyon', 'Marseille'];
//   final List<String> _payments = ['Espèces', 'Carte', 'Virement'];

//   int _totalResults = 54;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           '$_totalResults Résultats',
//           style: const TextStyle(
//             color: Colors.black,
//             fontSize: 14,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         iconTheme: const IconThemeData(color: Colors.black),
//         leading: IconButton(
//           icon: const Icon(Icons.close),
//           onPressed: () {
//             Navigator.of(context).pop();
//           },
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh, color: Colors.black),
//             onPressed: () {
//               setState(() {
//                 isAlarmSelected = false;
//                 isAntiDemarrageSelected = false;
//                 _priceRange = const RangeValues(1000, 10000);
//                 _selectedModel = null;
//                 _selectedBrand = null;
//                 _selectedLocation = null;
//                 _selectedPayment = null;
//               });
//             },
//             tooltip: 'Réinitialiser les filtres',
//           ),
//         ],
//       ),
//       body: ListView(
//         padding: EdgeInsets.all(16.0),
//         children: [
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Wrap(
//               spacing: 8.0,
//               children: [
//                 // Chip(
//                 //   label: Text('Alarme'),
//                 //   deleteIcon: Icon(Icons.close),
//                 //   onDeleted: () {},
//                 // ),
//                 // Chip(
//                 //   label: Text('Anti-démarrage'),
//                 //   deleteIcon: Icon(Icons.close),
//                 //   onDeleted: () {},
//                 // ),
//                 // Chip(
//                 //   label: Text('Bleue'),
//                 //   deleteIcon: Icon(Icons.close),
//                 //   onDeleted: () {},
//                 // ),

//                 if (selectedColors.isNotEmpty)
//                   ...selectedColors.map((color) {
//                     return Chip(
//                       label: Text(color),
//                       deleteIcon: Icon(Icons.close),
//                       onDeleted: () {
//                         setState(() {
//                           selectedColors.remove(color);
//                         });
//                       },
//                     );
//                   }).toList(),
//               ],
//             ),
//           ),
//           SizedBox(height: 16.0),
//           buildModelMarqueFilter(
//             label: 'Modèle & marque',
//             value: _selectedModel,
//             items: _models,
//             icon: Icons.directions_car,
//             onChanged: (value) => setState(() {
//               _selectedModel = value;
//             }),
//             context: context,
//           ),
//           SizedBox(height: 16.0),
//           buildFilterSection(
//             title: "Couleur et Garnissage Intérieur",
//             icon: Icons.color_lens,
//             content: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (isSectionVisible)
//                   Text("Additif de couleur", style: TextStyle()),
//                 if (isSectionVisible)
//                   Wrap(
//                     spacing: 4.0,
//                     runSpacing: 4.0,
//                     children: [
//                       buildColorButton("Noir", Colors.black),
//                       buildColorButton("Rouge", Colors.red),
//                       buildColorButton("Blanc", Colors.white),
//                       buildColorButton("Bleu", Colors.blue),
//                       Text(
//                         'Plus',
//                         style: TextStyle(color: Colors.blue),
//                       )
//                     ],
//                   ),
//                 SizedBox(height: 5.0),
//                 if (isSectionVisible)
//                   Text("Peinture",
//                       style: TextStyle(fontWeight: FontWeight.bold)),
//                 if (isSectionVisible)
//                   OutlinedButton(onPressed: () {}, child: Text('Métallisé')),
//               ],
//             ),
//             isSectionVisible: isSectionVisible,
//             toggleVisibility: () {
//               setState(() {
//                 isSectionVisible = !isSectionVisible;
//               });
//             },
//             toggleText: isSectionVisible
//                 ? "— Masquer tous les filtres inutilisés"
//                 : "— +Peiture",
//           ),
//           buildFilterSection(
//             title: "Consommation en énergie",
//             icon: Icons.energy_savings_leaf,
//             content: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (isConsommationSectionVisible)
//                   Row(
//                     children: [
//                       Chip(
//                         label: Text('Euro 4'),
//                         shape: StadiumBorder(),
//                       ),
//                       SizedBox(width: 3.0),
//                       Chip(
//                         label: Text('Euro 5'),
//                         shape: StadiumBorder(),
//                       ),
//                       SizedBox(width: 3.0),
//                       Chip(
//                         label: Text('Euro 6'),
//                         shape: StadiumBorder(),
//                       ),
//                       SizedBox(width: 10.0),
//                       Text(
//                         'Plus',
//                         style: TextStyle(
//                             color: Colors
//                                 .blue), // Utilisez Colors.blue pour spécifier la couleur
//                       )
//                     ],
//                   )
//               ],
//             ),
//             isSectionVisible: isConsommationSectionVisible,
//             toggleVisibility: () {
//               setState(() {
//                 isConsommationSectionVisible = !isConsommationSectionVisible;
//               });
//             },
//             toggleText: isConsommationSectionVisible
//                 ? "— Masquer tous les filtres inutilisés"
//                 : "— +Normed'émissions Euro, Catalyseur", // Correction du texte ici
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:automoto/widgets/annonce/color/ext.dart';
import 'package:automoto/widgets/annonce/filtre/ConsommationEuro.dart';
import 'package:flutter/material.dart';
import 'package:automoto/widgets/annonce/filtre/filters_widgets.dart'; // Assurez-vous d'importer le bon fichier

class FiltersPage extends StatefulWidget {
  const FiltersPage({Key? key}) : super(key: key);

  @override
  _FiltersPageState createState() => _FiltersPageState();
}

class _FiltersPageState extends State<FiltersPage> {
  bool isAlarmSelected = false;
  bool isAntiDemarrageSelected = false;
  RangeValues _priceRange = const RangeValues(1000, 10000);
  bool isSectionVisible = true;
  bool isConsommationSectionVisible = true;
  String? _selectedModel;
  String? _selectedBrand;
  String? _selectedLocation;
  String? _selectedPayment;
  int selectedEuroValue = 1; // Valeur initiale, Euro 1

  List<String> selectedColors = []; // Liste pour les couleurs sélectionnées

  final List<String> _models = ['SUV', 'Berline', 'Moto'];
  final List<String> _brands = ['Toyota', 'BMW', 'Harley-Davidson'];
  final List<String> _locations = ['Paris', 'Lyon', 'Marseille'];
  final List<String> _payments = ['Espèces', 'Carte', 'Virement'];

  int _totalResults = 54;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '$_totalResults Résultats',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.black),
            onPressed: () {
              setState(() {
                isAlarmSelected = false;
                isAntiDemarrageSelected = false;
                _priceRange = const RangeValues(1000, 10000);
                _selectedModel = null;
                _selectedBrand = null;
                _selectedLocation = null;
                _selectedPayment = null;
                selectedColors
                    .clear(); // Réinitialiser les couleurs sélectionnées
              });
            },
            tooltip: 'Réinitialiser les filtres',
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Wrap(
              spacing: 8.0,
              children: [
                if (selectedColors.isNotEmpty)
                  ...selectedColors.map((color) {
                    return Chip(
                      label: Text(color),
                      deleteIcon: Icon(Icons.close),
                      onDeleted: () {
                        setState(() {
                          selectedColors.remove(color);
                        });
                      },
                    );
                  }).toList(),
              ],
            ),
          ),
          SizedBox(height: 16.0),
          buildModelMarqueFilter(
            label: 'Modèle & marque',
            value: _selectedModel,
            items: _models,
            icon: Icons.directions_car,
            onChanged: (value) => setState(() {
              _selectedModel = value;
            }),
            context: context,
          ),
          SizedBox(height: 16.0),
          buildFilterSection(
            title: "Couleur et Garnissage Intérieur",
            icon: Icons.color_lens,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isSectionVisible)
                  Text("Additif de couleur", style: TextStyle()),
                if (isSectionVisible)
                  Wrap(
                    spacing: 4.0,
                    runSpacing: 4.0,
                    children: [
                      buildColorButton("Noir", Colors.black),
                      buildColorButton("Rouge", Colors.red),
                      buildColorButton("Blanc", Colors.white),
                      buildColorButton("Bleu", Colors.blue),
                      InkWell(
                        onTap: () => _navigateToColorSelection(context),
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: 16.0), // Ajouter un padding en haut
                          child: Text(
                            'Plus',
                            style: TextStyle(color: Colors.blue, fontSize: 12),
                          ),
                        ),
                      )
                    ],
                  ),
                SizedBox(height: 5.0),
                if (isSectionVisible)
                  Text("Peinture",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                if (isSectionVisible)
                  OutlinedButton(onPressed: () {}, child: Text('Métallisé')),
              ],
            ),
            isSectionVisible: isSectionVisible,
            toggleVisibility: () {
              setState(() {
                isSectionVisible = !isSectionVisible;
              });
            },
            toggleText: isSectionVisible
                ? "— Masquer tous les filtres inutilisés"
                : "— +Peinture",
          ),
          buildFilterSection(
            title: "Consommation en énergie",
            icon: Icons.energy_savings_leaf,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isConsommationSectionVisible)
                  Row(
                    children: [
                      Chip(
                        label: Text('Euro 4'),
                        shape: StadiumBorder(),
                      ),
                      SizedBox(width: 3.0),
                      Chip(
                        label: Text('Euro 5'),
                        shape: StadiumBorder(),
                      ),
                      SizedBox(width: 3.0),
                      Chip(
                        label: Text('Euro 6'),
                        shape: StadiumBorder(),
                      ),
                      SizedBox(width: 15.0),
                      InkWell(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: Text('Norme d\'émissions Euro'),
                                content: ConsommationEuro(
                                  selectedEuroValue: selectedEuroValue,
                                  onEuroSelected: (int newValue) {
                                    setState(() {
                                      selectedEuroValue = newValue;
                                    });
                                  },
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: Text('Fermer'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: Text(
                          'Plus',
                          style: TextStyle(color: Colors.blue, fontSize: 12),
                        ),
                      )
                    ],
                  ),
              ],
            ),
            isSectionVisible: isConsommationSectionVisible,
            toggleVisibility: () {
              setState(() {
                isConsommationSectionVisible = !isConsommationSectionVisible;
              });
            },
            toggleText: isConsommationSectionVisible
                ? "— Masquer tous les filtres inutilisés"
                : "— +Normed'émissions Euro, Catalyseur", // Correction du texte ici
          ),
        ],
      ),
    );
  }

  void _navigateToColorSelection(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ColorSelectionPage(),
      ),
    );
  }
}
