import 'package:flutter/material.dart';
import '../../models/inspections/inspection.dart';
import '../../repositories/inspection_repository.dart';
import '../../api/api_inspections.dart';

class AddInspectionScreen extends StatefulWidget {
  @override
  _AddInspectionScreenState createState() => _AddInspectionScreenState();
}

class _AddInspectionScreenState extends State<AddInspectionScreen> {
  final TextEditingController _garageIdController = TextEditingController();
  final TextEditingController _clientIdController = TextEditingController();
  final TextEditingController _typeController = TextEditingController();
  final TextEditingController _rapportController = TextEditingController();
  final TextEditingController _prixController = TextEditingController();
  final TextEditingController _automotoIdController =
      TextEditingController(); // Nouveau contrôleur
  final TextEditingController _automotoTypeController =
      TextEditingController(); // Nouveau contrôleur

  final InspectionRepository _inspectionRepository =
      InspectionRepository(ApiInspections());

  // Méthode pour enregistrer l'inspection
  Future<void> _saveInspection() async {
    try {
      final inspection = Inspections(
        garageId: int.tryParse(_garageIdController.text),
        clientId: int.tryParse(_clientIdController.text),
        type: _typeController.text,
        rapport: _rapportController.text,
        prix: double.tryParse(_prixController.text),
        automotoId:
            int.tryParse(_automotoIdController.text), // Récupérer automotoId
        automotoType: _automotoTypeController.text, // Récupérer automotoType
      );

      await _inspectionRepository.createInspection(inspection);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Inspection ajoutée avec succès !')),
      );

      // Réinitialiser les champs
      _garageIdController.clear();
      _clientIdController.clear();
      _typeController.clear();
      _rapportController.clear();
      _prixController.clear();
      _automotoIdController.clear(); // Réinitialiser automotoId
      _automotoTypeController.clear(); // Réinitialiser automotoType
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajouter une Inspection'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _garageIdController,
              decoration: InputDecoration(labelText: 'Garage ID'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _clientIdController,
              decoration: InputDecoration(labelText: 'Client ID'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _typeController,
              decoration: InputDecoration(labelText: 'Type'),
            ),
            TextField(
              controller: _rapportController,
              decoration: InputDecoration(labelText: 'Rapport'),
            ),
            TextField(
              controller: _prixController,
              decoration: InputDecoration(labelText: 'Prix'),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            TextField(
              controller: _automotoIdController, // Nouveau champ
              decoration: InputDecoration(labelText: 'Automoto ID'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _automotoTypeController, // Nouveau champ
              decoration: InputDecoration(labelText: 'Automoto Type'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveInspection,
              child: Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
