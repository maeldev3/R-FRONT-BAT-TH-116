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

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _showEnergyDialog(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedEnergy ?? 'Énergie',
              style: TextStyle(fontSize: 16),
            ),
            Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  void _showEnergyDialog(BuildContext context) {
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
                  'Sélectionnez une énergie',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: energies.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(energies[index]),
                        onTap: () {
                          onChanged(energies[index]);
                          Navigator.pop(context); // Close the dialog
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                        context); // Close the dialog without selection
                  },
                  child: Text('Annuler'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
