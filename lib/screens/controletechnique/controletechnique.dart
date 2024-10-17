import 'package:flutter/material.dart';

class ControleTechniqueScreen extends StatefulWidget {
  const ControleTechniqueScreen({super.key});

  @override
  _ControleTechniqueScreenState createState() =>
      _ControleTechniqueScreenState();
}

class _ControleTechniqueScreenState extends State<ControleTechniqueScreen> {
  // Liste des services de contrôle technique avec leurs prix respectifs
  final List<Map<String, dynamic>> controleTechniqueServices = [
    {
      'service': 'Préparation pour le passage au contrôle technique',
      'prix': 100
    },
    {'service': 'Pré-contrôle technique', 'prix': 80},
    {'service': 'Réparation post-contrôle technique', 'prix': 150},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Services de Contrôle Technique'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: controleTechniqueServices.length,
          itemBuilder: (context, index) {
            // Récupérer le service et le prix correspondant
            String service = controleTechniqueServices[index]['service'];
            int prix = controleTechniqueServices[index]['prix'];

            return Card(
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(
                  service,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  'Prix: \$${prix}', // Affichage du prix
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
