import 'package:automoto/models/checking/checking.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InfoInspectionVehiculeAnnonce extends StatelessWidget {
  final IconData icon;
  final String title;
  final String modalTitle;
  final String modalContent;

  const InfoInspectionVehiculeAnnonce({
    Key? key,
    required this.icon,
    required this.title,
    required this.modalTitle,
    required this.modalContent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
          ),
          builder: (BuildContext context) {
            return Container(
              padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize:
                      MainAxisSize.min, // Ajuste la hauteur au contenu
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          modalTitle,
                          style: GoogleFonts.nunito(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.close, color: Colors.black),
                        ),
                      ],
                    ),
                    Divider(height: 20, thickness: 1),

                    buildTitleSection(),
                    buildBatterySection(),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(height: 30, thickness: 1),
          Row(
            children: [
              Icon(icon, color: Colors.black),
              SizedBox(width: 5),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100, // Couleur de fond du badge
                  borderRadius: BorderRadius.circular(15), // Coins arrondis
                  border: Border.all(color: Colors.blue, width: 1),
                ),
                child: Text(
                  title, // Nom du vendeur
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue.shade800,
                  ),
                ),
              ),
              Spacer(),
              Icon(Icons.keyboard_arrow_right, color: Colors.black),
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

Widget _additionalDescriptionVehicle(String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Text(
      value,
      style: GoogleFonts.nunito(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.grey.shade700,
        height: 1.5, // Ajout d'espacement entre les lignes
      ),
      textAlign: TextAlign.justify,
      overflow: TextOverflow.visible, // Le texte s'affichera entièrement
    ),
  );
}

