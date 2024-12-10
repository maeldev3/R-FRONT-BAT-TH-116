import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:flutter/material.dart';

class Consommation extends StatelessWidget {
  final String? selectedEnergy;
  final List<String> energies;
  final Function(String?) onChanged;

  Consommation({
    Key? key,
    required this.selectedEnergy,
    required this.energies,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomeFieldVehiculeAnnonce(
      label: 'Consommation',
      isDropdown: true, // Indique qu'il s'agit d'un menu déroulant
      value: selectedEnergy, // La valeur sélectionnée
      onTap: () {
        _showEnergyDialog(context); // Afficher la boîte de dialogue
      },
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return GestureDetector(
  //     onTap: () {
  //       _showEnergyDialog(context);
  //     },
  //     child: Container(
  //       height: 53,
  //       padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  //       decoration: BoxDecoration(
  //         color: Color(0xFFE7E0E8),
  //         borderRadius: BorderRadius.circular(8),
  //       ),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Text(
  //             selectedEnergy ?? 'Consommation',
  //             style: TextStyle(fontSize: 12),
  //           ),
  //           Icon(Icons.arrow_drop_down),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // void _showEnergyDialog(BuildContext context) {
  //   showDialog(
  //     context: context,

  //     builder: (BuildContext context) {
  //       return Dialog(
  //         insetPadding: EdgeInsets.all(16),
  //         child: Container(
  //           padding: EdgeInsets.all(16),
  //           child: Container(
  //             padding: EdgeInsets.all(16),
  //             height: MediaQuery.of(context).size.height * 2,
  //             child: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Text(
  //                   'Consommation',
  //                   style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
  //                 ),
  //                 SizedBox(height: 16),
  //                 Expanded(
  //                   child: ListView.builder(
  //                     shrinkWrap: true,
  //                     itemCount: energies.length,
  //                     itemBuilder: (context, index) {
  //                       return ListTile(
  //                         title: Text(energies[index]),
  //                         onTap: () {
  //                           onChanged(energies[index]);
  //                           Navigator.pop(context); // Close the dialog
  //                         },
  //                       );
  //                     },
  //                   ),
  //                 ),
  //                 SizedBox(height: 16),
  //                 ElevatedButton(
  //                   onPressed: () {
  //                     Navigator.pop(
  //                         context); // Close the dialog without selection
  //                   },
  //                   child: Text('Annuler'),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
  void _showEnergyDialog(BuildContext context) {
    // showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true,
    //   shape: RoundedRectangleBorder(
    //     borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    //   ),
    //   builder: (context) {
    //     return Padding(
    //       padding: EdgeInsets.all(16),
    //       child: Column(
    //         mainAxisSize:
    //             MainAxisSize.min, // Ajuste la taille en fonction du contenu
    //         children: [
    //           Text(
    //             'Consommation',
    //             style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
    //           ),
    //           SizedBox(height: 16),
    //           ConstrainedBox(
    //             constraints: BoxConstraints(
    //               maxHeight: MediaQuery.of(context).size.height * 0.5,
    //             ),
    //             child: ListView.builder(
    //               itemCount: energies.length,
    //               itemBuilder: (context, index) {
    //                 return ListTile(
    //                   title: Text(energies[index] + '  ' + 'L/100km'),
    //                   onTap: () {
    //                     onChanged(energies[index]);
    //                     Navigator.pop(context); // Ferme la bottom sheet
    //                   },
    //                 );
    //               },
    //             ),
    //           ),
    //           SizedBox(height: 16),
    //           ElevatedButton(
    //             onPressed: () {
    //               Navigator.pop(context); // Ferme la bottom sheet
    //             },
    //             child: Text('Annuler'),
    //           ),
    //         ],
    //       ),
    //     );
    //   },
    // );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Carburant',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: energies.map((energy) {
                  return ChoiceChip(
                    label: Text(
                      energy + ' ' + 'L/100 km',
                      style: TextStyle(fontSize: 14),
                    ),
                    selected: selectedEnergy == energy,
                    selectedColor: Colors.orange[100],
                    backgroundColor: Colors.grey[200],
                    labelStyle: TextStyle(
                      color: selectedEnergy == energy
                          ? Colors.orange
                          : Colors.black,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(
                        color: selectedEnergy == energy
                            ? Colors.orange
                            : Colors.grey[400]!,
                      ),
                    ),
                    onSelected: (bool isSelected) {
                      if (isSelected) {
                        onChanged(energy);
                        Navigator.pop(context); // Ferme la bottom sheet
                      }
                    },
                  );
                }).toList(),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Ferme la bottom sheet
                },
                child: Text(
                  'Annuler',
                  style: TextStyle(
                    color: Colors
                        .red, // Définir la couleur du texte (par exemple, rouge)
                    fontSize: 16, // Taille de la police
                    fontWeight: FontWeight.bold, // Mettre le texte en gras
                    letterSpacing: 1.2, // Espacement entre les lettres
                    height:
                        1.5, // Hauteur de ligne pour plus d'espacement vertical
                    fontFamily:
                        'Roboto', // Définir une police (facultatif, selon la police de votre projet)
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    // showModalBottomSheet(
    //   context: context,
    //   shape: RoundedRectangleBorder(
    //     borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    //   ),
    //   builder: (context) {
    //     return Padding(
    //       padding: EdgeInsets.all(16),
    //       child: Column(
    //         mainAxisSize: MainAxisSize.min, // Limite à la taille du contenu
    //         children: [
    //           Text(
    //             'Consommation',
    //             style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
    //           ),
    //           SizedBox(height: 16),
    //           ConstrainedBox(
    //             constraints: BoxConstraints(
    //               maxHeight: MediaQuery.of(context).size.height *
    //                   0.5, // Limite à 50% de l'écran
    //             ),
    //             child: ListView.builder(
    //               itemCount: energies.length,
    //               itemBuilder: (context, index) {
    //                 return ListTile(
    //                   title: Text(energies[index]),
    //                   onTap: () {
    //                     onChanged(energies[index]);
    //                     Navigator.pop(context);
    //                   },
    //                 );
    //               },
    //             ),
    //           ),
    //           SizedBox(height: 16),
    //           ElevatedButton(
    //             onPressed: () {
    //               Navigator.pop(context);
    //             },
    //             child: Text('Annuler'),
    //           ),
    //         ],
    //       ),
    //     );
    //   },
    // );

    // showModalBottomSheet(
    //   context: context,
    //   isScrollControlled:
    //       true, // Nécessaire pour permettre le défilement extensible
    //   shape: RoundedRectangleBorder(
    //     borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    //   ),
    //   builder: (context) {
    //     return DraggableScrollableSheet(
    //       initialChildSize: 0.5, // Commence à 50% de la hauteur de l'écran
    //       minChildSize: 0.3, // Hauteur minimale (30% de l'écran)
    //       maxChildSize: 0.9, // Hauteur maximale (90% de l'écran)
    //       builder: (context, scrollController) {
    //         return Padding(
    //           padding: EdgeInsets.all(16),
    //           child: Column(
    //             children: [
    //               Text(
    //                 'Consommation',
    //                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
    //               ),
    //               SizedBox(height: 16),
    //               Expanded(
    //                 child: ListView.builder(
    //                   controller: scrollController, // Attache le défilement
    //                   itemCount: energies.length,
    //                   itemBuilder: (context, index) {
    //                     return ListTile(
    //                       title: Text(energies[index]),
    //                       onTap: () {
    //                         onChanged(energies[index]);
    //                         Navigator.pop(context);
    //                       },
    //                     );
    //                   },
    //                 ),
    //               ),
    //               SizedBox(height: 16),
    //               ElevatedButton(
    //                 onPressed: () {
    //                   Navigator.pop(context);
    //                 },
    //                 child: Text('Annuler'),
    //               ),
    //             ],
    //           ),
    //         );
    //       },
    //     );
    //   },
    // );

// showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (context) {
//         return Padding(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             children: [
//               Text(
//                 'Consommation',
//                 style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 16),
//               Flexible(
//                 child: ListView.builder(
//                   itemCount: energies.length,
//                   itemBuilder: (context, index) {
//                     return ListTile(
//                       title: Text(energies[index]),
//                       onTap: () {
//                         onChanged(energies[index]);
//                         Navigator.pop(context);
//                       },
//                     );
//                   },
//                 ),
//               ),
//               SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 child: Text('Annuler'),
//               ),
//             ],
//           ),
//         );
//       },
//     );

// showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
//       ),
//       builder: (context) {
//         return LayoutBuilder(
//           builder: (context, constraints) {
//             return Container(
//               height: constraints.maxHeight * 0.6, // 60% de l'écran
//               padding: EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   Text(
//                     'Consommation',
//                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 16),
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: energies.length,
//                       itemBuilder: (context, index) {
//                         return ListTile(
//                           title: Text(energies[index]),
//                           onTap: () {
//                             onChanged(energies[index]);
//                             Navigator.pop(context);
//                           },
//                         );
//                       },
//                     ),
//                   ),
//                   SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed: () {
//                       Navigator.pop(context);
//                     },
//                     child: Text('Annuler'),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
  }
}
