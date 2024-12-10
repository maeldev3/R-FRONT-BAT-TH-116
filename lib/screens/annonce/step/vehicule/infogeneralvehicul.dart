//   import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
// import 'package:automoto/widgets/vehucle/add/energie.dart';
// import 'package:automoto/widgets/vehucle/add/energy_selection.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// String ?selectedEnergy;
// class ImatriculationVehicule extends StatelessWidget {
//   final TextEditingController yearController;
//   final TextEditingController boiteVitessController;
//     final TextEditingController typedecarburantController;

//   const ImatriculationVehicule({
//     required this.yearController,
//     required this.boiteVitessController,
//     required this.typedecarburantController,
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [

//    CustomeFieldVehiculeAnnonce(
//           controller:yearController!,
//           label: 'Date de 1ere mise en circulation',
//           inputType: TextInputType.number,
//         ),
//         const SizedBox(height: 10),

//         DropdownButtonFormField<String>(
//           value: boiteVitessController?.text.isNotEmpty == true
//               ? boiteVitessController!.text
//               : null,
//           decoration: InputDecoration(
//             labelText: 'Boite de vitesse',
//             filled: true,
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide.none,
//             ),
//             contentPadding:
//                 EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
//           ),
//           items: [
//             DropdownMenuItem(
//               value: 'Automatique',
//               child: Text('Automatique'),
//             ),
//             DropdownMenuItem(
//               value: 'Manuelle',
//               child: Text('Manuelle'),
//             ),
//           ],
//           onChanged: (value) {
//             setState(() {
//               boiteVitessController!.text =
//                   value ?? ''; // Utiliser une valeur par défaut vide
//             });
//           },
//         ),
//         const SizedBox(height: 10),
//         EnergySelection(
//           selectedEnergy: selectedEnergy,
//           energies: data_energies,
//           onChanged: (value) {
//             setState(() {
//               selectedEnergy = value;
//               typedecarburantController!.text = selectedEnergy ?? '';
//             });
//           },
//         ),
//         const SizedBox(height: 10),
//       ])}
// }

import 'package:automoto/screens/annonce/step/vehicule/dropdownfield.dart';
import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/vehucle/add/data/energie.dart';
import 'package:automoto/widgets/vehucle/add/energy_selection.dart';
import 'package:flutter/material.dart';

class Infogeneralvehicul extends StatefulWidget {
  final TextEditingController yearController;
  final TextEditingController boiteVitessController;
  final TextEditingController typedecarburantController;
  final TextEditingController dateEncirculationController;
  final TextEditingController controllerTechniqueController;

  const Infogeneralvehicul({
    required this.yearController,
    required this.boiteVitessController,
    required this.typedecarburantController,
    required this.dateEncirculationController,
    required this.controllerTechniqueController,
    Key? key,
  }) : super(key: key);

  @override
  _ImatriculationVehiculeState createState() => _ImatriculationVehiculeState();
}

class _ImatriculationVehiculeState extends State<Infogeneralvehicul> {
  String? selectedEnergy;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomeFieldVehiculeAnnonce(
          controller: widget.yearController,
          label: 'Année modèle*',
          inputType: TextInputType.number,
        ),
        const SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: widget.dateEncirculationController,
          label: 'Date de 1ère mise en circulation',
          inputType: TextInputType.number,
        ),
        const SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: widget.controllerTechniqueController,
          label: 'Date de fin de validité du contrôle technique',
          inputType: TextInputType.number,
        ),
        const SizedBox(height: 5),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Label pour les boutons radio
            Text(
              'Boîte de vitesse',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),

            // Première option Radio
            RadioListTile<String>(
              title: Text('Automatique'),
              value: 'Automatique',
              groupValue: widget.boiteVitessController.text.isNotEmpty
                  ? widget.boiteVitessController.text
                  : null,
              onChanged: (value) {
                setState(() {
                  widget.boiteVitessController.text = value ?? '';
                });
              },
            ),

            // Deuxième option Radio
            RadioListTile<String>(
              title: Text('Manuelle'),
              value: 'Manuelle',
              groupValue: widget.boiteVitessController.text.isNotEmpty
                  ? widget.boiteVitessController.text
                  : null,
              onChanged: (value) {
                setState(() {
                  widget.boiteVitessController.text = value ?? '';
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 5),
        EnergySelection(
          selectedEnergy: selectedEnergy,
          energies: data_energies,
          onChanged: (value) {
            setState(() {
              selectedEnergy = value;
              widget.typedecarburantController.text = selectedEnergy ?? '';
            });
          },
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
