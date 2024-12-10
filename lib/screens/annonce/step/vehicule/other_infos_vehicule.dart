// import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
// import 'package:flutter/material.dart';

// class OtherInfosVehicule extends StatelessWidget {
//   final TextEditingController kilometrageController;
//   final TextEditingController numberPlaceController;
//   final TextEditingController numberPrtController;
//   final TextEditingController puissanceController;
//   final TextEditingController puissanceFiscalController;
//   final TextEditingController permisController;
//   const OtherInfosVehicule({
//     required this.kilometrageController,
//     required this.numberPlaceController,
//     required this.numberPrtController,
//     required this.puissanceController,
//     required this.puissanceFiscalController,
//     required this.permisController,
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(height: 5),
//         CustomeFieldVehiculeAnnonce(
//           controller: kilometrageController,
//           label: 'Kilométrage',
//           required: false, // Le champ est requis (avec étoile)
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Veuillez entrer Kilométrage';
//             }
//             return null;
//           },
//         ),
//         CustomeFieldVehiculeAnnonce(
//           controller: numberPlaceController,
//           label: 'Nombre de place(s)',
//         ),
//         CustomeFieldVehiculeAnnonce(
//           controller: numberPrtController,
//           label: 'Nombre de Portes',
//         ),
//         CustomeFieldVehiculeAnnonce(
//           controller: puissanceController,
//           label: 'Puissance DIN',
//         ),
//         CustomeFieldVehiculeAnnonce(
//           controller: puissanceFiscalController,
//           label: 'Puissance fiscal',
//         ),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Label pour les boutons radio
//             Text(
//               'Permis',
//               style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//             ),

//             // Première option Radio
//             RadioListTile<String>(
//               title: Text('Avec Permis'),
//               value: 'with_permis',
//               groupValue: permisController.text.isNotEmpty
//                   ? permisController.text
//                   : null,
//               onChanged: (value) {
//                 // setState(() {
//                 //   widget.boiteVitessController.text = value ?? '';
//                 // });
//               },
//             ),

//             // Deuxième option Radio
//             RadioListTile<String>(
//               title: Text('Sans Permis'),
//               value: 'without_permis',
//               groupValue: permisController.text.isNotEmpty
//                   ? permisController.text
//                   : null,
//               onChanged: (value) {
//                 // setState(() {
//                 //   widget.permisController.text = value ?? '';
//                 // });
//               },
//             ),
//           ],
//         ),
//         const SizedBox(height: 5),
//         SizedBox(height: 10),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';

class OtherInfosVehicule extends StatefulWidget {
  final TextEditingController kilometrageController;
  final TextEditingController numberPlaceController;
  final TextEditingController numberPrtController;
  final TextEditingController puissanceController;
  final TextEditingController puissanceFiscalController;
  final TextEditingController permisController;

  const OtherInfosVehicule({
    required this.kilometrageController,
    required this.numberPlaceController,
    required this.numberPrtController,
    required this.puissanceController,
    required this.puissanceFiscalController,
    required this.permisController,
    Key? key,
  }) : super(key: key);

  @override
  _OtherInfosVehiculeState createState() => _OtherInfosVehiculeState();
}

class _OtherInfosVehiculeState extends State<OtherInfosVehicule> {
  String? selectedPermis;

  @override
  void initState() {
    super.initState();
    selectedPermis = widget.permisController.text.isNotEmpty
        ? widget.permisController.text
        : null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 5),
        _buildCustomField(
          controller: widget.kilometrageController,
          label: 'Kilométrage',
          required: false,
          validator: _validateKilometrage,
        ),
        _buildCustomField(
          controller: widget.numberPlaceController,
          label: 'Nombre de place(s)',
        ),
        _buildCustomField(
          controller: widget.numberPrtController,
          label: 'Nombre de Portes',
        ),
        _buildCustomField(
          controller: widget.puissanceController,
          label: 'Puissance DIN',
        ),
        _buildCustomField(
          controller: widget.puissanceFiscalController,
          label: 'Puissance fiscale',
        ),
        _buildPermisSection(),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildCustomField({
    required TextEditingController controller,
    required String label,
    bool required = true,
    String? Function(String?)? validator,
  }) {
    return CustomeFieldVehiculeAnnonce(
      controller: controller,
      label: label,
      required: required,
      validator: validator,
      inputType: TextInputType.number,
    );
  }

  String? _validateKilometrage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer Kilométrage';
    }
    return null;
  }

  Widget _buildPermisSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Permis',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        _buildRadioOption(
          title: 'Avec Permis',
          value: 'with_permis',
        ),
        _buildRadioOption(
          title: 'Sans Permis',
          value: 'without_permis',
        ),
      ],
    );
  }

  Widget _buildRadioOption({required String title, required String value}) {
    return RadioListTile<String>(
      title: Text(title),
      value: value,
      groupValue: selectedPermis,
      onChanged: (String? value) {
        setState(() {
          selectedPermis = value;
          widget.permisController.text = value ?? '';
        });
      },
    );
  }
}
