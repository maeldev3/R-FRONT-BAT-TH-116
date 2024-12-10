import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:flutter/material.dart';

class NiveauEquipement extends StatelessWidget {
  final String? selectedEnergy;
  final List<String> energies;
  final Function(String?) onChanged;

  NiveauEquipement({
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
  //             selectedEnergy ?? 'Niveau Equipement',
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
      label: 'Niveau Equipement',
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
    //               'Niveau Equipement',
    //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
            mainAxisSize:
                MainAxisSize.min, // Ajuste la taille en fonction du contenu
            children: [
              Text(
                'Niveau Equipement',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height *
                      0.5, // Limite la hauteur
                ),
                child: ListView.builder(
                  itemCount: energies.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(energies[index]),
                      onTap: () {
                        onChanged(energies[index]);
                        Navigator.pop(context); // Ferme la bottom sheet
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Ferme la bottom sheet
                },
                child: Text('Annuler'),
              ),
            ],
          ),
        );
      },
    );
  }
}
