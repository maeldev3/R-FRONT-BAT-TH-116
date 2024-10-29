// import 'package:flutter/material.dart';

// class RapportCheckingByInspection extends StatelessWidget {
//   const RapportCheckingByInspection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Rapport d'Inspection"),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               buildTitleSection(),
//               const SizedBox(height: 10),
//               buildSectionTitle(
//                   "LIGHTS, LENSES, CONTROLS AND MISC.", Colors.black),
//               buildTripleCheckRow(
//                   "Head Light / Tail Light / Turn Signals / Brake Light"),
//               buildTripleCheckRow("Windshield, Mirrors, Lenses"),
//               buildTripleCheckRow("Switches (function correctly)"),
//               buildTripleCheckRow("Wiring (no interference)"),
//               buildTripleCheckRow("Handlebars (secure)"),
//               const SizedBox(height: 10),
//               const SizedBox(height: 10),
//               buildSectionTitle("BATTERY", Colors.black),
//               buildTripleCheckRow("Battery Terminals / Cables"),
//               buildTripleCheckRow("Check Battery Condition"),
//               const SizedBox(height: 20),
//               buildBatterySection(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Titre avec 3 sections : Checked and Okay, May Need Future Attention, Requires Immediate Attention
//   Widget buildTitleSection() {
//     return Column(
//       children: [
//         buildTitleItem("CHECKED AND OKAY", Colors.green),
//         buildTitleItem("MAY NEED FUTURE ATTENTION", Colors.yellow),
//         buildTitleItem("REQUIRES IMMEDIATE ATTENTION", Colors.red),
//       ],
//     );
//   }

//   Widget buildTitleItem(String title, Color color) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(8.0),
//         color: color,
//         child: Text(
//           title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildSectionTitle(String title, Color color) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(8.0),
//         color: color,
//         child: Text(
//           title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 14,
//           ),
//         ),
//       ),
//     );
//   }

//   // Ligne avec trois cases à cocher (Vert, Jaune, Rouge) à gauche du texte
//   Widget buildTripleCheckRow(String label) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 1,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 buildCheckBox(Colors.green),
//                 buildCheckBox(Colors.yellow),
//                 buildCheckBox(Colors.red),
//               ],
//             ),
//           ),
//           Expanded(
//             flex: 3,
//             child: Text(
//               label,
//               style: const TextStyle(fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Crée une case à cocher avec la couleur donnée
//   Widget buildCheckBox(Color color) {
//     return Container(
//       width: 20,
//       height: 20,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.black),
//         color: color,
//       ),
//     );
//   }

//   // Section pour la batterie avec Pass, Recharge Retest, Fail
//   Widget buildBatterySection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         buildSectionTitle("BATTERY TEST RESULTS", Colors.black),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             buildBatteryCheckBoxRow("Pass", Colors.green),
//             buildBatteryCheckBoxRow("Recharge Retest", Colors.yellow),
//             buildBatteryCheckBoxRow("Fail", Colors.red),
//           ],
//         ),
//         const SizedBox(height: 20),
//         buildBatteryInfo("Factory Spec Cold Cranking Amps", "350"),
//         buildBatteryInfo("Actual Cold Cranking Amps", "385"),
//       ],
//     );
//   }

//   // Ligne pour chaque option Pass, Recharge Retest, Fail
//   Widget buildBatteryCheckBoxRow(String label, Color color) {
//     return Row(
//       children: [
//         buildCheckBox(color),
//         const SizedBox(width: 8),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 14),
//         ),
//       ],
//     );
//   }

//   // Informations sur la capacité de la batterie
//   Widget buildBatteryInfo(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(fontSize: 14),
//           ),
//           Text(
//             value,
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:automoto/models/checking/checking.dart';
// import 'package:automoto/models/inspections/inspection.dart';
// import 'package:automoto/services/Checking/checking_service.dart';
// import 'package:flutter/material.dart';

// class RapportCheckingByInspection extends StatelessWidget {
//   final Inspections inspections;

//   const RapportCheckingByInspection({Key? key, required this.inspections})
//       : super(key: key);

