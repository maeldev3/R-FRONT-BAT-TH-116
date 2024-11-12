// import 'package:flutter/material.dart';

// class CustomTextFormField extends StatelessWidget {
//   final TextEditingController controller;
//   final String labelText;
//   final IconData? prefixIcon;
//   final String? Function(String?)? validator;
//   final TextInputType? keyboardType;
//   final bool isFilled;
//   final Color? fillColor;
//   final EdgeInsets? contentPadding;
//   final bool isMultiline;
//   final int? maxLines;

//   CustomTextFormField({
//     required this.controller,
//     required this.labelText,
//     this.prefixIcon,
//     this.validator,
//     this.keyboardType,
//     this.isFilled = true,
//     this.fillColor,
//     this.contentPadding,
//     this.isMultiline = false,
//     this.maxLines = 1,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(
//           bottom: 16.0), // Add spacing between form fields
//       decoration: BoxDecoration(
//         color: fillColor ?? Colors.grey[200], // Background color
//         borderRadius: BorderRadius.circular(12.0), // Rounded corners
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1), // Soft shadow
//             spreadRadius: 2,
//             blurRadius: 6,
//             offset: Offset(0, 3), // Horizontal and vertical offsets
//           ),
//         ],
//       ),
//       child: TextFormField(
//         controller: controller,
//         decoration: InputDecoration(
//           labelText: labelText,
//           labelStyle: TextStyle(
//             color: Colors.grey[700], // Label color
//             fontWeight: FontWeight.w500, // Slightly bold for readability
//           ),
//           prefixIcon: prefixIcon != null
//               ? Icon(prefixIcon, color: Colors.grey[700])
//               : null,
//           border: OutlineInputBorder(
//             borderRadius:
//                 BorderRadius.circular(12.0), // Same radius as container
//             borderSide: BorderSide.none, // No default border
//           ),
//           filled: true,
//           fillColor: Colors
//               .transparent, // Keep transparent to use container's background
//           contentPadding: contentPadding ??
//               EdgeInsets.symmetric(
//                 vertical: 18, // Increase padding for larger touch area
//                 horizontal: 20,
//               ),
//         ),
//         validator: validator,
//         keyboardType: keyboardType,
//         maxLines: isMultiline ? maxLines : 1,
//         style: TextStyle(
//           fontSize: 16.0, // Comfortable reading size
//           color: Colors.black87, // Darker text for better contrast
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final IconData? prefixIcon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool isFilled;
  final Color? fillColor;
  final EdgeInsets? contentPadding;
  final bool isMultiline;
  final int? maxLines;
  final List<TextInputFormatter>? inputFormatters;

  CustomTextFormField({
    required this.controller,
    required this.labelText,
    this.prefixIcon,
    this.validator,
    this.keyboardType,
    this.isFilled = true,
    this.fillColor,
    this.contentPadding,
    this.isMultiline = false,
    this.maxLines = 1,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 16.0), // Spacing between form fields
      decoration: BoxDecoration(
        color: fillColor ?? Colors.grey[200], // Background color
        borderRadius: BorderRadius.circular(12.0), // Rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1), // Soft shadow
            spreadRadius: 2,
            blurRadius: 6,
            offset: Offset(0, 3), // Horizontal and vertical offsets
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(
            color: Colors.grey[700], // Label color
            fontWeight: FontWeight.w500, // Slightly bold for readability
          ),
          prefixIcon: prefixIcon != null
              ? Icon(prefixIcon, color: Colors.grey[700])
              : null,
          border: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(12.0), // Same radius as container
            borderSide: BorderSide.none, // No default border
          ),
          filled: isFilled, // Fill background based on isFilled
          fillColor: fillColor ?? Colors.grey[200], // Background color
          contentPadding: contentPadding ??
              EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        ),
        validator: validator,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        maxLines: isMultiline ? maxLines : 1,
        style: TextStyle(
          fontSize: 16.0, // Comfortable reading size
          color: Colors.black87, // Darker text for better contrast
        ),
      ),
    );
  }
}
