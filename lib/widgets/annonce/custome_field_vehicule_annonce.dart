// // text_field_widget.dart
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class CustomeFieldVehiculeAnnonce extends StatelessWidget {
//   final TextEditingController controller;
//   final String label;
//   final TextInputType? inputType;
//   final List<TextInputFormatter>? inputFormatters;
//   final String? Function(String?)? validator;
//   final int? maxLines;

//   const CustomeFieldVehiculeAnnonce({
//     Key? key,
//     required this.controller,
//     required this.label,
//     this.inputType,
//     this.inputFormatters,
//     this.validator,
//     this.maxLines,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: inputType,
//         inputFormatters: inputFormatters,
//         maxLines: maxLines ?? 1,
//         style: const TextStyle(
//           fontSize: 12.0,
//         ),
//         decoration: InputDecoration(
//           labelText: label,
//           filled: true,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide.none,
//           ),
//           contentPadding:
//               EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
//         ),
//         validator: validator ??
//             (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Veuillez entrer $label';
//               }
//               return null;
//             },
//       ),
//     );
//   }
// // }

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class CustomeFieldVehiculeAnnonce extends StatelessWidget {
//   final TextEditingController controller;
//   final String label;
//   final TextInputType? inputType;
//   final List<TextInputFormatter>? inputFormatters;
//   final String? Function(String?)? validator;
//   final int? maxLines;

//   const CustomeFieldVehiculeAnnonce({
//     Key? key,
//     required this.controller,
//     required this.label,
//     this.inputType,
//     this.inputFormatters,
//     this.validator,
//     this.maxLines,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildLabelText(), // Affichage du label avec l'étoile colorée
//           TextFormField(
//             controller: controller,
//             keyboardType: inputType,
//             inputFormatters: inputFormatters,
//             maxLines: maxLines ?? 1,
//             style: const TextStyle(
//               fontSize: 12.0,
//             ),
//             decoration: InputDecoration(
//               filled: true,
//               fillColor: Color(0xFFE7E0E8),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide.none,
//               ),
//               contentPadding:
//                   EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
//             ),
//             validator: validator ??
//                 (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Veuillez entrer $label';
//                   }
//                   return null;
//                 },
//           ),
//         ],
//       ),
//     );
//   }

//   // Méthode pour afficher le label avec l'étoile colorée dans un Text widget
//   Widget _buildLabelText() {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: Row(
//         children: [
//           Text(
//             label, // Le label sans l'étoile
//             style: TextStyle(color: Colors.black, fontSize: 12),
//           ),
//           Text(
//             ' *', // L'étoile
//             style: TextStyle(color: Colors.red, fontSize: 12),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class CustomeFieldVehiculeAnnonce extends StatelessWidget {
//   final TextEditingController controller;
//   final String label;
//   final TextInputType? inputType;
//   final List<TextInputFormatter>? inputFormatters;
//   final String? Function(String?)? validator;
//   final int? maxLines;
//   final bool
//       required; // Ajout de la propriété `required` pour rendre le champ optionnel ou requis.

//   const CustomeFieldVehiculeAnnonce({
//     Key? key,
//     required this.controller,
//     required this.label,
//     this.inputType,
//     this.inputFormatters,
//     this.validator,
//     this.maxLines,
//     this.required =
//         true, // Valeur par défaut: true, le champ est requis par défaut.
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildLabelText(), // Affichage du label avec ou sans étoile colorée
//           TextFormField(
//             controller: controller,
//             keyboardType: inputType,
//             inputFormatters: inputFormatters,
//             maxLines: maxLines ?? 1,
//             style: const TextStyle(
//               fontSize: 12.0,
//             ),
//             decoration: InputDecoration(
//               filled: true,
//               fillColor: Color(0xFFE7E0E8),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide.none,
//               ),
//               contentPadding:
//                   EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
//             ),
//             validator: validator ??
//                 (value) {
//                   if (required && (value == null || value.isEmpty)) {
//                     return 'Veuillez entrer $label'; // Message d'erreur si le champ est requis
//                   }
//                   return null;
//                 },
//           ),
//         ],
//       ),
//     );
//   }

//   // Méthode pour afficher le label avec ou sans étoile colorée dans un Text widget
//   Widget _buildLabelText() {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: Row(
//         children: [
//           Text(
//             label, // Le label sans l'étoile
//             style: TextStyle(color: Colors.black, fontSize: 12),
//           ),
//           // Afficher l'étoile si le champ est requis
//           if (required)
//             Text(
//               ' *', // L'étoile
//               style: TextStyle(color: Colors.red, fontSize: 12),
//             ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class CustomeFieldVehiculeAnnonce extends StatelessWidget {
//   final TextEditingController? controller;
//   final String label;
//   final TextInputType? inputType;
//   final List<TextInputFormatter>? inputFormatters;
//   final String? Function(String?)? validator;
//   final int? maxLines;
//   final bool required;
//   final String? value; // Pour les champs de type sélection
//   final VoidCallback? onTap; // Action déclenchée lors du tap sur le conteneur
//   final bool isDropdown; // Permet de savoir si le champ est un menu déroulant

//   const CustomeFieldVehiculeAnnonce({
//     Key? key,
//     this.controller,
//     required this.label,
//     this.inputType,
//     this.inputFormatters,
//     this.validator,
//     this.maxLines,
//     this.required = true,
//     this.value,
//     this.onTap,
//     this.isDropdown = false, // Par défaut, ce n'est pas un dropdown
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildLabelText(), // Label avec ou sans étoile
//           isDropdown ? _buildDropdownField(context) : _buildTextField(),
//         ],
//       ),
//     );
//   }

//   Widget _buildTextField() {
//     return TextFormField(
//       controller: controller,
//       keyboardType: inputType,
//       inputFormatters: inputFormatters,
//       maxLines: maxLines ?? 1,
//       style: const TextStyle(
//         fontSize: 12.0,
//       ),
//       decoration: InputDecoration(
//         filled: true,
//         fillColor: const Color(0xFFE7E0E8),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8),
//           borderSide: BorderSide.none,
//         ),
//         contentPadding: const EdgeInsets.symmetric(
//           vertical: 18.0,
//           horizontal: 20.0,
//         ),
//       ),
//       validator: validator ??
//           (value) {
//             if (required && (value == null || value.isEmpty)) {
//               return 'Veuillez entrer $label';
//             }
//             return null;
//           },
//     );
//   }

//   Widget _buildDropdownField(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 53,
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         decoration: BoxDecoration(
//           color: const Color(0xFFE7E0E8),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               value ?? 'Sélectionner $label',
//               style: const TextStyle(fontSize: 12),
//             ),
//             const Icon(Icons.arrow_drop_down),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildLabelText() {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: Row(
//         children: [
//           Text(
//             label,
//             style: const TextStyle(color: Colors.black, fontSize: 12),
//           ),
//           if (required)
//             const Text(
//               ' *',
//               style: TextStyle(color: Colors.red, fontSize: 12),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomeFieldVehiculeAnnonce extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final TextInputType? inputType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final int? maxLines;
  final bool required; // Property for indicating if the field is required
  final String? value; // For fields that are dropdown selections
  final VoidCallback? onTap; // Action triggered on tap for the dropdown
  final bool isDropdown; // Determines if the field is a dropdown

  const CustomeFieldVehiculeAnnonce({
    Key? key,
    this.controller,
    required this.label,
    this.inputType,
    this.inputFormatters,
    this.validator,
    this.maxLines,
    this.required = true, // Default to true, making it a required field
    this.value,
    this.onTap,
    this.isDropdown = false, // Default to false, so it's not a dropdown
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabelText(), // Display label with or without the asterisk
          isDropdown ? _buildDropdownField(context) : _buildTextField(),
        ],
      ),
    );
  }

  Widget _buildTextField() {
    return TextFormField(
      controller: controller,
      keyboardType: inputType,
      inputFormatters: inputFormatters,
      maxLines: maxLines ?? 1,
      style: const TextStyle(
        fontSize: 12.0,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFE7E0E8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18.0,
          horizontal: 20.0,
        ),
      ),
      validator: validator ??
          (value) {
            if (required && (value == null || value.isEmpty)) {
              return 'Veuillez entrer $label'; // Error message if the field is required and empty
            }
            return null;
          },
    );
  }

  Widget _buildDropdownField(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 53,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFE7E0E8),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              value ?? 'Sélectionner $label',
              style: const TextStyle(fontSize: 12),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  Widget _buildLabelText() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.black, fontSize: 12),
          ),
          if (required)
            const Text(
              ' *',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ), // Display a red asterisk for required fields
        ],
      ),
    );
  }
}
