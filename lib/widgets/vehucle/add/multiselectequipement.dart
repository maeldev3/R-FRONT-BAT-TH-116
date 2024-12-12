// import 'package:flutter/material.dart';
// import 'package:automoto/models/Equipement.dart';

// class MultiSelectEquipments extends StatefulWidget {
//   final List<Equipement> allEquipments;
//   final Function(List<int>) onSelectionChanged;

//   const MultiSelectEquipments({
//     required this.allEquipments,
//     required this.onSelectionChanged,
//     Key? key,
//   }) : super(key: key);

//   @override
//   _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
// }

// class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
//   List<int> _selectedEquipmentIds = [];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         GestureDetector(
//           onTap: _showBottomSheet,
//           child: AbsorbPointer(
//             child: TextFormField(
//               decoration: InputDecoration(
//                 hintText: 'Equipements',
//                 filled: true,
//                 fillColor: Color(0xFFE7E0E8),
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

//   void _showBottomSheet() async {
//     final selectedIds = await showModalBottomSheet<List<int>>(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (context) {
//         return MultiSelectBottomSheet(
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

// class MultiSelectBottomSheet extends StatefulWidget {
//   final List<Equipement> allEquipments;
//   final List<int> initiallySelectedIds;

//   const MultiSelectBottomSheet({
//     required this.allEquipments,
//     required this.initiallySelectedIds,
//     Key? key,
//   }) : super(key: key);

//   @override
//   _MultiSelectBottomSheetState createState() => _MultiSelectBottomSheetState();
// }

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
//     final filteredEquipments = widget.allEquipments.where((equipment) {
//       final matchesSearch =
//           equipment.nom!.toLowerCase().contains(_searchQuery.toLowerCase());
//       final matchesCategory =
//           _selectedCategory == null || equipment.parentId == _selectedCategory;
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

//           // Wrap(
//           //   spacing: 8,
//           //   children: [
//           //     _buildCategoryButton('Extérieur'),
//           //     _buildCategoryButton('Intérieur'),
//           //     _buildCategoryButton('Confort'),
//           //     _buildCategoryButton('Sécurité'),
//           //     _buildCategoryButton('Antivol'),
//           //   ],
//           // ),

//           const SizedBox(height: 16),
//           ConstrainedBox(
//             constraints: BoxConstraints(
//               maxHeight: MediaQuery.of(context).size.height * 0.6,
//             ),
//             child: ListView.builder(
//               itemCount: filteredEquipments.length,
//               itemBuilder: (context, index) {
//                 final equipment = filteredEquipments[index];

