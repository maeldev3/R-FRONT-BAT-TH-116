// import 'package:flutter/material.dart';
// import '../../models/vehicle.dart'; // Assurez-vous que le modèle Vehicle est importé
// import '../../repositories/vehicle_repository.dart';

// class VehicleForm extends StatefulWidget {
//   @override
//   _VehicleFormState createState() => _VehicleFormState();
// }

// class _VehicleFormState extends State<VehicleForm> {
//   final _formKey = GlobalKey<FormState>();
//   final VehicleRepository vehicleRepository = VehicleRepository();

//   String? _make;
//   String? _model;
//   String? _year;

//   void _submit() async {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();
//       Vehicle newVehicle = Vehicle(
//         make: _make,
//         model: _model,
//         year: _year,
//       );

//       try {
//         await vehicleRepository.createVehicle(newVehicle);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Véhicule ajouté avec succès!')),
//         );
//         // Optionnel: Réinitialiser le formulaire ou naviguer ailleurs
//         _formKey.currentState!.reset();
//       } catch (error) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//               content: Text('Erreur lors de l\'ajout du véhicule: $error')),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Ajouter un Véhicule'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: <Widget>[
//               TextFormField(
//                 decoration: InputDecoration(labelText: 'Marque'),
//                 validator: (value) {
//                   if (value!.isEmpty) {
//                     return 'Veuillez entrer la marque';
//                   }
//                   return null;
//                 },
//                 onSaved: (value) => _make = value,
//               ),
//               TextFormField(
//                 decoration: InputDecoration(labelText: 'Modèle'),
//                 validator: (value) {
//                   if (value!.isEmpty) {
//                     return 'Veuillez entrer le modèle';
//                   }
//                   return null;
//                 },
//                 onSaved: (value) => _model = value,
//               ),
//               TextFormField(
//                 decoration: InputDecoration(labelText: 'Année'),
//                 validator: (value) {
//                   if (value!.isEmpty) {
//                     return 'Veuillez entrer l\'année';
//                   }
//                   return null;
//                 },
//                 onSaved: (value) => _year = value,
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _submit,
//                 child: Text('Ajouter'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
