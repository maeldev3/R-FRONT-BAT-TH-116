import 'dart:async';
import 'package:flutter/material.dart';
import 'package:automoto/models/call.dart';
import 'package:automoto/repositories/call_repository.dart';

class ReceiveCallScreen extends StatefulWidget {
  @override
  _ReceiveCallScreenState createState() => _ReceiveCallScreenState();
}

class _ReceiveCallScreenState extends State<ReceiveCallScreen> {
  String _callerId = "John Doe"; // Exemple d'ID de l'appelant
  String _callType = "audio"; // Type d'appel : audio ou vidéo
  bool _isAccepted = false;
  bool _isDeclined = false;
  bool _isAbsent = false;
  final CallRepository callRepository = CallRepository();

  // Méthode pour accepter l'appel
  Future<void> acceptCall() async {
    try {
      // Accepter l'appel via l'API
      // await callRepository.acceptCall(_callerId);

      setState(() {
        _isAccepted = true;
        _isDeclined = false;
        _isAbsent = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Appel accepté !')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    }
  }

  // Méthode pour refuser l'appel
  Future<void> declineCall() async {
    try {
      // Refuser l'appel via l'API
      // await callRepository.declineCall(_callerId);

      setState(() {
        _isDeclined = true;
        _isAccepted = false;
        _isAbsent = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Appel refusé !')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    }
  }

  // Méthode pour marquer l'appel comme absence
  Future<void> callAbsence() async {
    try {
      // Absence via l'API
      // await callRepository.callAbsence(_callerId);

      setState(() {
        _isAbsent = true;
        _isAccepted = false;
        _isDeclined = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Absence enregistrée pour cet appel.')),
      );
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
        title: const Text('Recevoir un Appel'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text(
              'Appel entrant de : $_callerId',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'Type d\'appel : $_callType',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            if (!_isAccepted && !_isDeclined && !_isAbsent)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: acceptCall,
                    child: const Text('Accepter'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: declineCall,
                    child: const Text('Refuser'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: callAbsence,
                    child: const Text('Absence'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                  ),
                ],
              ),
            if (_isAccepted)
              const Text(
                'Vous avez accepté l\'appel.',
                style: TextStyle(fontSize: 18, color: Colors.green),
              ),
            if (_isDeclined)
              const Text(
                'Vous avez refusé l\'appel.',
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
            if (_isAbsent)
              const Text(
                'Absence enregistrée.',
                style: TextStyle(fontSize: 18, color: Colors.orange),
              ),
          ],
        ),
      ),
    );
  }
}
