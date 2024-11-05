// import 'package:flutter/material.dart';

// class MultiSelectEquipments extends StatefulWidget {
//   final List<String> allEquipments;
//   final Function(List<String>)
//       onSelectionChanged; // Callback pour transmettre les éléments sélectionnés

//   MultiSelectEquipments(
//       {required this.allEquipments, required this.onSelectionChanged});

//   @override
//   _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
// }

// class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
//   List<String> _selectedEquipments = [];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Equipements'),
//         GestureDetector(
//           onTap: _showMultiSelectDialog,
//           child: AbsorbPointer(
//             child: TextFormField(
//               decoration: const InputDecoration(
//                 hintText: 'Sélectionner des équipements',
//                 border: OutlineInputBorder(),
//               ),
//               controller:
//                   TextEditingController(text: _selectedEquipments.join(', ')),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _showMultiSelectDialog() async {
//     List<String> selected = await showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return MultiSelectDialog(
//           allEquipments: widget.allEquipments,
//           initiallySelected: _selectedEquipments,
//         );
//       },
//     );

//     if (selected != null) {
//       setState(() {
//         _selectedEquipments = selected;
//       });
//       widget.onSelectionChanged(
//           _selectedEquipments); // Transmet les valeurs au parent
//     }
//   }
// }

// class MultiSelectDialog extends StatefulWidget {
//   final List<String> allEquipments;
//   final List<String> initiallySelected;

//   MultiSelectDialog(
//       {required this.allEquipments, required this.initiallySelected});

//   @override
//   _MultiSelectDialogState createState() => _MultiSelectDialogState();
// }

// class _MultiSelectDialogState extends State<MultiSelectDialog> {
//   List<String> _tempSelectedEquipments = [];

