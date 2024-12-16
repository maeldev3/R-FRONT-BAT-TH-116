import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:flutter/material.dart';

class CaracteristiqueWidget extends StatelessWidget {
  final String? selectedEnergy;
  final List<String> energies;
  final Function(String?) onChanged;

  CaracteristiqueWidget({
    Key? key,
    required this.selectedEnergy,
    required this.energies,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomeFieldVehiculeAnnonce(
      label: 'Caractéristique', // Label pour le champ
      required: false,
      isDropdown: true, // Indique qu'il s'agit d'un menu déroulant
      value: selectedEnergy, // La valeur sélectionnée
      onTap: () {
        _showEnergyDialog(context); // Afficher la boîte de dialogue
      },
    );
  }

  void _showEnergyDialog(BuildContext context) {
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
                  style: TextStyle(fontSize: 12),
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