//   Future<List<Checking>> _fetchCheckings() async {
//     final CheckingService checkingService = CheckingService();
//     return await checkingService
//         .fetchAllCheckingByInspectioId(inspections.id ?? 0);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(inspections.type ?? "Aucun"),
//       ),
//       // body: SingleChildScrollView(
//       //   child: Padding(
//       //     padding: EdgeInsets.all(8.0),
//       //     child: Column(
//       //       crossAxisAlignment: CrossAxisAlignment.start,
//       //       children: [
//       //         buildTitleSection(),
//       //         Row(
//       //           children: [
//       //             Column(
//       //               children: [
//       //                 FutureBuilder<List<Checking>>(
//       //                   future: _fetchCheckings(),
//       //                   builder: (context, snapshot) {
//       //                     if (snapshot.connectionState ==
//       //                         ConnectionState.waiting) {
//       //                       return const Center(
//       //                           child: CircularProgressIndicator());
//       //                     } else if (snapshot.hasError) {
//       //                       return Center(
//       //                           child: Text(
//       //                               "Erreur de chargement: ${snapshot.error}"));
//       //                     }else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
//       //       final checkings = snapshot.data!;

//       //       return ListView.builder(
//       //         itemCount: checkings.length,
//       //         itemBuilder: (context, index) {
//       //           final checking = checkings[index];
//       //           return SingleChildScrollView(
//       //             child: Padding(
//       //               padding: const EdgeInsets.all(8.0),
//       //               child: Column(
//       //                 crossAxisAlignment: CrossAxisAlignment.start,
//       //                 children: [
//       //                   ListTile(
//       //                     title: Text(checking.color ?? "Aucun détail"),
//       //                     subtitle:
//       //                         Text(checking.category?.name ?? "Aucun nom"),
//       //                   )
//       //                 ],
//       //               ),
//       //             ),
//       //           );
//       //         },
//       //       );
//       //     } else {
//       //       return const Center(
//       //           child: Text("Aucun checking pour cette inspection"));
//       //     }
//       //                   },
//       //                 )
//       //               ],
//       //             )
//       //           ],
//       //         )
//       //       ],
//       //     ),
//       //   ),
//       // ),
//       body: FutureBuilder<List<Checking>>(
//         future: _fetchCheckings(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(
//                 child: Text("Erreur de chargement: ${snapshot.error}"));
//           } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
//             final checkings = snapshot.data!;

//             return ListView.builder(
//               itemCount: checkings.length,
//               itemBuilder: (context, index) {
//                 final checking = checkings[index];
//                 return SingleChildScrollView(
//                   child: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         ListTile(
//                           title: Text("Aucun détail"),
//                           subtitle: Text("Aucun nom"),
//                         )
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             );
//           } else {
//             return const Center(
//                 child: Text("Aucun checking pour cette inspection"));
//           }
//         },
//       ),
//     );
//   }

//   // Titre avec 3 sections : Checked and Okay, May Need Future Attention, Requires Immediate Attention
//   Widget buildTitleSection() {
//     return Column(
//       children: [
//         buildTitleItem("CHECKED AND OKAY", Colors.green, Colors.white),
//         buildTitleItem(
//             "MAY NEED FUTURE ATTENTION", Colors.yellow, Colors.black),
//         buildTitleItem(
//             "REQUIRES IMMEDIATE ATTENTION", Colors.red, Colors.white),
//       ],
//     );
//   }

//   Widget buildTitleItem(String title, Color color, Color colorText) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2.0),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(5.0),
//         color: color,
//         child: Text(
//           title,
//           style: TextStyle(
//             color: colorText,
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:automoto/models/checking/checking.dart';
// import 'package:automoto/models/inspections/inspection.dart';
// import 'package:automoto/services/Checking/checking_service.dart';
// import 'package:flutter/material.dart';

// class RapportCheckingByInspection extends StatelessWidget {
//   final Inspections inspections;

//   const RapportCheckingByInspection({Key? key, required this.inspections})
//       : super(key: key);

//   Future<List<Checking>> _fetchCheckings() async {
//     final CheckingService checkingService = CheckingService();

//     // Appel du service et récupération des données sous forme de List<Checking>
//     final List<Checking> checkings = await checkingService
//         .fetchAllCheckingByInspectionId(inspections.id ?? 0);

