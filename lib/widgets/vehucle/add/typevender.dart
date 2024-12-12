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
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize:
                MainAxisSize.min, // Ajuste la taille en fonction du contenu
            children: [
              Text(
                'Type de vendeur',
                style: const TextStyle(
                  fontSize: 22, // Plus visible et professionnel.
                  fontWeight: FontWeight.bold,
                  color:
                      Color(0xFFEF6C00), // Orange vibrant pour le thème garage.
                  shadows: [
                    Shadow(
                      offset:
                          Offset(2, 2), // Ombre pour un effet tridimensionnel.
                      blurRadius: 6.0,
                      color:
                          Color(0x55000000), // Effet premium avec ombre douce.
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.5,
                ),
                child: ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(
                        data[index],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87, // Couleur lisible.
                        ),
                      ),
                      // leading: Icon(
                      //   Icons.storefront, // Icône de magasin pour un vendeur.
                      //   color: Color(0xFFEF6C00),
                      // ),
                      tileColor: index % 2 == 0
                          ? Color(0xFFF3F4F6) // Gris clair pour alternance.
                          : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      onTap: () {
                        onChanged(data[index]);
                        Navigator.pop(context); // Ferme la bottom sheet
                      },
                      selected: false, // Par défaut, aucune sélection.
                      selectedTileColor:
                          Color(0xFFFFE0B2), // Orange pâle si sélectionné.
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context); // Ferme la bottom sheet
                },
                icon: const Icon(Icons.cancel, color: Colors.white),
                label: const Text(
                  'Annuler',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFFB71C1C), // Rouge sombre pour annulation.
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
