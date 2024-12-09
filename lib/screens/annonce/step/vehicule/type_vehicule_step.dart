// import 'package:flutter/material.dart';

// class TypeVehiculeStep extends StatelessWidget {
//   final String? selectedType;
//   final ValueChanged<String?> onTypeSelected;

//   const TypeVehiculeStep({
//     required this.selectedType,
//     required this.onTypeSelected,
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: ['Moto', 'Voiture'].map((type) {
//             return Expanded(
//               child: RadioListTile<String>(
//                 title: Text(
//                   type,
//                   style: TextStyle(
//                       fontSize: 12), // Specify your desired font size here
//                 ),
//                 value: type,
//                 groupValue: selectedType,
//                 onChanged: onTypeSelected, // Appelle la fonction passée
//               ),
//             );
//           }).toList(),
//         ),
//         if (selectedType == null)
//           Padding(
//             padding: const EdgeInsets.only(top: 4.0),
//             child: const Text(
//               'Veuillez choisir un type',
//               style: TextStyle(color: Colors.red, fontSize: 12),
//             ),
//           ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';

class TypeVehiculeStep extends StatefulWidget {
  final String? selectedType;
  final ValueChanged<String?> onTypeSelected;

  const TypeVehiculeStep({
    required this.selectedType,
    required this.onTypeSelected,
    Key? key,
  }) : super(key: key);

  @override
  _TypeVehiculeStepState createState() => _TypeVehiculeStepState();
}

class _TypeVehiculeStepState extends State<TypeVehiculeStep> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: ['Moto', 'Voiture'].map((type) {
            return Expanded(
              child: RadioListTile<String>(
                title: Text(
                  type,
                  style: TextStyle(
                      fontSize: 12), // Specify your desired font size here
                ),
                value: type,
                groupValue:
                    widget.selectedType, // Use the selectedType from the widget
                onChanged: (String? value) {
                  widget.onTypeSelected(value); // Calls the parent callback
                },
              ),
            );
          }).toList(),
        ),
        if (widget.selectedType == null)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: const Text(
              'Veuillez choisir un type',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
