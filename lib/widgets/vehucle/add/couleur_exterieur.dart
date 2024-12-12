import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:flutter/material.dart';

class ColorExt extends StatelessWidget {
  final String? selectedEnergy;
  final List<String> energies;
  final Function(String?) onChanged;

  ColorExt({
    Key? key,
    required this.selectedEnergy,
    required this.energies,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomeFieldVehiculeAnnonce(
      label: 'Coleur Exterieur',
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
    //               'Exterieur',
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
          insetPadding: EdgeInsets.all(16),
          child: Container(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Exterieur',
                  style: TextStyle(
                    fontSize: 16, // Augmenté pour plus de visibilité.
                    fontWeight: FontWeight.bold,
                    color:
                        Color(0xFFEF6C00), // Orange vif pour le thème garage.
                    shadows: [
                      Shadow(
                        offset: Offset(2, 2),
                        blurRadius: 6.0,
                        color: Color(
                            0x55000000), // Ombre subtile pour effet premium.
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: energies.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          onChanged(energies[index]);
                          Navigator.pop(context); // Ferme la dialog
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(vertical: 4),
                          decoration: BoxDecoration(
                            color: index % 2 == 0
                                ? Color(
                                    0xFFF3F4F6) // Gris clair pour alternance
                                : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ListTile(
                            // leading: Icon(
                            //   Icons
                            //       .energy_savings_leaf, // Icône liée à l'énergie.
                            //   color: Color(
                            //       0xFFEF6C00), // Icône orange pour le thème.
                            // ),
                            title: Text(
                              energies[index],
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Ferme la dialog sans sélection
                  },
                  child: Text(
                    'Annuler',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFB71C1C), // Rouge pour annuler
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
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