//     return checkings;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(inspections.type ?? "Aucun"),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               buildTitleSection(),
//               FutureBuilder<List<Checking>>(
//                 future: _fetchCheckings(),
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator());
//                   } else if (snapshot.hasError) {
//                     return Center(
//                         child: Text("Erreur de chargement: ${snapshot.error}"));
//                   } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
//                     final checkings = snapshot.data!;

//                     return ListView.builder(
//                       shrinkWrap: true,
//                       physics: NeverScrollableScrollPhysics(),
//                       itemCount: checkings.length,
//                       itemBuilder: (context, index) {
//                         final checking = checkings[index];
//                         return Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: ListTile(
//                             title: Text(checking.color ?? "Aucun détail"),
//                             subtitle:
//                                 Text(checking.category?.name ?? "Aucun nom"),
//                           ),
//                         );
//                       },
//                     );
//                   } else {
//                     return const Center(
//                         child: Text("Aucun checking pour cette inspection"));
//                   }
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildTitleSection() {
//     return Column(
//       children: [
//         buildTitleItem("CHECKED AND OKAY", Colors.green, Colors.white),
//         buildTitleItem(
//             "MAY NEED FUTURE ATTENTION", Colors.yellow, Colors.black),
//         buildTitleItem(
//             "REQUIRES IMMEDIATE ATTENTION", Colors.red, Colors.white),
//       ],
//     );
//   }

//   Widget buildTitleItem(String title, Color color, Color colorText) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2.0),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(5.0),
//         color: color,
//         child: Text(
//           title,
//           style: TextStyle(
//             color: colorText,
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:automoto/models/category/checkingCategory.dart';
// import 'package:automoto/models/checking/checking.dart';
// import 'package:automoto/models/inspections/inspection.dart';
// import 'package:automoto/services/Checking/checking_service.dart';
// import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';

// class RapportCheckingByInspection extends StatelessWidget {
//   final Inspections inspections;

//   const RapportCheckingByInspection({Key? key, required this.inspections})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Rapport des Checkings"),
//       ),
//       body: Column(
//         children: [
//           // Afficher la section de titre juste en dessous de l'AppBar
//           buildTitleSection(),
//           Expanded(
//             child: FutureBuilder<List<CheckingCategory>>(
//               future: CheckingService()
//                   .fetchAllCheckingByInspectionId(inspections.id ?? 0),
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return Center(child: CircularProgressIndicator());
//                 } else if (snapshot.hasError) {
//                   return Center(child: Text("Erreur : ${snapshot.error}"));
//                 } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                   return Center(child: Text("Aucune catégorie parent trouvée"));
//                 }

//                 final categories = snapshot.data!;
//                 return ListView.builder(
//                   itemCount: categories.length,
//                   itemBuilder: (context, index) {
//                     final category = categories[index].parentCategory;
//                     final checkings = categories[index].checkings ?? [];

//                     return Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 4.0),
//                           child: Container(
//                             width: double.infinity,
//                             padding: const EdgeInsets.all(8.0),
//                             color: Colors.black,
//                             child: Text(
//                               category?.name ?? "Aucune Catégorie parent",
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                           ),
//                         ),
//                         ...checkings.map((checking) {
//                           return Container(
//                             padding: const EdgeInsets.symmetric(vertical: 2.0),
//                             child: Row(
//                               children: [
//                                 // Case à cocher pour la couleur verte (Pass)
//                                 Container(
//                                   width: 24,
//                                   height: 24,
//                                   decoration: BoxDecoration(
//                                     color: Colors.green,
//                                     border: Border.all(
//                                       color: checking.color == 'green'
//                                           ? Colors.black
//                                           : Colors.transparent,
//                                       width: 1.5,
//                                     ),
//                                   ),
//                                   child: Checkbox(
//                                     value: checking.color == 'green',
//                                     onChanged: (_) {},
//                                     checkColor: Colors.black,
//                                     activeColor: Colors.transparent,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 4),
//                                 // Case à cocher pour la couleur jaune (Recharge Retest)
//                                 Container(
//                                   width: 24,
//                                   height: 24,
//                                   decoration: BoxDecoration(
//                                     color: Colors.yellow,
//                                     border: Border.all(
//                                       color: checking.color == 'yellow'
//                                           ? Colors.black
//                                           : Colors.transparent,
//                                       width: 1.5,
//                                     ),
//                                   ),
//                                   child: Checkbox(
//                                     value: checking.color == 'yellow',
//                                     onChanged: (_) {},
//                                     checkColor: Colors.black,
//                                     activeColor: Colors.transparent,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 4),
//                                 // Case à cocher pour la couleur rouge (Fail)
//                                 Container(
//                                   width: 24,
//                                   height: 24,
//                                   decoration: BoxDecoration(
//                                     color: Colors.red,
//                                     border: Border.all(
//                                       color: checking.color == 'red'
//                                           ? Colors.black
//                                           : Colors.transparent,
//                                       width: 1.5,
//                                     ),
//                                   ),
//                                   child: Checkbox(
//                                     value: checking.color == 'red',
//                                     onChanged: (_) {},
//                                     checkColor: Colors.black,
//                                     activeColor: Colors.transparent,
//                                   ),
//                                 ),
//                                 const SizedBox(width: 8),
//                                 // Affichage du nom de la catégorie
//                                 Expanded(
//                                   child: Text(
//                                     checking.category?.name ??
//                                         "Aucune Nom pour cette catégorie",
//                                     style: const TextStyle(fontSize: 14),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           );
//                         }).toList(),
//                       ],
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 20),
//           buildBatterySection(),
//         ],
//       ),
//     );
//   }

