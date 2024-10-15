import 'package:flutter/material.dart';

class EntretienScreen extends StatefulWidget {
  const EntretienScreen({super.key});

  @override
  _EntretienScreenState createState() => _EntretienScreenState();
}

class _EntretienScreenState extends State<EntretienScreen> {
  // Liste des services d'entretien avec leurs prix respectifs
  final List<Map<String, dynamic>> entretienServices = [
    {'service': 'Vidange', 'prix': 90},
    {'service': 'Révision', 'prix': 150},
    {'service': 'Contrôle des pneus', 'prix': 40},
    {
      'service': 'Changement des filtres (huile, air, habitacle, carburant)',
      'prix': 100
    },
    {'service': 'Changement du liquide de refroidissement', 'prix': 60},
    {'service': 'Alignement et équilibrage des roues', 'prix': 80},
    {'service': 'Remplacement des balais d\'essuie-glaces', 'prix': 30},
    {'service': 'Recharge de la climatisation', 'prix': 120},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Services d\'Entretien'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: entretienServices.length,
          itemBuilder: (context, index) {
            // Récupérer le service et le prix correspondant
            String service = entretienServices[index]['service'];
            int prix = entretienServices[index]['prix'];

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
