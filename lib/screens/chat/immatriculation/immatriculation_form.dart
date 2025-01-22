import 'package:automoto/api/api_vehicle.dart';
import 'package:automoto/models/pays/pays_model.dart';
import 'package:automoto/screens/chat/immatriculation/message_dialog.dart';
import 'package:automoto/widgets/pays/pays_dropdown.dart';
import 'package:flutter/material.dart';

class ImmatriculationForm extends StatefulWidget {
  @override
  _ImmatriculationFormState createState() => _ImmatriculationFormState();
}

class _ImmatriculationFormState extends State<ImmatriculationForm> {
  final TextEditingController _immatriculationController =
      TextEditingController();
  String? _errorMessage;
  Pays? _selectedPays;

  Future<void> _validateImmatriculation() async {
    if (_selectedPays == null) {
      setState(() => _errorMessage = "Veuillez sélectionner un pays.");
      return;
    }
    if (_immatriculationController.text.isEmpty) {
      setState(
          () => _errorMessage = "Veuillez saisir un numéro d'immatriculation.");
      return;
    }
    // Additional validations...
  }

  Future<void> _sendMessage() async {
    await _validateImmatriculation();
    if (_errorMessage != null) return;

    showDialog(
      context: context,
      builder: (context) => MessageDialog(
        immatriculation: _immatriculationController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PaysDropdown(
          selectedPays: _selectedPays,
          onPaysSelected: (pays) => setState(() => _selectedPays = pays),
        ),
        TextField(
          controller: _immatriculationController,
          decoration: InputDecoration(
            labelText: 'Immatriculation',
            errorText: _errorMessage,
          ),
        ),
        ElevatedButton(
          onPressed: _sendMessage,
          child: const Text('Envoyer un message'),
        ),
      ],
    );
  }
}