//   Widget buildTitleSection() {
//     return Column(
//       children: [
//         buildTitleItem("VÉRIFIÉ ET APPROUVÉ", Colors.green, Colors.white),
//         buildTitleItem("PEUT NÉCESSITER UNE ATTENTION FUTURE", Colors.yellow,
//             Colors.black),
//         buildTitleItem(
//             "NÉCESSITE UNE ATTENTION IMMÉDIATE", Colors.red, Colors.white),
//       ],
//     );
//   }

//   Widget buildTitleItem(String title, Color color, Color colorText) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2.0),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(5.0),
//         color: color,
//         child: Text(
//           title,
//           style: TextStyle(
//             color: colorText,
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//       ),
//     );
//   }

//   // Ligne avec trois cases à cocher (Vert, Jaune, Rouge) à gauche du texte
//   Widget buildTripleCheckRow(String label) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 1,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 buildCheckBox(Colors.green),
//                 buildCheckBox(Colors.yellow),
//                 buildCheckBox(Colors.red),
//               ],
//             ),
//           ),
//           Expanded(
//             flex: 3,
//             child: Text(
//               label,
//               style: const TextStyle(fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Crée une case à cocher avec la couleur donnée
//   Widget buildCheckBox(Color color) {
//     return Container(
//       width: 20,
//       height: 20,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.black),
//         color: color,
//       ),
//     );
//   }

//   Widget buildSectionTitle(String title, Color color) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(8.0),
//         color: color,
//         child: Text(
//           title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 14,
//           ),
//         ),
//       ),
//     );
//   }

//   // Section pour la batterie avec Pass, Recharge Retest, Fail
//   Widget buildBatterySection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             buildBatteryCheckBoxRow("Pass", Colors.green),
//             buildBatteryCheckBoxRow("Recharge Retest", Colors.yellow),
//             buildBatteryCheckBoxRow("Fail", Colors.red),
//           ],
//         ),
//         const SizedBox(height: 20),
//         buildBatteryInfo("Factory Spec Cold Cranking Amps", "350"),
//         buildBatteryInfo("Actual Cold Cranking Amps", "385"),
//       ],
//     );
//   }

//   // Ligne pour chaque option Pass, Recharge Retest, Fail
//   Widget buildBatteryCheckBoxRow(String label, Color color) {
//     return Row(
//       children: [
//         buildCheckBox(color),
//         const SizedBox(width: 8),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 14),
//         ),
//       ],
//     );
//   }

