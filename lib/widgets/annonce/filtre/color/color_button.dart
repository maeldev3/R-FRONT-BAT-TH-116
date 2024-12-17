// import 'package:flutter/material.dart';

// class ColorButton extends StatelessWidget {
//   final String label;
//   final Color color;
//   final String? selectedColor;
//   final Function(String) onTap;

//   const ColorButton({
//     Key? key,
//     required this.label,
//     required this.color,
//     required this.selectedColor,
//     required this.onTap,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final isSelected = selectedColor == label;

//     return GestureDetector(
//       onTap: () => onTap(label),
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         decoration: BoxDecoration(
//           color: isSelected ? Colors.blueAccent : color,
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(color: Colors.black12),
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             color: isSelected ? Colors.white : Colors.black,
//           ),
//         ),
//       ),
//     );
//   }
// }
