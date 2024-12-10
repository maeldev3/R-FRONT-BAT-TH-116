import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:flutter/material.dart';

class EnergySelection extends StatelessWidget {
  final String? selectedEnergy;
  final List<String> energies;
  final Function(String?) onChanged;

  EnergySelection({
    Key? key,
    required this.selectedEnergy,
    required this.energies,
    required this.onChanged,
  }) : super(key: key);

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
  //             selectedEnergy ?? 'Énergie',
  //             style: TextStyle(fontSize: 12),
  //           ),
  //           Icon(Icons.arrow_drop_down),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return CustomeFieldVehiculeAnnonce(
      label: 'Énergie',
      isDropdown: true, // Indique qu'il s'agit d'un menu déroulant
      value: selectedEnergy, // La valeur sélectionnée
      onTap: () {
        _showEnergyDialog(context); // Afficher la boîte de dialogue
      },
    );
  }

  void _showEnergyDialog(BuildContext context) {
    // showDialog(
    //   context: context,
    //   builder: (BuildContext context) {
    //     return Dialog(
    //       insetPadding: EdgeInsets.all(16),
    //       child: Container(
    //         padding: EdgeInsets.all(16),
    //         child: Column(
    //           mainAxisSize: MainAxisSize.min,
    //           children: [
    //             Text(
    //               'Sélectionnez une énergie',
    //               style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
    //             ),
    //             SizedBox(height: 16),
    //             Expanded(
    //               child: ListView.builder(
    //                 shrinkWrap: true,
    //                 itemCount: energies.length,
    //                 itemBuilder: (context, index) {
    //                   return ListTile(
    //                     title: Text(energies[index]),
    //                     onTap: () {
    //                       onChanged(energies[index]);
    //                       Navigator.pop(context); // Close the dialog
    //                     },
    //                   );
    //                 },
    //               ),
    //             ),
    //             SizedBox(height: 16),
    //             ElevatedButton(
    //               onPressed: () {
    //                 Navigator.pop(
    //                     context); // Close the dialog without selection
    //               },
    //               child: Text('Annuler'),
    //             ),
    //           ],
    //         ),
    //       ),
    //     );
    //   },
    // );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          insetPadding: EdgeInsets.all(16),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Choisissez',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: energies.map((energy) {
                    return ChoiceChip(
                      label: Text(
                        energy,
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
                          Navigator.pop(context); // Close the dialog
                        }
                      },
                    );
                  }).toList(),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Close the dialog
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[400], // Bouton Annuler gris
                  ),
                  child: Text(
                    'Annuler',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