//   // Informations sur la capacité de la batterie
//   Widget buildBatteryInfo(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: const TextStyle(fontSize: 14),
//           ),
//           Text(
//             value,
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:automoto/models/category/checkingCategory.dart';
import 'package:automoto/models/checking/checking.dart';
import 'package:automoto/models/inspections/inspection.dart';
import 'package:automoto/services/Checking/checking_service.dart';
import 'package:flutter/material.dart';

class RapportCheckingByInspection extends StatefulWidget {
  final Inspections inspections;

  const RapportCheckingByInspection({Key? key, required this.inspections})
      : super(key: key);

  @override
  _RapportCheckingByInspectionState createState() =>
      _RapportCheckingByInspectionState();
}

class _RapportCheckingByInspectionState
    extends State<RapportCheckingByInspection> {
  late Future<List<CheckingCategory>> _checkingCategoriesFuture;

  @override
  void initState() {
    super.initState();
    _checkingCategoriesFuture = CheckingService()
        .fetchAllCheckingByInspectionId(widget.inspections.id ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rapport des Checkings"),
      ),
      body: Column(
        children: [
          buildTitleSection(),
          Expanded(
            child: FutureBuilder<List<CheckingCategory>>(
              future: _checkingCategoriesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Erreur : ${snapshot.error}"));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text("Aucune catégorie parent trouvée"));
                }

                final categories = snapshot.data!;
                return ListView.builder(
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index].parentCategory;
                    final checkings = categories[index].checkings ?? [];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(8.0),
                            color: Colors.black,
                            child: Text(
                              category?.name ?? "Aucune Catégorie parent",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        ...checkings.map((checking) {
                          return buildCheckingRow(checking);
                        }).toList(),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          buildBatterySection(),
        ],
      ),
    );
  }

  Widget buildTitleSection() {
    return Column(
      children: [
        buildTitleItem("VÉRIFIÉ ET APPROUVÉ", Colors.green, Colors.white),
        buildTitleItem("PEUT NÉCESSITER UNE ATTENTION FUTURE", Colors.yellow,
            Colors.black),
        buildTitleItem(
            "NÉCESSITE UNE ATTENTION IMMÉDIATE", Colors.red, Colors.white),
      ],
    );
  }

  Widget buildTitleItem(String title, Color color, Color colorText) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(5.0),
        color: color,
        child: Text(
          title,
          style: TextStyle(
            color: colorText,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget buildCheckingRow(Checking checking) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          // Case à cocher pour la couleur verte (Pass)
          buildColorCheckbox(Colors.green, checking.color == 'green'),
          const SizedBox(width: 4),
          // Case à cocher pour la couleur jaune (Recharge Retest)
          buildColorCheckbox(Colors.yellow, checking.color == 'yellow'),
          const SizedBox(width: 4),
          // Case à cocher pour la couleur rouge (Fail)
          buildColorCheckbox(Colors.red, checking.color == 'red'),
          const SizedBox(width: 8),
          // Affichage du nom de la catégorie
          Expanded(
            child: Text(
              checking.category?.name ?? "Aucune Nom pour cette catégorie",
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildColorCheckbox(Color color, bool isChecked) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(
            color: isChecked ? Colors.black : Colors.transparent, width: 1.5),
      ),
      child: Checkbox(
        value: isChecked,
        onChanged: (value) {
          // Logique pour mettre à jour l'état si nécessaire
          setState(() {
            // Ici, vous pouvez ajouter la logique pour mettre à jour les états
          });
        },
        checkColor: Colors.black,
        activeColor: Colors.transparent,
      ),
    );
  }

  Widget buildBatterySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            buildBatteryCheckBoxRow("Pass", Colors.green),
            buildBatteryCheckBoxRow("Recharge Retest", Colors.yellow),
            buildBatteryCheckBoxRow("Fail", Colors.red),
          ],
        ),
        const SizedBox(height: 20),
        buildBatteryInfo("Factory Spec Cold Cranking Amps", "350"),
        buildBatteryInfo("Actual Cold Cranking Amps", "385"),
      ],
    );
  }

  Widget buildBatteryCheckBoxRow(String label, Color color) {
    return Row(
      children: [
        buildCheckBox(color),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }

  Widget buildCheckBox(Color color) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: color,
      ),
    );
  }

  Widget buildBatteryInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
