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
import 'package:automoto/widgets/vehucle/add/energie.dart';
import 'package:automoto/widgets/vehucle/add/energy_selection.dart';
import 'package:flutter/material.dart';

class Infogeneralvehicul extends StatefulWidget {
  final TextEditingController yearController;
  final TextEditingController boiteVitessController;
  final TextEditingController typedecarburantController;

  const Infogeneralvehicul({
    required this.yearController,
    required this.boiteVitessController,
    required this.typedecarburantController,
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
          label: 'Date de 1ère mise en circulation',
          inputType: TextInputType.number,
        ),
        const SizedBox(height: 10),
        // DropdownButtonFormField<String>(
        //   value: widget.boiteVitessController.text.isNotEmpty
        //       ? widget.boiteVitessController.text
        //       : null,
        //   decoration: InputDecoration(
        //     labelText: 'Boîte de vitesse',
        //     filled: true,
        //     border: OutlineInputBorder(
        //       borderRadius: BorderRadius.circular(8),
        //       borderSide: BorderSide.none,
        //     ),
        //     contentPadding:
        //         const EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        //   ),
        //   items: const [
        //     DropdownMenuItem(
        //       value: 'Automatique',
        //       child: Text('Automatique'),
        //     ),
        //     DropdownMenuItem(
        //       value: 'Manuelle',
        //       child: Text('Manuelle'),
        //     ),
        //   ],
        //   onChanged: (value) {
        //     setState(() {
        //       widget.boiteVitessController.text = value ?? '';
        //     });
        //   },
        // ),

        CustomDropdown(
          value: widget.boiteVitessController.text.isNotEmpty
              ? widget.boiteVitessController.text
              : null,
          hintText: 'Sélectionnez une option',
          labelText: 'Boîte de vitesse',
          items: const [
            DropdownMenuItem(
              value: 'Automatique',
              child: Text('Automatique'),
            ),
            DropdownMenuItem(
              value: 'Manuelle',
              child: Text('Manuelle'),
            ),
          ],
          onChanged: (value) {
            setState(() {
              widget.boiteVitessController.text = value ?? '';
            });
          },
        ),

        const SizedBox(height: 10),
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
