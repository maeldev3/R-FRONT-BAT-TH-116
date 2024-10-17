import 'package:flutter/material.dart';

class ReparationScreen extends StatefulWidget {
  const ReparationScreen({super.key});

  @override
  _ReparationScreenState createState() => _ReparationScreenState();
}

class _ReparationScreenState extends State<ReparationScreen> {
  // Liste des réparations avec leurs prix respectifs
  final List<Map<String, dynamic>> repairs = [
    {'service': 'Mécanique', 'prix': 150},
    {'service': 'Électronique', 'prix': 200},
    {'service': 'Carrosserie', 'prix': 250},
    {
      'service': 'Réparation des freins (changement des plaquettes et disques)',
      'prix': 180
    },
    {'service': 'Réparation des suspensions', 'prix': 220},
    {'service': 'Changement de la courroie de distribution', 'prix': 300},
    {'service': 'Réparation du système d\'échappement', 'prix': 170},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations de Réparation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: repairs.length,
          itemBuilder: (context, index) {
            // Récupérer le service et le prix correspondant
            String service = repairs[index]['service'];
            int prix = repairs[index]['prix'];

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
