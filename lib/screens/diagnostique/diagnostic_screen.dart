import 'package:flutter/material.dart';

class DiagnosticScreen extends StatefulWidget {
  const DiagnosticScreen({super.key});

  @override
  _DiagnosticScreenState createState() => _DiagnosticScreenState();
}

class _DiagnosticScreenState extends State<DiagnosticScreen> {
  // Liste des services de diagnostic avec leurs prix respectifs
  final List<Map<String, dynamic>> diagnosticServices = [
    {
      'service': 'Détection de pannes ou vérification de l\'état général',
      'prix': 120
    },
    {'service': 'Diagnostic électronique avancé', 'prix': 200},
    {'service': 'Test de batterie et alternateur', 'prix': 50},
    {'service': 'Diagnostic du système de climatisation', 'prix': 180},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Services de Diagnostic'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: diagnosticServices.length,
          itemBuilder: (context, index) {
            // Récupérer le service et le prix correspondant
            String service = diagnosticServices[index]['service'];
            int prix = diagnosticServices[index]['prix'];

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