//                 if (equipment.parentId == null) {
//                   return Container(
//                     margin:
//                         const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//                     padding:
//                         const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           Colors.white,
//                           Colors.blueAccent.withOpacity(0.05)
//                         ],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: Colors.blueAccent.withOpacity(0.2),
//                         width: 1,
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.blueAccent.withOpacity(0.1),
//                           blurRadius: 8,
//                           spreadRadius: 2,
//                           offset: const Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       children: [
//                         // Ajout d'une icône ou image
//                         CircleAvatar(
//                           radius: 20,
//                           backgroundColor: Colors.blueAccent.withOpacity(0.1),
//                           child: Icon(
//                             Icons.build_rounded,
//                             color: Colors.blueAccent,
//                           ),
//                         ),
//                         const SizedBox(width: 16),
//                         // Texte avec styles améliorés
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(
//                                 equipment.nom!,
//                                 style: const TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                   color: Colors.black87,
//                                 ),
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 } else {
//                   return CheckboxListTile(
//                     title: Text(
//                       equipment.nom!,
//                       style: const TextStyle(fontSize: 14),
//                     ),
//                     value: _tempSelectedIds.contains(equipment.id),
//                     onChanged: (bool? value) {
//                       setState(() {
//                         if (value == true) {
//                           _tempSelectedIds.add(equipment.id!);
//                         } else {
//                           _tempSelectedIds.remove(equipment.id);
//                         }
//                       });
//                     },
//                   );
//                 }
//               },
//             ),
//           ),
//           const SizedBox(height: 16),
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
                hintText: 'Equipements',
                filled: true,
                fillColor: Color(0xFFE7E0E8),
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
  Set<int> _expandedParentIds = {}; // Garde la trace des parents déployés.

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
      return matchesSearch;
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
              fontSize: 20, // Augmenté pour plus de visibilité.
              fontWeight: FontWeight.w700, // Style plus robuste.
              color: Color(
                  0xFFEF6C00), // Couleur orange vibrante, associée aux garages.
              shadows: [
                Shadow(
                  offset: Offset(2, 2), // Effet d'ombre pour un aspect 3D.
                  blurRadius: 4.0,
                  color:
                      Color(0x55000000), // Ombre subtile pour un look premium.
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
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
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.6,
            ),
            child: ListView.builder(
              itemCount: filteredEquipments.length,
              itemBuilder: (context, index) {
                final equipment = filteredEquipments[index];

                if (equipment.parentId == null) {
                  // Élément parent
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (_expandedParentIds.contains(equipment.id)) {
                              _expandedParentIds.remove(equipment.id!);
                            } else {
                              _expandedParentIds.add(equipment.id!);
                            }
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 12),
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.grey[200]!,
                                Colors.grey[300]!,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.orange
                                  .withOpacity(0.8), // Couleur de bordure
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.build_circle, // Icône d'atelier ou autre
                                color: Colors.orange, // Couleur du thème
                              ),
                              const SizedBox(width: 16),
                              Text(
                                equipment.nom!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              const Spacer(),
                              Icon(
                                _expandedParentIds.contains(equipment.id)
                                    ? Icons.expand_less
                                    : Icons.expand_more,
                                color: Colors.black87,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_expandedParentIds.contains(equipment.id))
                        ...filteredEquipments
                            .where((e) => e.parentId == equipment.id)
                            .map((child) => CheckboxListTile(
                                  title: Text(
                                    child.nom!,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  value: _tempSelectedIds.contains(child.id),
                                  onChanged: (bool? value) {
                                    setState(() {
                                      if (value == true) {
                                        _tempSelectedIds.add(child.id!);
                                      } else {
                                        _tempSelectedIds.remove(child.id);
                                      }
                                    });
                                  },
                                ))
                            .toList(),
                    ],
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
          const SizedBox(height: 16),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     TextButton.icon(
          //       onPressed: () =>
          //           Navigator.pop(context, widget.initiallySelectedIds),
          //       icon: const Icon(Icons.cancel, color: Colors.redAccent),
          //       label: const Text(
          //         'Annuler',
          //         style: TextStyle(
          //           fontSize: 12,
          //           fontWeight: FontWeight.bold,
          //           color: Colors.redAccent,
          //         ),
          //       ),
          //     ),
          //     ElevatedButton.icon(
          //       onPressed: () => Navigator.pop(context, _tempSelectedIds),
          //       icon: const Icon(Icons.check, color: Colors.white),
          //       label: const Text(
          //         'Valider',
          //         style: TextStyle(
          //           fontSize: 12,
          //           fontWeight: FontWeight.bold,
          //         ),
          //       ),
          //       style: ElevatedButton.styleFrom(
          //         backgroundColor: Colors.blueAccent,
          //         shape: RoundedRectangleBorder(
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //       ),
          //     ),
          //   ],
          // ),

          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     TextButton.icon(
          //       onPressed: () {
          //         setState(() {
          //           _tempSelectedIds.clear(); // Réinitialiser les sélections.
          //         });
          //         Navigator.pop(context, []); // Retourne une liste vide.
          //       },
          //       icon: const Icon(Icons.cancel,
          //           color: Color(0xFFB71C1C)), // Couleur personnalisée.
          //       label: const Text(
          //         'Annuler',
          //         style: TextStyle(
          //           fontSize: 12,
          //           fontWeight: FontWeight.bold,
          //           color: Color(0xFFB71C1C), // Couleur personnalisée.
          //         ),
          //       ),
          //     ),
          //     ElevatedButton.icon(
          //       onPressed: () => Navigator.pop(context, _tempSelectedIds),
          //       icon: const Icon(Icons.check, color: Colors.white),
          //       label: const Text(
          //         'Valider',
          //         style: TextStyle(
          //           fontSize: 12,
          //           fontWeight: FontWeight.bold,
          //         ),
          //       ),
          //       style: ElevatedButton.styleFrom(
          //         backgroundColor: Color(0xFF1E88E5), // Couleur personnalisée.
          //         shape: RoundedRectangleBorder(
          //           borderRadius: BorderRadius.circular(8),
          //         ),
          //       ),
          //     ),
          //   ],
          // ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Bouton Annuler
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _tempSelectedIds.clear(); // Réinitialiser les sélections.
                  });

                  Navigator.pop(context, widget.initiallySelectedIds);
                },
                icon: const Icon(
                  Icons.settings_backup_restore, // Icône mécanique.
                  color:
                      Color(0xFFD32F2F), // Rouge garage (teinte plus foncée).
                ),
                label: const Text(
                  'Annuler',
                  style: TextStyle(
                    fontSize: 14, // Taille légèrement plus grande.
                    fontWeight: FontWeight.w600, // Style plus audacieux.
                    color: Color(0xFFD32F2F),
                  ),
                ),
                style: ButtonStyle(
                  overlayColor: MaterialStateProperty.all(
                    Color(0xFFFFCDD2), // Couleur de survol.
                  ),
                ),
              ),
              // Bouton Valider
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context, _tempSelectedIds);
                },
                icon: const Icon(
                  Icons.garage, // Icône liée au thème garage.
                  color: Colors.white,
                ),
                label: const Text(
                  'Valider',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF455A64), // Gris métallique.
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(12), // Angles plus arrondis.
                  ),
                  elevation: 5, // Légère ombre pour un effet 3D.
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
