// import 'package:automoto/models/motifs/motif_model.dart';
// import 'package:automoto/models/services/services_model.dart';
// import 'package:automoto/services/Motifs/motifs_service.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// class PrestationService extends StatefulWidget {
//   final List<int> selectedMotifIndices;
//   final List<int> selectedServicesId;
//   final Function(List<int>, List<int>) onDataSelected;
//   // Constructeur avec le paramètre sélectionné
//   PrestationService(
//       this.selectedMotifIndices, this.selectedServicesId, this.onDataSelected,
//       {Key? key})
//       : super(key: key);

//   @override
//   _PrestationServiceState createState() => _PrestationServiceState();
// }

// class _PrestationServiceState extends State<PrestationService> {
//   late Future<List<Motifs>> futureMotifs;
//   final MotifsService _motifsService = MotifsService();
//   List<Services> _servicesList = [];

//   Future<List<Services>> _loadServicesByMotif(int motifId) async {
//     try {
//       final services = await _motifsService.fetchAllServicesByMotifId(motifId);
//       setState(() {
//         _servicesList = services; // Assigner les services récupérés
//       });
//       return services;
//     } catch (e) {
//       Fluttertoast.showToast(
//         msg: 'Erreur lors de la récupération des Services d\'un Motif: $e',
//         toastLength: Toast.LENGTH_LONG,
//         gravity: ToastGravity.BOTTOM,
//       );
//       return [];
//     }
//   }