Widget buildTitleSection() {
  return Column(
    children: [
      buildTitleItem("VÉRIFIÉ ET APPROUVÉ", Colors.green, Colors.white),
      buildTitleItem(
          "PEUT NÉCESSITER UNE ATTENTION FUTURE", Colors.yellow, Colors.black),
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
        //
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

// import 'package:automoto/models/category/checkingCategory.dart';
// import 'package:automoto/models/checking/checking.dart';
// import 'package:automoto/models/inspections/inspection.dart';
// import 'package:automoto/services/Checking/checking_service.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class InfoInspectionVehiculeAnnonce extends StatefulWidget {
//   // final Inspections inspections;
//   final IconData icon;
//   final String title;
//   final String modalTitle;
//   final String modalContent;

//   const InfoInspectionVehiculeAnnonce({
//     Key? key,
//     required this.icon,
//     required this.title,
//     required this.modalTitle,
//     // required this.inspections,
//     required this.modalContent,
//   }) : super(key: key);

//   @override
//   _InfoInspectionVehiculeAnnonceState createState() =>
//       _InfoInspectionVehiculeAnnonceState();
// }

// class _InfoInspectionVehiculeAnnonceState
//     extends State<InfoInspectionVehiculeAnnonce> {
//   late Future<List<CheckingCategory>> _checkingCategoriesFuture;

//   // État pour les cases à cocher
//   bool isPassChecked = false;
//   bool isRechargeChecked = false;
//   bool isFailChecked = false;

//   @override
//   void initState() {
//     super.initState();
//     _checkingCategoriesFuture = CheckingService()
//         .fetchAllCheckingByInspectionId(widget.inspections.id ?? 0);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         showModalBottomSheet(
//           context: context,
//           isScrollControlled: true,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
//           ),
//           builder: (BuildContext context) {
//             return Container(
//               padding: EdgeInsets.all(20),
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisSize:
//                       MainAxisSize.min, // Ajuste la hauteur au contenu
//                   children: [
//                     // Header
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           widget.modalTitle,
//                           style: GoogleFonts.nunito(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.pop(context);
//                           },
//                           child: Icon(Icons.close, color: Colors.black),
//                         ),
//                       ],
//                     ),
//                     Divider(height: 20, thickness: 1),
//                     buildTitleSection(),
//                     Expanded(
//                       child: FutureBuilder<List<CheckingCategory>>(
//                         future: _checkingCategoriesFuture,
//                         builder: (context, snapshot) {
//                           if (snapshot.connectionState ==
//                               ConnectionState.waiting) {
//                             return Center(child: CircularProgressIndicator());
//                           } else if (snapshot.hasError) {
//                             return Center(
//                                 child: Text("Erreur : ${snapshot.error}"));
//                           } else if (!snapshot.hasData ||
//                               snapshot.data!.isEmpty) {
//                             return Center(
//                                 child: Text("Aucune catégorie parent trouvée"));
//                           }

//                           final categories = snapshot.data!;
//                           return ListView.builder(
//                             itemCount: categories.length,
//                             itemBuilder: (context, index) {
//                               final category = categories[index].parentCategory;
//                               final checkings =
//                                   categories[index].checkings ?? [];

//                               return Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.symmetric(
//                                         vertical: 4.0),
//                                     child: Container(
//                                       width: double.infinity,
//                                       padding: const EdgeInsets.all(8.0),
//                                       color: Colors.black,
//                                       child: Text(
//                                         category?.name ??
//                                             "Aucune Catégorie parent",
//                                         style: const TextStyle(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 16,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   ...checkings.map((checking) {
//                                     return buildCheckingRow(checking);
//                                   }).toList(),
//                                 ],
//                               );
//                             },
//                           );
//                         },
//                       ),
//                     ),
//                     buildBatterySection(),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Divider(height: 30, thickness: 1),
//           Row(
//             children: [
//               Icon(widget.icon, color: Colors.black),
//               SizedBox(width: 5),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 decoration: BoxDecoration(
//                   color: Colors.blue.shade100,
//                   borderRadius: BorderRadius.circular(15),
//                   border: Border.all(color: Colors.blue, width: 1),
//                 ),
//                 child: Text(
//                   widget.title,
//                   style: GoogleFonts.nunito(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.blue.shade800,
//                   ),
//                 ),
//               ),
//               Spacer(),
//               Icon(Icons.keyboard_arrow_right, color: Colors.black),
//             ],
//           ),
//           SizedBox(height: 10),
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

//   Widget buildBatterySection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             // buildBatteryCheckBoxRow("Pass", Colors.green, isPassChecked,
//             //     (value) => setState(() => isPassChecked = value)),
//             buildBatteryCheckBoxRow("Pass", Colors.green, isPassChecked,
//                 (bool? value) {
//               if (value != null) {
//                 setState(() {
//                   isPassChecked = value;
//                 });
//               }
//             }),
//             buildBatteryCheckBoxRow(
//                 "Recharge Retest", Colors.yellow, isRechargeChecked,
//                 (bool? value) {
//               if (value != null) {
//                 setState(() {
//                   isRechargeChecked = value;
//                 });
//               }
//             }),

//             buildBatteryCheckBoxRow("Pass", Colors.red, isFailChecked,
//                 (bool? value) {
//               if (value != null) {
//                 setState(() {
//                   isFailChecked = value;
//                 });
//               }
//             }),

//             // buildBatteryCheckBoxRow(
//             //     "Recharge Retest",
//             //     Colors.yellow,
//             //     isRechargeChecked,
//             //     (value) => setState(() => isRechargeChecked = value)),
//             // buildBatteryCheckBoxRow("Fail", Colors.red, isFailChecked,
//             //     (value) => setState(() => isFailChecked = value)),
//           ],
//         ),
//         const SizedBox(height: 20),
//         buildBatteryInfo("Factory Spec Cold Cranking Amps", "350"),
//         buildBatteryInfo("Actual Cold Cranking Amps", "385"),
//       ],
//     );
//   }

//   Widget buildBatteryCheckBoxRow(String label, Color color, bool isChecked,
//       ValueChanged<bool?> onChanged) {
//     return Row(
//       children: [
//         Checkbox(
//           value: isChecked,
//           onChanged: onChanged, // Assurez-vous que la signature correspond
//           activeColor: color,
//         ),
//         const SizedBox(width: 8),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 14),
//         ),
//       ],
//     );
//   }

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

//   Widget buildCheckingRow(Checking checking) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 2.0),
//       child: Row(
//         children: [
//           // Case à cocher pour la couleur verte (Pass)
//           buildColorCheckbox(Colors.green, checking.color == 'green'),
//           const SizedBox(width: 4),
//           // Case à cocher pour la couleur jaune (Recharge Retest)
//           buildColorCheckbox(Colors.yellow, checking.color == 'yellow'),
//           const SizedBox(width: 4),
//           // Case à cocher pour la couleur rouge (Fail)
//           buildColorCheckbox(Colors.red, checking.color == 'red'),
//           const SizedBox(width: 8),
//           // Affichage du nom de la catégorie
//           Expanded(
//             child: Text(
//               checking.category?.name ?? "Aucune Nom pour cette catégorie",
//               style: const TextStyle(fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildColorCheckbox(Color color, bool isChecked) {
//     return Container(
//       width: 24,
//       height: 24,
//       decoration: BoxDecoration(
//         color: color,
//         border: Border.all(
//             color: isChecked ? Colors.black : Colors.transparent, width: 1.5),
//       ),
//       child: Checkbox(
//         value: isChecked,
//         onChanged: (value) {
//           // Logique pour mettre à jour l'état si nécessaire
//           setState(() {
//             // Ici,la logique pour mettre à jour les états
//           });
//         },
//         checkColor: Colors.black,
//         activeColor: Colors.transparent,
//       ),
//     );
//   }
// }