//   @override
//   void initState() {
//     super.initState();
//     _tempSelectedEquipments = List.from(widget.initiallySelected);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: const Text('Sélectionner des équipements'),
//       content: SingleChildScrollView(
//         child: ListBody(
//           children: widget.allEquipments.map((equipment) {
//             return CheckboxListTile(
//               title: Text(equipment),
//               value: _tempSelectedEquipments.contains(equipment),
//               onChanged: (bool? value) {
//                 setState(() {
//                   if (value == true) {
//                     _tempSelectedEquipments.add(equipment);
//                   } else {
//                     _tempSelectedEquipments.remove(equipment);
//                   }
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ),
//       actions: [
//         TextButton(
//           child: const Text('Annuler'),
//           onPressed: () {
//             Navigator.of(context).pop(widget.initiallySelected);
//           },
//         ),
//         ElevatedButton(
//           child: const Text('Valider'),
//           onPressed: () {
//             Navigator.of(context).pop(_tempSelectedEquipments);
//           },
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class MultiSelectEquipments extends StatefulWidget {
//   final List<Map<String, dynamic>> allEquipments; // Changer le type ici
//   final Function(List<Map<String, dynamic>>)
//       onSelectionChanged; // Callback pour transmettre les éléments sélectionnés

//   MultiSelectEquipments({
//     required this.allEquipments,
//     required this.onSelectionChanged,
//   });

//   @override
//   _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
// }

// class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
//   List<Map<String, dynamic>> _selectedEquipments = [];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Equipements'),
//         GestureDetector(
//           onTap: _showMultiSelectDialog,
//           child: AbsorbPointer(
//             child: TextFormField(
//               decoration: const InputDecoration(
//                 hintText: 'Sélectionner des équipements',
//                 border: OutlineInputBorder(),
//               ),
//               controller: TextEditingController(
//                 text: _selectedEquipments.map((e) => e['name']).join(', '),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _showMultiSelectDialog() async {
//     List<Map<String, dynamic>> selected = await showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return MultiSelectDialog(
//           allEquipments: widget.allEquipments,
//           initiallySelected: _selectedEquipments,
//         );
//       },
//     );

//     if (selected != null) {
//       setState(() {
//         _selectedEquipments = selected;
//       });
//       widget.onSelectionChanged(
//           _selectedEquipments); // Transmet les valeurs au parent
//     }
//   }
// }

// class MultiSelectDialog extends StatefulWidget {
//   final List<Map<String, dynamic>> allEquipments;
//   final List<Map<String, dynamic>> initiallySelected;

//   MultiSelectDialog({
//     required this.allEquipments,
//     required this.initiallySelected,
//   });

//   @override
//   _MultiSelectDialogState createState() => _MultiSelectDialogState();
// }

// class _MultiSelectDialogState extends State<MultiSelectDialog> {
//   List<Map<String, dynamic>> _tempSelectedEquipments = [];

//   @override
//   void initState() {
//     super.initState();
//     _tempSelectedEquipments = List.from(widget.initiallySelected);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: const Text('Sélectionner des équipements'),
//       content: SingleChildScrollView(
//         child: ListBody(
//           children: widget.allEquipments.map((equipment) {
//             return CheckboxListTile(
//               title: Text(equipment['name']),
//               value: _tempSelectedEquipments.contains(equipment),
//               onChanged: (bool? value) {
//                 setState(() {
//                   if (value == true) {
//                     _tempSelectedEquipments.add(equipment);
//                   } else {
//                     _tempSelectedEquipments
//                         .removeWhere((e) => e['id'] == equipment['id']);
//                   }
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ),
//       actions: [
//         TextButton(
//           child: const Text('Annuler'),
//           onPressed: () {
//             Navigator.of(context).pop(widget.initiallySelected);
//           },
//         ),
//         ElevatedButton(
//           child: const Text('Valider'),
//           onPressed: () {
//             Navigator.of(context).pop(_tempSelectedEquipments);
//           },
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class MultiSelectEquipments extends StatefulWidget {
//   final List<Map<String, dynamic>> allEquipments; // Liste des équipements
//   final Function(List<Map<String, dynamic>>)
//       onSelectionChanged; // Callback pour transmettre les éléments sélectionnés

//   MultiSelectEquipments({
//     required this.allEquipments,
//     required this.onSelectionChanged,
//   });

//   @override
//   _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
// }

// class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
//   List<Map<String, dynamic>> _selectedEquipments =
//       []; // Liste des équipements sélectionnés

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Equipements'),
//         GestureDetector(
//           onTap: _showMultiSelectDialog,
//           child: AbsorbPointer(
//             child: TextFormField(
//               decoration: const InputDecoration(
//                 hintText: 'Sélectionner des équipements',
//                 border: OutlineInputBorder(),
//               ),
//               controller: TextEditingController(
//                 text: _selectedEquipments.map((e) => e['name']).join(', '),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _showMultiSelectDialog() async {
//     List<Map<String, dynamic>>? selected =
//         await showDialog<List<Map<String, dynamic>>>(
//       context: context,
//       builder: (BuildContext context) {
//         return MultiSelectDialog(
//           allEquipments: widget.allEquipments,
//           initiallySelected: _selectedEquipments,
//         );
//       },
//     );

//     // Vérifie si la sélection n'est pas null
//     if (selected != null) {
//       setState(() {
//         _selectedEquipments =
//             selected; // Mettez à jour les équipements sélectionnés
//       });
//       widget.onSelectionChanged(
//           _selectedEquipments); // Transmet les valeurs au parent
//     }
//   }
// }

// class MultiSelectDialog extends StatefulWidget {
//   final List<Map<String, dynamic>> allEquipments; // Liste des équipements
//   final List<Map<String, dynamic>> initiallySelected; // Sélection initiale

//   MultiSelectDialog({
//     required this.allEquipments,
//     required this.initiallySelected,
//   });

//   @override
//   _MultiSelectDialogState createState() => _MultiSelectDialogState();
// }

// class _MultiSelectDialogState extends State<MultiSelectDialog> {
//   List<Map<String, dynamic>> _tempSelectedEquipments =
//       []; // Liste temporaire des équipements sélectionnés

//   @override
//   void initState() {
//     super.initState();
//     _tempSelectedEquipments = List.from(widget
//         .initiallySelected); // Initialiser avec les équipements sélectionnés
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: const Text('Sélectionner des équipements'),
//       content: SingleChildScrollView(
//         child: ListBody(
//           children: widget.allEquipments.map((equipment) {
//             return CheckboxListTile(
//               title: Text(equipment['name']),
//               value: _tempSelectedEquipments.any((e) =>
//                   e['id'] ==
//                   equipment['id']), // Vérifie si l'équipement est sélectionné
//               onChanged: (bool? value) {
//                 setState(() {
//                   if (value == true) {
//                     _tempSelectedEquipments
//                         .add(equipment); // Ajoute l'équipement
//                   } else {
//                     _tempSelectedEquipments.removeWhere((e) =>
//                         e['id'] == equipment['id']); // Retire l'équipement
//                   }
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ),
//       actions: [
//         TextButton(
//           child: const Text('Annuler'),
//           onPressed: () {
//             Navigator.of(context)
//                 .pop(); // Ferme la boîte de dialogue sans retourner de valeur
//           },
//         ),
//         ElevatedButton(
//           child: const Text('Valider'),
//           onPressed: () {
//             Navigator.of(context).pop(
//                 _tempSelectedEquipments); // Retourne les équipements sélectionnés
//           },
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class MultiSelectEquipments extends StatefulWidget {
//   final List<String> allEquipments;
//   final Function(List<String>)
//       onSelectionChanged; // Callback pour transmettre les éléments sélectionnés

//   MultiSelectEquipments({
//     required this.allEquipments,
//     required this.onSelectionChanged,
//   });

//   @override
//   _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
// }

// class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
//   List<String> _selectedEquipments = [];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Équipements'),
//         GestureDetector(
//           onTap: _showMultiSelectDialog,
//           child: AbsorbPointer(
//             child: TextFormField(
//               decoration: const InputDecoration(
//                 hintText: 'Sélectionner des équipements',
//                 border: OutlineInputBorder(),
//               ),
//               controller: TextEditingController(
//                 text: _selectedEquipments.join(', '),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _showMultiSelectDialog() async {
//     List<String> selected = await showDialog(
//           context: context,
//           builder: (BuildContext context) {
//             return MultiSelectDialog(
//               allEquipments: widget.allEquipments,
//               initiallySelected: _selectedEquipments,
//             );
//           },
//         ) ??
//         []; // Assurez-vous de fournir une liste vide si `null` est retourné

//     if (selected.isNotEmpty) {
//       setState(() {
//         _selectedEquipments = selected;
//       });
//       widget.onSelectionChanged(
//           _selectedEquipments); // Transmet les valeurs au parent
//     }
//   }
// }

// class MultiSelectDialog extends StatefulWidget {
//   final List<String> allEquipments;
//   final List<String> initiallySelected;

//   MultiSelectDialog({
//     required this.allEquipments,
//     required this.initiallySelected,
//   });

//   @override
//   _MultiSelectDialogState createState() => _MultiSelectDialogState();
// }

// class _MultiSelectDialogState extends State<MultiSelectDialog> {
//   List<String> _tempSelectedEquipments = [];

//   @override
//   void initState() {
//     super.initState();
//     _tempSelectedEquipments = List.from(widget.initiallySelected);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: const Text('Sélectionner des équipements'),
//       content: SingleChildScrollView(
//         child: ListBody(
//           children: widget.allEquipments.map((equipment) {
//             return CheckboxListTile(
//               title: Text(equipment),
//               value: _tempSelectedEquipments.contains(equipment),
//               onChanged: (bool? value) {
//                 setState(() {
//                   if (value == true) {
//                     _tempSelectedEquipments.add(equipment);
//                   } else {
//                     _tempSelectedEquipments.remove(equipment);
//                   }
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ),
//       actions: [
//         TextButton(
//           child: const Text('Annuler'),
//           onPressed: () {
//             Navigator.of(context).pop(widget.initiallySelected);
//           },
//         ),
//         ElevatedButton(
//           child: const Text('Valider'),
//           onPressed: () {
//             Navigator.of(context).pop(_tempSelectedEquipments);
//           },
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';

