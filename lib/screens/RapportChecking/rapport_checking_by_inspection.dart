import 'package:flutter/material.dart';

class RapportCheckingByInspection extends StatelessWidget {
  const RapportCheckingByInspection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rapport d'Inspection"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildTitleSection(),
              const SizedBox(height: 10),
              buildSectionTitle(
                  "LIGHTS, LENSES, CONTROLS AND MISC.", Colors.black),
              buildTripleCheckRow(
                  "Head Light / Tail Light / Turn Signals / Brake Light"),
              buildTripleCheckRow("Windshield, Mirrors, Lenses"),
              buildTripleCheckRow("Switches (function correctly)"),
              buildTripleCheckRow("Wiring (no interference)"),
              buildTripleCheckRow("Handlebars (secure)"),
              const SizedBox(height: 10),
              buildSectionTitle("FRAME, CHASSIS, AND SUSPENSION", Colors.black),
              buildTripleCheckRow("Frame Condition (check for damage)"),
              buildTripleCheckRow("Steering Head Bearings"),
              buildTripleCheckRow("Swingarm Bushings"),
              buildTripleCheckRow("Forks (check oil pressure)"),
              buildTripleCheckRow("Rear Shocks (check air pressure)"),
              const SizedBox(height: 10),
              buildSectionTitle("OIL AND OTHER FLUID LEVELS", Colors.black),
              buildTripleCheckRow("Engine Oil (full and clean)"),
              buildTripleCheckRow("Gear Oil (check color)"),
              buildTripleCheckRow("Shaft Drive Oil"),
              buildTripleCheckRow("Hydraulic Fluid"),
              buildTripleCheckRow("Coolant"),
              buildTripleCheckRow("Fuel (check moisture)"),
              const SizedBox(height: 10),
              buildSectionTitle("BATTERY", Colors.black),
              buildTripleCheckRow("Battery Terminals / Cables"),
              buildTripleCheckRow("Check Battery Condition"),
              const SizedBox(height: 20),
              buildBatterySection(),
            ],
          ),
        ),
      ),
    );
  }

  // Titre avec 3 sections : Checked and Okay, May Need Future Attention, Requires Immediate Attention
  Widget buildTitleSection() {
    return Column(
      children: [
        buildTitleItem("CHECKED AND OKAY", Colors.green),
        buildTitleItem("MAY NEED FUTURE ATTENTION", Colors.yellow),
        buildTitleItem("REQUIRES IMMEDIATE ATTENTION", Colors.red),
      ],
    );
  }

  Widget buildTitleItem(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8.0),
        color: color,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget buildSectionTitle(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8.0),
        color: color,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  // Ligne avec trois cases à cocher (Vert, Jaune, Rouge) à gauche du texte
  Widget buildTripleCheckRow(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildCheckBox(Colors.green),
                buildCheckBox(Colors.yellow),
                buildCheckBox(Colors.red),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  // Crée une case à cocher avec la couleur donnée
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

  // Section pour la batterie avec Pass, Recharge Retest, Fail
  Widget buildBatterySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildSectionTitle("BATTERY TEST RESULTS", Colors.black),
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

  // Ligne pour chaque option Pass, Recharge Retest, Fail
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

  // Informations sur la capacité de la batterie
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
//                   "Head Light / Tail Light / Turn Signals / Brake Light",
//                   true,
//                   false,
//                   false),
//               buildTripleCheckRow(
//                   "Windshield, Mirrors, Lenses", false, true, false),
//               buildTripleCheckRow(
//                   "Switches (function correctly)", false, false, true),
//               buildTripleCheckRow(
//                   "Wiring (no interference)", false, true, false),
//               buildTripleCheckRow("Handlebars (secure)", false, false, true),
//               const SizedBox(height: 10),
//               buildSectionTitle("FRAME, CHASSIS, AND SUSPENSION", Colors.black),
//               buildTripleCheckRow(
//                   "Frame Condition (check for damage)", false, true, false),
//               buildTripleCheckRow(
//                   "Steering Head Bearings", false, false, false),
//               buildTripleCheckRow("Swingarm Bushings", true, false, false),
//               buildTripleCheckRow(
//                   "Forks (check oil pressure)", false, false, false),
//               buildTripleCheckRow(
//                   "Rear Shocks (check air pressure)", false, true, false),
//               const SizedBox(height: 10),
//               buildSectionTitle("OIL AND OTHER FLUID LEVELS", Colors.black),
//               buildTripleCheckRow(
//                   "Engine Oil (full and clean)", false, false, true),
//               buildTripleCheckRow("Gear Oil (check color)", false, true, false),
//               buildTripleCheckRow("Shaft Drive Oil", false, false, false),
//               buildTripleCheckRow("Hydraulic Fluid", true, false, false),
//               buildTripleCheckRow("Coolant", false, false, true),
//               buildTripleCheckRow("Fuel (check moisture)", false, true, false),
//               const SizedBox(height: 10),
//               buildSectionTitle("BATTERY", Colors.black),
//               buildTripleCheckRow(
//                   "Battery Terminals / Cables", true, false, false),
//               buildTripleCheckRow(
//                   "Check Battery Condition", false, true, false),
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
//   Widget buildTripleCheckRow(
//       String label, bool checkedGreen, bool checkedYellow, bool checkedRed) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 1,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 buildColoredCheckBox(Colors.green, checkedGreen),
//                 buildColoredCheckBox(Colors.yellow, checkedYellow),
//                 buildColoredCheckBox(Colors.red, checkedRed),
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

//   // Crée une case à cocher avec la couleur donnée et l'état (coché ou non)
//   Widget buildColoredCheckBox(Color color, bool isChecked) {
//     return Container(
//       width: 20,
//       height: 20,
//       decoration: BoxDecoration(
//         color: color, // Couleur de fond de la case
//         border: Border.all(color: Colors.black),
//       ),
//       child: Container(
//         width: 16,
//         height: 16,
//         decoration: BoxDecoration(
//           color: Colors.white, // Couleur de la case à cocher
//           border: Border.all(color: Colors.black),
//         ),
//         child: isChecked
//             ? const Icon(Icons.check, size: 16, color: Colors.black)
//             : null, // Affiche une coche si coché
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
//             buildBatteryCheckBoxRow("Pass", true),
//             buildBatteryCheckBoxRow("Recharge Retest", false),
//             buildBatteryCheckBoxRow("Fail", false),
//           ],
//         ),
//         const SizedBox(height: 20),
//         buildBatteryInfo("Factory Spec Cold Cranking Amps", "350"),
//         buildBatteryInfo("Actual Cold Cranking Amps", "385"),
//       ],
//     );
//   }

//   // Ligne pour chaque option Pass, Recharge Retest, Fail
//   Widget buildBatteryCheckBoxRow(String label, bool checked) {
//     return Row(
//       children: [
//         buildColoredCheckBox(Colors.green, checked),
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
//               buildSectionTitle("FRAME, CHASSIS, AND SUSPENSION", Colors.black),
//               buildTripleCheckRow("Frame Condition (check for damage)"),
//               buildTripleCheckRow("Steering Head Bearings"),
//               buildTripleCheckRow("Swingarm Bushings"),
//               buildTripleCheckRow("Forks (check oil pressure)"),
//               buildTripleCheckRow("Rear Shocks (check air pressure)"),
//               const SizedBox(height: 10),
//               buildSectionTitle("OIL AND OTHER FLUID LEVELS", Colors.black),
//               buildTripleCheckRow("Engine Oil (full and clean)"),
//               buildTripleCheckRow("Gear Oil (check color)"),
//               buildTripleCheckRow("Shaft Drive Oil"),
//               buildTripleCheckRow("Hydraulic Fluid"),
//               buildTripleCheckRow("Coolant"),
//               buildTripleCheckRow("Fuel (check moisture)"),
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
//                 buildCheckBox(Colors.green, true),
//                 buildCheckBox(Colors.yellow, true),
//                 buildCheckBox(Colors.red, false),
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

//   Widget buildCheckBox(Color color, bool isChecked) {
//     return Checkbox(
//       value: isChecked,
//       onChanged: (bool? value) {},
//       checkColor: Colors.white,
//       activeColor: color,
//     );
//   }

//   Widget buildBatterySection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         buildSectionTitle("BATTERY TEST RESULTS", Colors.black),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             buildBatteryCheckBoxRow("Pass", Colors.green, true),
//             buildBatteryCheckBoxRow("Recharge Retest", Colors.yellow, false),
//             buildBatteryCheckBoxRow("Fail", Colors.red, false),
//           ],
//         ),
//         const SizedBox(height: 20),
//         buildBatteryInfo("Factory Spec Cold Cranking Amps", "350"),
//         buildBatteryInfo("Actual Cold Cranking Amps", "385"),
//       ],
//     );
//   }

//   Widget buildBatteryCheckBoxRow(String label, Color color, bool isChecked) {
//     return Row(
//       children: [
//         buildCheckBox(color, isChecked),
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
// }