//   Map<String, List<int>> _logSelectedIds() {
//     return {
//       "motifs": widget.selectedMotifIndices,
//       "services": widget.selectedServicesId,
//     };
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 4,
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: const [
//                 Icon(Icons.handyman, color: Colors.black),
//                 SizedBox(width: 8),
//                 Text(
//                   'Prestation Service',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             _buildFilterSection(
//               title: 'Motifs',
//               options: [
//                 {"id": 3, "name": "Accessoires"},
//                 {"id": 6, "name": "Autres Services"},
//                 {"id": 4, "name": "Contrôle technique"},
//                 {"id": 5, "name": "Diagnostic"},
//                 {"id": 1, "name": "Entretien"},
//                 {"id": 2, "name": "Réparation"}
//               ],
//               selectedIndices: widget.selectedMotifIndices,
//               onSelect: (id) {
//                 setState(() {
//                   if (widget.selectedMotifIndices.contains(id)) {
//                     widget.selectedMotifIndices.remove(id); // Supprimer
//                   } else {
//                     widget.selectedMotifIndices.add(id); // Ajouter
//                   }
//                 });

//                 // Afficher le modal avec l'ID sélectionné
//                 _showModal(id);
//                 _logSelectedIds();
//               },
//             ),
//             const SizedBox(height: 16),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildFilterSection({
//     required String title,
//     required List<Map<String, dynamic>> options,
//     required List<int> selectedIndices,
//     required Function(int) onSelect,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 8),
//         Wrap(
//           spacing: 8,
//           children: options.asMap().entries.map((entry) {
//             int index = entry.key;
//             Map<String, dynamic> option = entry.value;
//             bool isSelected = selectedIndices.contains(option["id"]);
//             return ChoiceChip(
//               label: Text(option["name"]),
//               selected: isSelected,
//               selectedColor: Colors.black,
//               labelStyle: TextStyle(
//                 color: isSelected ? Colors.white : Colors.black,
//               ),
//               onSelected: (isSelected) {
//                 onSelect(option["id"]);
//               },
//             );
//           }).toList(),
//         ),
//       ],
//     );
//   }

//   void _showModal(int motifId) async {
//     List<Services> services = await _loadServicesByMotif(motifId);

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (BuildContext context) {
//         TextEditingController searchController = TextEditingController();
//         List<Services> filteredServices = services;

//         return StatefulBuilder(
//           builder: (context, setState) {
//             return Padding(
//               padding: EdgeInsets.all(16.0),
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(
//                   maxHeight: 600, // Set the max height
//                   minHeight: 200, // Set the min height
//                   maxWidth:
//                       double.infinity, // Max width can be the screen width
//                   minWidth: 300, // Set the min width if needed
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // Modal Header
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           "Prestation Service",
//                           style: TextStyle(
//                               fontSize: 18, fontWeight: FontWeight.bold),
//                         ),
//                         IconButton(
//                           icon: Icon(Icons.close),
//                           onPressed: () {
//                             Navigator.of(context).pop();
//                           },
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 8),
//                     // Search Bar
//                     TextField(
//                       controller: searchController,
//                       onChanged: (value) {
//                         setState(() {
//                           filteredServices = services
//                               .where((service) => service.name!
//                                   .toLowerCase()
//                                   .contains(value.toLowerCase()))
//                               .toList();
//                         });
//                       },
//                       decoration: InputDecoration(
//                         prefixIcon: Icon(Icons.search),
//                         hintText: "Chercher",
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 16),
//                     // Services List
//                     Expanded(
//                       child: filteredServices.isEmpty
//                           ? Center(
//                               child: Text("Aucun service disponible."),
//                             )
//                           : ListView.builder(
//                               itemCount: filteredServices.length,
//                               itemBuilder: (context, index) {
//                                 final service = filteredServices[index];
//                                 return CheckboxListTile(
//                                   title: Text(service.name!),
//                                   value: widget.selectedServicesId
//                                       .contains(int.parse(service.id!)),
//                                   onChanged: (bool? selected) {
//                                     setState(() {
//                                       if (selected != null) {
//                                         if (selected) {
//                                           widget.selectedServicesId
//                                               .add(int.parse(service.id!));
//                                         } else {
//                                           widget.selectedServicesId
//                                               .remove(int.parse(service.id!));
//                                           _showDeselectionModal(
//                                               int.parse(service.id!));
//                                         }
//                                       }
//                                     });
//                                     _logSelectedIds(); // Appeler la méthode ici

//                                     print(
//                                         "Motifs sélectionnés: ${widget.selectedMotifIndices}");
//                                     print(
//                                         "Services sélectionnés: ${widget.selectedServicesId}");
//                                   },
//                                 );
//                               },
//                             ),
//                     ),
//                     // Action Buttons
//                     Padding(
//                       padding: const EdgeInsets.only(top: 16.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           // Cancel Button
//                           Expanded(
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 Navigator.of(context).pop();
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors
//                                     .deepPurple, // Change to purple background for cancel
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(
//                                       10), // Increased corner radius
//                                 ),
//                                 padding: EdgeInsets.symmetric(
//                                     vertical: 10), // Increased vertical padding
//                                 elevation:
//                                     5, // Adding elevation for a raised effect
//                               ),
//                               child: Text(
//                                 "Annuler",
//                                 style: TextStyle(
//                                   fontSize: 12, // Increased font size
//                                   fontWeight:
//                                       FontWeight.w700, // Bold font weight
//                                   color: Colors.white, // White text color
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 8), // Space between the buttons

//                           Expanded(
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 Navigator.of(context).pop();
//                                 // You can handle the 'OK' action here if needed
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors
//                                     .redAccent, // Changed to orange background for OK
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(
//                                       10), // Increased corner radius
//                                 ),
//                                 padding: EdgeInsets.symmetric(
//                                     vertical: 10), // Increased vertical padding
//                                 elevation:
//                                     5, // Adding elevation for a raised effect
//                               ),
//                               child: Text(
//                                 "OK",
//                                 style: TextStyle(
//                                   fontSize: 12, // Increased font size
//                                   fontWeight:
//                                       FontWeight.w700, // Bold font weight
//                                   color: Colors.white, // White text color
//                                 ),
//                               ),
//                             ),
//                           ),
// //                         ],
// //                       ),
// //                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   // Nouveau modal pour les désélections
//   void _showDeselectionModal(int serviceId) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text("Service Désélectionné"),
//           content:
//               Text("Vous avez désélectionné le service avec ID: $serviceId"),
//           actions: <Widget>[
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop(); // Fermer le modal
//               },
//               child: Text('OK'),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

import 'package:automoto/models/services/services_model.dart';
import 'package:automoto/services/Motifs/motifs_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PrestationService extends StatefulWidget {
  final List<int> selectedMotifIndices;
  final List<int> selectedServicesId;
  final List<String> specialiteOptions;
  final List<String> selectedServicesName;
  final Function(List<int>, List<int>, List<String>) onDataSelected;
  final Function(String) onspecialiteOptionsChanged;

  PrestationService({
    required this.selectedMotifIndices,
    required this.selectedServicesId,
    required this.onDataSelected,
    required this.selectedServicesName,
    required this.specialiteOptions,
    required this.onspecialiteOptionsChanged,
    Key? key,
  }) : super(key: key);
  @override
  _PrestationServiceState createState() => _PrestationServiceState();
}

class _PrestationServiceState extends State<PrestationService> {
  final MotifsService _motifsService = MotifsService();
  List<Services> _servicesList = [];
  String? selectedSpelcialite;
  Future<List<Services>> _loadServicesByMotif(int motifId) async {
    try {
      final services = await _motifsService.fetchAllServicesByMotifId(motifId);
      setState(() {
        _servicesList = services;
      });
      return services;
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Erreur lors de la récupération des services: $e',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
      );
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.handyman, color: Colors.black),
                SizedBox(width: 8),
                Text(
                  'Prestation Service',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Spécialité',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: widget.specialiteOptions.map((ville) {
                return ChoiceChip(
                  label: Text(ville),
                  selected: selectedSpelcialite == ville,
                  onSelected: (isSelected) {
                    setState(() {
                      selectedSpelcialite = isSelected ? ville : null;
                    });
                    widget
                        .onspecialiteOptionsChanged(selectedSpelcialite ?? '');
                  },
                );
              }).toList(),
            ),
            _buildFilterSection(
              title: 'Motifs',
              options: [
                {"id": 1, "name": "Entretien"},
                {"id": 2, "name": "Réparation"},
                {"id": 3, "name": "Accessoires"},
                {"id": 4, "name": "Contrôle technique"},
                {"id": 5, "name": "Diagnostic"},
                {"id": 6, "name": "Dépannage"},
                {"id": 7, "name": "Nettoyage"},
                {"id": 8, "name": "Autres Services"}
              ],
              selectedIndices: widget.selectedMotifIndices,
              onSelect: (id) {
                setState(() {
                  if (widget.selectedMotifIndices.contains(id)) {
                    widget.selectedMotifIndices.remove(id);
                  } else {
                    widget.selectedMotifIndices.add(id);
                  }
                });
                _showModal(id);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterSection({
    required String title,
    required List<Map<String, dynamic>> options,
    required List<int> selectedIndices,
    required Function(int) onSelect,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: options.map((option) {
            bool isSelected = selectedIndices.contains(option["id"]);
            return ChoiceChip(
              label: Text(option["name"]),
              selected: isSelected,
              selectedColor: Colors.black,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
              ),
              onSelected: (isSelected) {
                onSelect(option["id"]);
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  // void _showModal(int motifId) async {
  //   List<Services> services = await _loadServicesByMotif(motifId);

  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  //     ),
  //     builder: (BuildContext context) {
  //       TextEditingController searchController = TextEditingController();
  //       List<Services> filteredServices = services;

  //       return StatefulBuilder(
  //         builder: (context, setState) {
  //           return Padding(
  //             padding: const EdgeInsets.all(16.0),
  //             child: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     const Text(
  //                       "Prestation Service",
  //                       style: TextStyle(
  //                           fontSize: 18, fontWeight: FontWeight.bold),
  //                     ),
  //                     IconButton(
  //                       icon: const Icon(Icons.close),
  //                       onPressed: () {
  //                         Navigator.of(context).pop();
  //                       },
  //                     ),
  //                   ],
  //                 ),
  //                 const SizedBox(height: 8),
  //                 TextField(
  //                   controller: searchController,
  //                   onChanged: (value) {
  //                     setState(() {
  //                       filteredServices = services
  //                           .where((service) => service.name!
  //                               .toLowerCase()
  //                               .contains(value.toLowerCase()))
  //                           .toList();
  //                     });
  //                   },
  //                   decoration: InputDecoration(
  //                     prefixIcon: const Icon(Icons.search),
  //                     hintText: "Chercher",
  //                     border: OutlineInputBorder(
  //                       borderRadius: BorderRadius.circular(10),
  //                     ),
  //                   ),
  //                 ),
  //                 const SizedBox(height: 16),
  //                 Expanded(
  //                   child: filteredServices.isEmpty
  //                       ? const Center(
  //                           child: Text("Aucun service disponible."),
  //                         )
  //                       : ListView.builder(
  //                           itemCount: filteredServices.length,
  //                           itemBuilder: (context, index) {
  //                             final service = filteredServices[index];
  //                             return CheckboxListTile(
  //                               title: Text(service.name!),
  //                               value: widget.selectedServicesId
  //                                   .contains(int.parse(service.id!)),
  //                               onChanged: (bool? selected) {
  //                                 setState(() {
  //                                   if (selected == true) {
  //                                     widget.selectedServicesId
  //                                         .add(int.parse(service.id!));
  //                                   } else {
  //                                     widget.selectedServicesId
  //                                         .remove(int.parse(service.id!));
  //                                   }
  //                                 });
  //                                 // widget.onDataSelected(
  //                                 //     widget.selectedMotifIndices,
  //                                 //     widget.selectedServicesId);
  //                               },
  //                             );
  //                           },
  //                         ),
  //                 ),

  //                 // Action Buttons
  //                 Padding(
  //                   padding: const EdgeInsets.only(top: 16.0),
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                     children: [
  //                       // Cancel Button
  //                       Expanded(
  //                         child: ElevatedButton(
  //                           onPressed: () {
  //                             Navigator.of(context).pop();
  //                           },
  //                           style: ElevatedButton.styleFrom(
  //                             backgroundColor: Colors
  //                                 .deepPurple, // Change to purple background for cancel
  //                             shape: RoundedRectangleBorder(
  //                               borderRadius: BorderRadius.circular(
  //                                   10), // Increased corner radius
  //                             ),
  //                             padding: EdgeInsets.symmetric(
  //                                 vertical: 10), // Increased vertical padding
  //                             elevation:
  //                                 5, // Adding elevation for a raised effect
  //                           ),
  //                           child: Text(
  //                             "Annuler",
  //                             style: TextStyle(
  //                               fontSize: 12, // Increased font size
  //                               fontWeight: FontWeight.w700, // Bold font weight
  //                               color: Colors.white, // White text color
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                       SizedBox(width: 8), // Space between the buttons

  //                       Expanded(
  //                         child: ElevatedButton(
  //                           onPressed: () {
  //                             widget.onDataSelected(widget.selectedMotifIndices,
  //                                 widget.selectedServicesId);

  //                             // Ferme le modal
  //                             Navigator.of(context).pop();
  //                           },
  //                           style: ElevatedButton.styleFrom(
  //                             backgroundColor: Colors
  //                                 .redAccent, // Changed to orange background for OK
  //                             shape: RoundedRectangleBorder(
  //                               borderRadius: BorderRadius.circular(
  //                                   10), // Increased corner radius
  //                             ),
  //                             padding: EdgeInsets.symmetric(
  //                                 vertical: 10), // Increased vertical padding
  //                             elevation:
  //                                 5, // Adding elevation for a raised effect
  //                           ),
  //                           child: Text(
  //                             "OK",
  //                             style: TextStyle(
  //                               fontSize: 12, // Increased font size
  //                               fontWeight: FontWeight.w700, // Bold font weight
  //                               color: Colors.white, // White text color
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  void _showModal(int motifId) async {
    List<Services> services = await _loadServicesByMotif(motifId);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        TextEditingController searchController = TextEditingController();
        List<Services> filteredServices = services;

        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Prestation Service",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        filteredServices = services
                            .where((service) => service.name!
                                .toLowerCase()
                                .contains(value.toLowerCase()))
                            .toList();
                      });
                    },
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: "Chercher",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: filteredServices.isEmpty
                        ? const Center(
                            child: Text("Aucun service disponible."),
                          )
                        : ListView.builder(
                            itemCount: filteredServices.length,
                            itemBuilder: (context, index) {
                              final service = filteredServices[index];
                              return CheckboxListTile(
                                title: Text(service.name!),
                                value: widget.selectedServicesId
                                    .contains(int.parse(service.id!)),
                                onChanged: (bool? selected) {
                                  setState(() {
                                    if (selected == true) {
                                      widget.selectedServicesId
                                          .add(int.parse(service.id!));
                                      widget.selectedServicesName
                                          .add(service.name!);
                                    } else {
                                      widget.selectedServicesId
                                          .remove(int.parse(service.id!));
                                      widget.selectedServicesName
                                          .remove(service.name!);
                                    }
                                  });
                                },
                              );
                            },
                          ),
                  ),

                  // Action Buttons
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Cancel Button
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 10),
                              elevation: 5,
                            ),
                            child: Text(
                              "Annuler",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 8), // Space between the buttons

                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              widget.onDataSelected(
                                  widget.selectedMotifIndices,
                                  widget.selectedServicesId,
                                  widget.selectedServicesName);

                              // Ferme le modal
                              Navigator.of(context).pop();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 10),
                              elevation: 5,
                            ),
                            child: Text(
                              "OK",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