class MultiSelectEquipments extends StatefulWidget {
  final List<Map<String, dynamic>> allEquipments; // Updated type
  final Function(List<Map<String, dynamic>>)
      onSelectionChanged; // Updated callback type

  MultiSelectEquipments({
    required this.allEquipments,
    required this.onSelectionChanged,
  });

  @override
  _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
}

class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
  List<Map<String, dynamic>> _selectedEquipments = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // const Text('Équipements'),
        GestureDetector(
          onTap: _showMultiSelectDialog,
          child: AbsorbPointer(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Sélectionner des équipements',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
              controller: TextEditingController(
                text: _selectedEquipments
                    .map((e) => e['name'])
                    .join(', '), // Display names
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showMultiSelectDialog() async {
    List<Map<String, dynamic>> selected = await showDialog(
          context: context,
          builder: (BuildContext context) {
            return MultiSelectDialog(
              allEquipments: widget.allEquipments,
              initiallySelected: _selectedEquipments,
            );
          },
        ) ??
        []; // Ensure a list is returned

    if (selected.isNotEmpty) {
      setState(() {
        _selectedEquipments = selected;
      });
      widget.onSelectionChanged(
          _selectedEquipments); // Pass the selected maps back
    }
  }
}

class MultiSelectDialog extends StatefulWidget {
  final List<Map<String, dynamic>> allEquipments; // Updated type
  final List<Map<String, dynamic>> initiallySelected;

  MultiSelectDialog({
    required this.allEquipments,
    required this.initiallySelected,
  });

  @override
  _MultiSelectDialogState createState() => _MultiSelectDialogState();
}

class _MultiSelectDialogState extends State<MultiSelectDialog> {
  List<Map<String, dynamic>> _tempSelectedEquipments = [];

  @override
  void initState() {
    super.initState();
    _tempSelectedEquipments = List.from(widget.initiallySelected);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Sélectionner des équipements'),
      content: SingleChildScrollView(
        child: ListBody(
          children: widget.allEquipments.map((equipment) {
            return CheckboxListTile(
              title: Text(equipment['name']),
              value: _tempSelectedEquipments.contains(equipment),
              onChanged: (bool? value) {
                setState(() {
                  if (value == true) {
                    _tempSelectedEquipments.add(equipment);
                  } else {
                    _tempSelectedEquipments.remove(equipment);
                  }
                });
              },
            );
          }).toList(),
        ),
      ),
      actions: [
        TextButton(
          child: const Text('Annuler'),
          onPressed: () {
            Navigator.of(context).pop(widget.initiallySelected);
          },
        ),
        ElevatedButton(
          child: const Text('Valider'),
          onPressed: () {
            Navigator.of(context).pop(_tempSelectedEquipments);
          },
        ),
      ],
    );
  }
}
