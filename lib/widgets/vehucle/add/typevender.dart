import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:flutter/material.dart';

class Typevender extends StatelessWidget {
  final String? selectedEnergy;
  final List<String> energies;
  final Function(String?) onChanged;

  Typevender({
    Key? key,
    required this.selectedEnergy,
    required this.energies,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomeFieldVehiculeAnnonce(
      label: 'Type de vendeur',
      required: true,
      isDropdown: true,
      value: selectedEnergy, // La valeur sélectionnée
      onTap: () {
        _showEnergyDialog(context); // Afficher la boîte de dialogue
      },
    );
  }

  void _showEnergyDialog(BuildContext context) {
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
                'Type de vendeur',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.5,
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
