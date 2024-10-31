// import 'package:flutter/material.dart';
// import '../../../models/Equipement.dart';
// import '../../../models/Security.dart';

// class _MultiSelectExampleState extends State<MultiSelectExample> {
//   final TextEditingController _equipementController = TextEditingController();
//   final TextEditingController _securityController = TextEditingController();

//   List<Equipement> _selectedEquipements = [];
//   List<Securite> _selectedServices = [];

//   List<Equipement> _equipements = [
//     Equipement(id: "1", name: "Equipement 1"),
//     Equipement(id: "2", name: "Equipement 2"),
//     Equipement(id: "3", name: "Equipement 3"),
//   ];

//   List<Service> _services = [
//     Service(id: "1", name: "Service 1"),
//     Service(id: "2", name: "Service 2"),
//     Service(id: "3", name: "Service 3"),
//   ];

//   Future<void> _selectEquipements() async {
//     List<Equipement> selected = await showDialog(
//       context: context,
//       builder: (context) {
//         List<Equipement> tempSelected = List.from(_selectedEquipements);
//         return AlertDialog(
//           title: Text('Sélectionnez les Équipements'),
//           content: SingleChildScrollView(
//             child: ListBody(
//               children: _equipements.map((equipement) {
//                 return CheckboxListTile(
//                   title: Text(equipement.name),
//                   value: tempSelected.contains(equipement),
//                   onChanged: (bool? value) {
//                     setState(() {
//                       if (value == true) {
//                         tempSelected.add(equipement);
//                       } else {
//                         tempSelected.remove(equipement);
//                       }
//                     });
//                   },
//                 );
//               }).toList(),
//             ),
//           ),
//           actions: [
//             TextButton(
//               child: Text('Annuler'),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//             TextButton(
//               child: Text('Valider'),
//               onPressed: () {
//                 Navigator.of(context).pop(tempSelected);
//               },
//             ),
//           ],
//         );
//       },
//     );

//     if (selected != null) {
//       setState(() {
//         _selectedEquipements = selected;
//         _equipementController.text =
//             _selectedEquipements.map((e) => e.name).join(', ');
//       });
//     }
//   }

//   Future<void> _selectServices() async {
//     List<Service> selected = await showDialog(
//       context: context,
//       builder: (context) {
//         List<Service> tempSelected = List.from(_selectedServices);
//         return AlertDialog(
//           title: Text('Sélectionnez les Services'),
//           content: SingleChildScrollView(
//             child: ListBody(
//               children: _services.map((service) {
//                 return CheckboxListTile(
//                   title: Text(service.name),
//                   value: tempSelected.contains(service),
//                   onChanged: (bool? value) {
//                     setState(() {
//                       if (value == true) {
//                         tempSelected.add(service);
//                       } else {
//                         tempSelected.remove(service);
//                       }
//                     });
//                   },
//                 );
//               }).toList(),
//             ),
//           ),
//           actions: [
//             TextButton(
//               child: Text('Annuler'),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//             TextButton(
//               child: Text('Valider'),
//               onPressed: () {
//                 Navigator.of(context).pop(tempSelected);
//               },
//             ),
//           ],
//         );
//       },
//     );

//     if (selected != null) {
//       setState(() {
//         _selectedServices = selected;
//         _securityController.text =
//             _selectedServices.map((s) => s.name).join(', ');
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Sélection Multiple Exemple'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: _selectEquipements,
//                     child: AbsorbPointer(
//                       child: _buildTextField(
//                         controller: _equipementController,
//                         label: 'Équipements',
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: _selectServices,
//                     child: AbsorbPointer(
//                       child: _buildTextField(
//                         controller: _securityController,
//                         label: 'Services',
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//   }) {
//     return TextField(
//       controller: controller,
//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(),
//       ),
//     );
//   }
// }
