// import 'package:flutter/material.dart';

// class FilterPuisance extends State<FilterPuisance> {
  
//   bool isCHSelected = true; // Default selection for CH (puissance_fiscal)
//   TextEditingController fromController = TextEditingController();
//   TextEditingController toController = TextEditingController();

//   Widget buildInputField(String hintText, TextEditingController controller) {
//     return Expanded(
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           hintText: hintText,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8.0),
//           ),
//           contentPadding: EdgeInsets.symmetric(horizontal: 12.0),
//         ),
//         keyboardType: TextInputType.number,
//       ),
//     );
//   }

//   Widget buildPowerSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("Puissance", style: TextStyle(fontWeight: FontWeight.bold)),
//         SizedBox(height: 8.0),
//         Row(
//           children: [
//             ToggleButtons(
//               isSelected: [isCHSelected, !isCHSelected],
//               onPressed: (int index) {
//                 setState(() {
//                   isCHSelected = index == 0; // Update selection
//                   fromController.clear(); // Clear the input fields
//                   toController.clear();
//                 });
//               },
//               borderRadius: BorderRadius.circular(20),
//               selectedColor: Colors.white,
//               color: Colors.black,
//               fillColor: Colors.black,
//               constraints: BoxConstraints(minHeight: 36.0, minWidth: 60.0),
//               children: [
//                 Text("CH"), // puissance_fiscal
//                 Text("KW"), // puissance_din
//               ],
//             ),
//           ],
//         ),
//         SizedBox(height: 12.0),
//         Row(
//           children: [
//             buildInputField("De", fromController),
//             SizedBox(width: 12.0),
//             buildInputField("À", toController),
//           ],
//         ),
//       ],
//     );
//   }
// }
