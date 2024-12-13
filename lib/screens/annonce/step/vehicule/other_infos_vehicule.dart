// import 'package:flutter/material.dart';
// import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';

// class OtherInfosVehicule extends StatefulWidget {
//   final TextEditingController kilometrageController;
//   final TextEditingController numberPlaceController;
//   final TextEditingController numberPrtController;
//   final TextEditingController puissanceController;
//   final TextEditingController puissanceFiscalController;
//   final TextEditingController permisController;
//   final GlobalKey<FormState> formKey;

//   const OtherInfosVehicule({
//     required this.kilometrageController,
//     required this.numberPlaceController,
//     required this.numberPrtController,
//     required this.puissanceController,
//     required this.puissanceFiscalController,
//     required this.permisController,
//     required this.formKey,
//     Key? key,
//   }) : super(key: key);

//   @override
//   _OtherInfosVehiculeState createState() => _OtherInfosVehiculeState();
// }

// class _OtherInfosVehiculeState extends State<OtherInfosVehicule> {
//   String? selectedPermis;

//   @override
//   void initState() {
//     super.initState();
//     selectedPermis = widget.permisController.text.isNotEmpty
//         ? widget.permisController.text
//         : null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//         key: widget.formKey,
//         child: Column(
//           children: [
//             SizedBox(height: 5),
//             _buildCustomField(
//               controller: widget.kilometrageController,
//               label: 'Kilométrage',
//               required: false,
//               validator: _validateKilometrage,
//             ),
//             _buildCustomField(
//               controller: widget.numberPlaceController,
//               label: 'Nombre de place(s)',
//             ),
//             _buildCustomField(
//               controller: widget.numberPrtController,
//               label: 'Nombre de Portes',
//             ),
//             _buildCustomField(
//               controller: widget.puissanceController,
//               label: 'Puissance DIN',
//             ),
//             _buildCustomField(
//               controller: widget.puissanceFiscalController,
//               label: 'Puissance fiscale',
//             ),
//             _buildPermisSection(),
//             const SizedBox(height: 10),
//           ],
//         ));
//   }

//   Widget _buildCustomField({
//     required TextEditingController controller,
//     required String label,
//     bool required = true,
//     String? Function(String?)? validator,
//   }) {
//     return CustomeFieldVehiculeAnnonce(
//       controller: controller,
//       label: label,
//       required: required,
//       validator: validator,
//       inputType: TextInputType.number,
//     );
//   }

//   String? _validateKilometrage(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Veuillez entrer Kilométrage';
//     }
//     return null;
//   }

//   Widget _buildPermisSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Permis',
//           style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//         ),
//         _buildRadioOption(
//           title: 'Avec Permis',
//           value: 'with_permis',
//         ),
//         _buildRadioOption(
//           title: 'Sans Permis',
//           value: 'without_permis',
//         ),
//       ],
//     );
//   }

//   Widget _buildRadioOption({required String title, required String value}) {
//     return RadioListTile<String>(
//       title: Text(title),
//       value: value,
//       groupValue: selectedPermis,
//       onChanged: (String? value) {
//         setState(() {
//           selectedPermis = value;
//           widget.permisController.text = value ?? '';
//         });
//       },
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
  final GlobalKey<FormState> formKey;

  const OtherInfosVehicule({
    required this.kilometrageController,
    required this.numberPlaceController,
    required this.numberPrtController,
    required this.puissanceController,
    required this.puissanceFiscalController,
    required this.permisController,
    required this.formKey,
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
    return Form(
        key: widget.formKey,
        child: Column(
          children: [
            SizedBox(height: 5),
            _buildCustomField(
              controller: widget.kilometrageController,
              label: 'Kilométrage',
              required: true,
              validator: _validateKilometrage,
            ),
            _buildCustomField(
              controller: widget.numberPlaceController,
              label: 'Nombre de place(s)',
              required: true,
              validator: _validateNumericField,
            ),
            _buildCustomField(
              controller: widget.numberPrtController,
              label: 'Nombre de Portes',
              required: true,
              validator: _validateNumericField,
            ),
            _buildCustomField(
              controller: widget.puissanceController,
              label: 'Puissance DIN',
              required: true,
              validator: _validateNumericField,
            ),
            _buildCustomField(
              controller: widget.puissanceFiscalController,
              label: 'Puissance fiscale',
              required: true,
              validator: _validateNumericField,
            ),
            _buildPermisSection(),
            const SizedBox(height: 10),
          ],
        ));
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

  // Validation pour Kilométrage
  String? _validateKilometrage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer Kilométrage';
    }
    if (int.tryParse(value) == null) {
      return 'Le kilométrage doit être un nombre valide';
    }
    return null;
  }

  // Validation pour les champs numériques
  String? _validateNumericField(String? value) {
    if (value == null || value.isEmpty) {
      return 'champ requise';
    }
    if (int.tryParse(value) == null) {
      return 'Veuillez entrer un nombre valide';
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
