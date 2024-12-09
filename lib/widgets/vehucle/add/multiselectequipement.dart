// import 'package:flutter/material.dart';

// class MultiSelectEquipments extends StatefulWidget {
//   final List<Map<String, dynamic>> allEquipments; // Updated type
//   final Function(List<Map<String, dynamic>>)
//       onSelectionChanged; // Updated callback type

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
//         // const Text('Équipements'),
//         GestureDetector(
//           onTap: _showMultiSelectDialog,
//           child: AbsorbPointer(
//             child: TextFormField(
//               decoration: InputDecoration(
//                 hintText: 'Sélectionner des équipements',
//                 filled: true,
//                 fillColor: Colors.grey[100],
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//               controller: TextEditingController(
//                 text: _selectedEquipments
//                     .map((e) => e['name'])
//                     .join(', '), // Display names
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _showMultiSelectDialog() async {
//     List<Map<String, dynamic>> selected = await showDialog(
//           context: context,
//           builder: (BuildContext context) {
//             return MultiSelectDialog(
//               allEquipments: widget.allEquipments,
//               initiallySelected: _selectedEquipments,
//             );
//           },
//         ) ??
//         []; // Ensure a list is returned

//     if (selected.isNotEmpty) {
//       setState(() {
//         _selectedEquipments = selected;
//       });
//       widget.onSelectionChanged(
//           _selectedEquipments); // Pass the selected maps back
//     }
//   }
// }

// class MultiSelectDialog extends StatefulWidget {
//   final List<Map<String, dynamic>> allEquipments; // Updated type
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
//       title: const Text(
//         'Sélectionner des équipements',
//         style: TextStyle(
//           fontSize: 15, // Définissez la taille de police souhaitée ici
//         ),
//       ),
//       content: SingleChildScrollView(
//         child: ListBody(
//           children: widget.allEquipments.map((equipment) {
//             return CheckboxListTile(
//               title: Text(
//                 equipment['name'],
//                 style: TextStyle(
//                   fontSize: 14, // Définissez la taille de police souhaitée ici
//                 ),
//               ),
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

// import 'package:automoto/models/Equipement.dart';
// import 'package:flutter/material.dart';

// class MultiSelectEquipments extends StatefulWidget {
//   final List<Equipement> allEquipments;
//   final Function(List<Equipement>) onSelectionChanged;

//   MultiSelectEquipments({
//     required this.allEquipments,
//     required this.onSelectionChanged,
//   });

//   @override
//   _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
// }

// class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
//   List<Equipement> _selectedEquipments = [];
//   @override
//   void initState() {
//     super.initState();
//     print('All Equipments: ${widget.allEquipments}');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         GestureDetector(
//           onTap: _showMultiSelectDialog,
//           child: AbsorbPointer(
//             child: TextFormField(
//               decoration: InputDecoration(
//                 hintText: 'Sélectionner des équipements',
//                 filled: true,
//                 fillColor: Colors.grey[100],
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//               controller: TextEditingController(
//                 text: _selectedEquipments.map((e) => e.nom).join(', '),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _showMultiSelectDialog() async {
//     List<Equipement>? selected = await showDialog<List<Equipement>>(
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
//       widget.onSelectionChanged(_selectedEquipments);
//     }
//   }
// }

// class MultiSelectDialog extends StatefulWidget {
//   final List<Equipement> allEquipments;
//   final List<Equipement> initiallySelected;

//   MultiSelectDialog({
//     required this.allEquipments,
//     required this.initiallySelected,
//   });

//   @override
//   _MultiSelectDialogState createState() => _MultiSelectDialogState();
// }

// class _MultiSelectDialogState extends State<MultiSelectDialog> {
//   late List<Equipement> _tempSelectedEquipments;

//   @override
//   void initState() {
//     super.initState();
//     _tempSelectedEquipments = List.from(widget.initiallySelected);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text(
//         'Sélectionner des équipements',
//         style: TextStyle(
//           fontWeight: FontWeight.bold,
//           color: Colors.blueAccent,
//         ),
//       ),
//       content: SingleChildScrollView(
//         child: ListBody(
//           children: widget.allEquipments.map((equipment) {
//             return CheckboxListTile(
//               title: Text(
//                 equipment!.nom!,
//                 style: const TextStyle(fontSize: 14),
//               ),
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
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       actions: [
//         TextButton(
//           style: TextButton.styleFrom(
//             foregroundColor: Colors.redAccent,
//             textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//           onPressed: () {
//             Navigator.of(context).pop(widget.initiallySelected);
//           },
//           child: const Text('Annuler'),
//         ),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blueAccent,
//             foregroundColor: Colors.white,
//             textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//           ),
//           onPressed: () {
//             Navigator.of(context).pop(_tempSelectedEquipments);
//           },
//           child: const Text('Valider'),
//         ),
//       ],
//     );
//   }
// }

// import 'package:automoto/models/Equipement.dart';
// import 'package:flutter/material.dart';

// class MultiSelectEquipments extends StatefulWidget {
//   final List<Equipement> allEquipments;
//   final Function(List<Equipement>) onSelectionChanged;

//   MultiSelectEquipments({
//     required this.allEquipments,
//     required this.onSelectionChanged,
//   });

//   @override
//   _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
// }

// class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
//   List<Equipement> _selectedEquipments = [];

//   @override
//   void initState() {
//     super.initState();
//     print('All Equipments: ${widget.allEquipments.map((e) => e.nom).toList()}');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         GestureDetector(
//           onTap: _showMultiSelectDialog,
//           child: AbsorbPointer(
//             child: TextFormField(
//               decoration: InputDecoration(
//                 hintText: 'Sélectionner des équipements',
//                 filled: true,
//                 fillColor: Colors.grey[100],
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//               controller: TextEditingController(
//                 text: _selectedEquipments.map((e) => e.nom).join(', '),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _showMultiSelectDialog() async {
//     List<Equipement>? selected = await showDialog<List<Equipement>>(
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
//       print(
//           'Selected Equipments: ${_selectedEquipments.map((e) => e.nom).toList()}');
//       widget.onSelectionChanged(_selectedEquipments);
//     }
//   }
// }

// class MultiSelectDialog extends StatefulWidget {
//   final List<Equipement> allEquipments;
//   final List<Equipement> initiallySelected;

//   MultiSelectDialog({
//     required this.allEquipments,
//     required this.initiallySelected,
//   });

//   @override
//   _MultiSelectDialogState createState() => _MultiSelectDialogState();
// }

// class _MultiSelectDialogState extends State<MultiSelectDialog> {
//   late List<Equipement> _tempSelectedEquipments;

//   @override
//   void initState() {
//     super.initState();
//     _tempSelectedEquipments = List.from(widget.initiallySelected);
//     print(
//         'Initially Selected Equipments: ${_tempSelectedEquipments.map((e) => e.nom).toList()}');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text(
//         'Sélectionner des équipements',
//         style: TextStyle(
//           fontWeight: FontWeight.bold,
//           color: Colors.blueAccent,
//         ),
//       ),
//       content: SingleChildScrollView(
//         child: ListBody(
//           children: widget.allEquipments.map((equipment) {
//             return CheckboxListTile(
//               title: Text(
//                 equipment!.nom!,
//                 style: const TextStyle(fontSize: 14),
//               ),
//               value: _tempSelectedEquipments.contains(equipment),
//               onChanged: (bool? value) {
//                 setState(() {
//                   if (value == true) {
//                     print('list: ${equipment}');
//                     _tempSelectedEquipments.add(equipment);
//                     print('Added: ${equipment.nom}');
//                   } else {
//                     _tempSelectedEquipments.remove(equipment);
//                     print('Removed: ${equipment.nom}');
//                   }
//                 });
//               },
//             );
//           }).toList(),
//         ),
//       ),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       actions: [
//         TextButton(
//           style: TextButton.styleFrom(
//             foregroundColor: Colors.redAccent,
//             textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//           onPressed: () {
//             Navigator.of(context).pop(widget.initiallySelected);
//           },
//           child: const Text('Annuler'),
//         ),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blueAccent,
//             foregroundColor: Colors.white,
//             textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//           ),
//           onPressed: () {
//             print(
//                 'Final Selected Equipments: ${_tempSelectedEquipments.map((e) => e.nom).toList()}');
//             Navigator.of(context).pop(_tempSelectedEquipments);
//           },
//           child: const Text('Valider'),
//         ),
//       ],
//     );
//   }
// }

// import 'package:automoto/models/Equipement.dart';
// import 'package:flutter/material.dart';

// class MultiSelectEquipments extends StatefulWidget {
//   final List<Equipement> allEquipments;
//   final Function(List<int>)
//       onSelectionChanged; // Change pour renvoyer les IDs sélectionnés

//   MultiSelectEquipments({
//     required this.allEquipments,
//     required this.onSelectionChanged,
//   });

//   @override
//   _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
// }

// class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
//   List<int> _selectedEquipmentIds = []; // Liste des IDs sélectionnés

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         GestureDetector(
//           onTap: _showMultiSelectDialog,
//           child: AbsorbPointer(
//             child: TextFormField(
//               decoration: InputDecoration(
//                 hintText: 'Sélectionner des équipements',
//                 filled: true,
//                 fillColor: Colors.grey[100],
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//               controller: TextEditingController(
//                 text: _selectedEquipmentIds
//                     .map((id) =>
//                         widget.allEquipments.firstWhere((e) => e.id == id).nom)
//                     .join(', '),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   void _showMultiSelectDialog() async {
//     List<int>? selectedIds = await showDialog<List<int>>(
//       context: context,
//       builder: (BuildContext context) {
//         return MultiSelectDialog(
//           allEquipments: widget.allEquipments,
//           initiallySelectedIds: _selectedEquipmentIds,
//         );
//       },
//     );

//     if (selectedIds != null) {
//       setState(() {
//         _selectedEquipmentIds = selectedIds;
//       });
//       widget.onSelectionChanged(_selectedEquipmentIds);
//     }
//   }
// }

// class MultiSelectDialog extends StatefulWidget {
//   final List<Equipement> allEquipments;
//   final List<int> initiallySelectedIds;

//   MultiSelectDialog({
//     required this.allEquipments,
//     required this.initiallySelectedIds,
//   });

//   @override
//   _MultiSelectDialogState createState() => _MultiSelectDialogState();
// }

// class _MultiSelectDialogState extends State<MultiSelectDialog> {
//   late List<int> _tempSelectedIds;

//   @override
//   void initState() {
//     super.initState();
//     _tempSelectedIds = List.from(widget.initiallySelectedIds);
//     print('allEquipments ${widget.allEquipments}');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text(
//         'Sélectionner des équipements',
//         style: TextStyle(
//           color: Colors.blueAccent,
//           fontSize: 24.0,
//         ),
//       ),
//       content: SingleChildScrollView(
//         child: ListBody(
//           children: widget.allEquipments.map((equipment) {
//             // Vérifier si l'élément a un parentId non nul
//             if (equipment.parentId == null) {
//               // Si parentId est null, n'affichez pas l'élément avec une Checkbox
//               return Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white, // Couleur de fond
//                   borderRadius: BorderRadius.circular(8), // Coins arrondis
//                   // boxShadow: [
//                   //   BoxShadow(
//                   //     color: Colors.grey.withOpacity(0.2), // Couleur de l'ombre
//                   //     spreadRadius: 2, // Étendue de l'ombre
//                   //     blurRadius: 6, // Flou de l'ombre
//                   //     offset:
//                   //         const Offset(0, 3), // Déplacement de l'ombre (x, y)
//                   //   ),
//                   // ],
//                 ),
//                 margin: EdgeInsets.symmetric(vertical: 4),
//                 child: ListTile(
//                   title: Text(
//                     equipment.nom!,
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight
//                           .w600, // Poids pour un texte plus professionnel
//                     ),
//                   ),
//                 ),
//               );
//             } else {
//               // Si parentId n'est pas null, affichez la CheckboxListTile
//               return Container(
//                 decoration: BoxDecoration(
//                     // border: Border.all(
//                     //   color:
//                     //       Colors.grey,
//                     //   width: 2.0,
//                     // ),
//                     // borderRadius: BorderRadius.circular(8),
//                     ),
//                 margin: EdgeInsets.symmetric(vertical: 4),
//                 child: CheckboxListTile(
//                   title: Text(
//                     equipment.nom!,
//                     style: const TextStyle(fontSize: 14),
//                   ),
//                   value: _tempSelectedIds.contains(equipment.id),
//                   onChanged: (bool? value) {
//                     setState(() {
//                       if (value == true) {
//                         _tempSelectedIds.add(equipment.id!);
//                       } else {
//                         _tempSelectedIds.remove(equipment.id);
//                       }
//                     });
//                   },
//                 ),
//               );
//             }
//           }).toList(),
//         ),
//       ),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       actions: [
//         TextButton(
//           style: TextButton.styleFrom(
//             foregroundColor: Colors.redAccent,
//             textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//           ),
//           onPressed: () {
//             Navigator.of(context).pop(widget.initiallySelectedIds);
//           },
//           child: const Text('Annuler'),
//         ),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blueAccent,
//             foregroundColor: Colors.white,
//             textStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//           ),
//           onPressed: () {
//             Navigator.of(context).pop(_tempSelectedIds);
//           },
//           child: const Text('Valider'),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:automoto/models/Equipement.dart';

class MultiSelectEquipments extends StatefulWidget {
  final List<Equipement> allEquipments;
  final Function(List<int>) onSelectionChanged;

  const MultiSelectEquipments({
    required this.allEquipments,
    required this.onSelectionChanged,
    Key? key,
  }) : super(key: key);

  @override
  _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
}

class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
  List<int> _selectedEquipmentIds = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: _showBottomSheet,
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
                text: _selectedEquipmentIds
                    .map((id) =>
                        widget.allEquipments.firstWhere((e) => e.id == id).nom)
                    .join(', '),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showBottomSheet() async {
    final selectedIds = await showModalBottomSheet<List<int>>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return MultiSelectBottomSheet(
          allEquipments: widget.allEquipments,
          initiallySelectedIds: _selectedEquipmentIds,
        );
      },
    );

    if (selectedIds != null) {
      setState(() {
        _selectedEquipmentIds = selectedIds;
      });
      widget.onSelectionChanged(_selectedEquipmentIds);
    }
  }
}

