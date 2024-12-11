import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:flutter/material.dart';

class Typevender extends StatelessWidget {
  final String? selectedEnergy;
  final List<String> data;
  final Function(String?) onChanged;
  final String? errorText;

  Typevender({
    Key? key,
    required this.selectedEnergy,
    required this.data,
    required this.onChanged,
    this.errorText,
  }) : super(key: key);

  // @override
  // Widget build(BuildContext context) {
  //   return CustomeFieldVehiculeAnnonce(
  //     label: 'Type de vendeur',
  //     required: true,
  //     isDropdown: true,
  //     value: selectedEnergy, // La valeur sélectionnée
  //     onTap: () {
  //       _showEnergyDialog(context); // Afficher la boîte de dialogue
  //     },

  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomeFieldVehiculeAnnonce(
          label: 'Type de vendeur',
          required: true,
          isDropdown: true,
          value: selectedEnergy, // La valeur sélectionnée
          onTap: () {
            _showEnergyDialog(context); // Afficher la boîte de dialogue
          },
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              errorText!,
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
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
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(data[index]),
                      onTap: () {
                        onChanged(data[index]);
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