class MultiSelectBottomSheet extends StatefulWidget {
  final List<Equipement> allEquipments;
  final List<int> initiallySelectedIds;

  const MultiSelectBottomSheet({
    required this.allEquipments,
    required this.initiallySelectedIds,
    Key? key,
  }) : super(key: key);

  @override
  _MultiSelectBottomSheetState createState() => _MultiSelectBottomSheetState();
}

class _MultiSelectBottomSheetState extends State<MultiSelectBottomSheet> {
  late List<int> _tempSelectedIds;
  String _searchQuery = '';
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _tempSelectedIds = List.from(widget.initiallySelectedIds);
  }

  @override
  Widget build(BuildContext context) {
    final filteredEquipments = widget.allEquipments.where((equipment) {
      final matchesSearch =
          equipment.nom!.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory =
          _selectedCategory == null || equipment.parentId == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Sélectionner des équipements',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),

          const SizedBox(height: 16),
          // Barre de recherche
          TextField(
            decoration: InputDecoration(
              hintText: 'Ex : Feux arrières, Bluetooth, …',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
          const SizedBox(height: 16),

          // Wrap(
          //   spacing: 8,
          //   children: [
          //     _buildCategoryButton('Extérieur'),
          //     _buildCategoryButton('Intérieur'),
          //     _buildCategoryButton('Confort'),
          //     _buildCategoryButton('Sécurité'),
          //     _buildCategoryButton('Antivol'),
          //   ],
          // ),

          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.6,
            ),
            child: ListView.builder(
              itemCount: filteredEquipments.length,
              itemBuilder: (context, index) {
                final equipment = filteredEquipments[index];

                if (equipment.parentId == null) {
                  return Container(
                    margin:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.white,
                          Colors.blueAccent.withOpacity(0.05)
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.blueAccent.withOpacity(0.2),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blueAccent.withOpacity(0.1),
                          blurRadius: 8,
                          spreadRadius: 2,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Ajout d'une icône ou image
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.blueAccent.withOpacity(0.1),
                          child: Icon(
                            Icons.build_rounded,
                            color: Colors.blueAccent,
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Texte avec styles améliorés
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                equipment.nom!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return CheckboxListTile(
                    title: Text(
                      equipment.nom!,
                      style: const TextStyle(fontSize: 14),
                    ),
                    value: _tempSelectedIds.contains(equipment.id),
                    onChanged: (bool? value) {
                      setState(() {
                        if (value == true) {
                          _tempSelectedIds.add(equipment.id!);
                        } else {
                          _tempSelectedIds.remove(equipment.id);
                        }
                      });
                    },
                  );
                }
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: () =>
                    Navigator.pop(context, widget.initiallySelectedIds),
                icon: const Icon(Icons.cancel, color: Colors.redAccent),
                label: const Text(
                  'Annuler',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context, _tempSelectedIds),
                icon: const Icon(Icons.check, color: Colors.white),
                label: const Text(
                  'Valider',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryButton(String category) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _selectedCategory = _selectedCategory == category ? null : category;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: _selectedCategory == category
            ? Colors.blueAccent
            : Colors.grey[300],
        foregroundColor:
            _selectedCategory == category ? Colors.white : Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(category),
    );
  }
}



// class _MultiSelectBottomSheetState extends State<MultiSelectBottomSheet> {
//   late List<int> _tempSelectedIds;
//   String _searchQuery = '';
//   String? _selectedCategory;

//   @override
//   void initState() {
//     super.initState();
//     _tempSelectedIds = List.from(widget.initiallySelectedIds);
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Liste filtrée basée sur la recherche et la catégorie sélectionnée
//     final filteredEquipments = widget.allEquipments.where((equipment) {
//       final matchesSearch =
//           equipment.nom!.toLowerCase().contains(_searchQuery.toLowerCase());
//       final matchesCategory =
//           _selectedCategory == null || equipment.category == _selectedCategory;
//       return matchesSearch && matchesCategory;
//     }).toList();

//     return Padding(
//       padding: EdgeInsets.only(
//         left: 16,
//         right: 16,
//         top: 16,
//         bottom: MediaQuery.of(context).viewInsets.bottom + 16,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             'Sélectionner des équipements',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.blueAccent,
//             ),
//           ),
//           const SizedBox(height: 16),
//           // Barre de recherche
//           TextField(
//             decoration: InputDecoration(
//               hintText: 'Ex : Feux arrières, Bluetooth, …',
//               prefixIcon: const Icon(Icons.search),
//               filled: true,
//               fillColor: Colors.grey[200],
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(8),
//                 borderSide: BorderSide.none,
//               ),
//             ),
//             onChanged: (value) {
//               setState(() {
//                 _searchQuery = value;
//               });
//             },
//           ),
//           const SizedBox(height: 16),

//           // Boutons de catégories
//           Wrap(
//             spacing: 8,
//             children: [
//               _buildCategoryButton('Extérieur'),
//               _buildCategoryButton('Intérieur'),
//               _buildCategoryButton('Confort'),
//               _buildCategoryButton('Sécurité'),
//               _buildCategoryButton('Antivol'),
//             ],
//           ),
//           const SizedBox(height: 16),

//           // Liste filtrée
//           ConstrainedBox(
//             constraints: BoxConstraints(
//               maxHeight: MediaQuery.of(context).size.height * 0.6,
//             ),
//             child: ListView.builder(
//               itemCount: filteredEquipments.length,
//               itemBuilder: (context, index) {
//                 final equipment = filteredEquipments[index];
//                 return CheckboxListTile(
//                   title: Text(
//                     equipment.nom!,
//                     style: const TextStyle(fontSize: 14),
//                   ),
//                   value: _tempSelectedIds.contains(equipment.id),
//                   onChanged: (bool? value) {
//                     setState(() {
//                       if (value == true) {
//                         _tempSelectedIds.add(equipment.id!);
//                       } else {
//                         _tempSelectedIds.remove(equipment.id);
//                       }
//                     });
//                   },
//                 );
//               },
//             ),
//           ),
//           const SizedBox(height: 16),

//           // Boutons de validation/annulation
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               TextButton.icon(
//                 onPressed: () =>
//                     Navigator.pop(context, widget.initiallySelectedIds),
//                 icon: const Icon(Icons.cancel, color: Colors.redAccent),
//                 label: const Text(
//                   'Annuler',
//                   style: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.redAccent,
//                   ),
//                 ),
//               ),
//               ElevatedButton.icon(
//                 onPressed: () => Navigator.pop(context, _tempSelectedIds),
//                 icon: const Icon(Icons.check, color: Colors.white),
//                 label: const Text(
//                   'Valider',
//                   style: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blueAccent,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCategoryButton(String category) {
//     return ElevatedButton(
//       onPressed: () {
//         setState(() {
//           _selectedCategory = _selectedCategory == category ? null : category;
//         });
//       },
//       style: ElevatedButton.styleFrom(
//         backgroundColor: _selectedCategory == category
//             ? Colors.blueAccent
//             : Colors.grey[300],
//         foregroundColor:
//             _selectedCategory == category ? Colors.white : Colors.black,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//       ),
//       child: Text(category),
//     );
//   }
// }
