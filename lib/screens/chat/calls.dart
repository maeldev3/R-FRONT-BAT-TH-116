import 'dart:async';
import 'package:flutter/material.dart';
import 'package:automoto/models/call.dart';
import 'package:automoto/repositories/call_repository.dart';

class InitiateCallScreen extends StatefulWidget {
  @override
  _InitiateCallScreenState createState() => _InitiateCallScreenState();
}

class _InitiateCallScreenState extends State<InitiateCallScreen> {
  final _formKey = GlobalKey<FormState>();
  String _type = 'audio'; // Valeur par défaut
  String? _vehicleRegistration;
  String? _receiverId;
  String? _groupId;
  int _callDuration = 0; // Durée de l'appel en secondes
  Timer? _timer;

  final CallRepository callRepository = CallRepository();

  // Fonction pour initier un appel
  Future<void> initiateCall() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      try {
        final call = Call(
            type: _type,
            vehicleRegistration: _vehicleRegistration!,
            receiverId: int.tryParse(_receiverId ?? '') ?? 0,
            groupId: int.tryParse(_groupId ?? '') ?? 0,
            receiverVehicleRegistration: _vehicleRegistration);

        // Appel API
        await callRepository.createCall(call);

        // Démarrage du timer après le succès
        startTimer();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Appel initié avec succès !')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur : $e')),
        );
      }
    }
  }

  // Fonction pour arrêter l'appel
  Future<void> endCall() async {
    if (_vehicleRegistration != null) {
      try {
        await callRepository.endCall(_vehicleRegistration!); // Terminer l'appel
        stopTimer(); // Arrêter le timer
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Appel terminé avec succès.')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Erreur lors de la terminaison de l\'appel: $e')),
        );
      }
    }
  }

  // Fonction pour démarrer le timer
  void startTimer() {
    _callDuration = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _callDuration++;
      });
    });
  }

  // Fonction pour arrêter le timer
  void stopTimer() {
    _timer?.cancel();
  }

  // Formater la durée (en minutes et secondes)
  String formatDuration(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Initier un Appel'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Durée :',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    formatDuration(_callDuration),
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Type d\'appel'),
                value: _type,
                items: ['audio', 'video']
                    .map((type) => DropdownMenuItem(
                          value: type,
                          child: Row(
                            children: [
                              Icon(
                                type == 'audio'
                                    ? Icons.headset
                                    : Icons.videocam,
                              ),
                              const SizedBox(width: 8),
                              Text(type),
                            ],
                          ),
                        ))
                    .toList(),
                onChanged: (value) => setState(() {
                  _type = value!;
                }),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Immatriculation'),
                onSaved: (value) => _vehicleRegistration = value,
                validator: (value) => value == null || value.isEmpty
                    ? 'Veuillez entrer une immatriculation'
                    : null,
              ),
              TextFormField(
                decoration: const InputDecoration(
                    labelText: 'Identifiant du destinataire'),
                onSaved: (value) => _receiverId = value,
                validator: (value) => value == null || value.isEmpty
                    ? 'Veuillez entrer l\'identifiant du destinataire'
                    : null,
              ),
              TextFormField(
                decoration:
                    const InputDecoration(labelText: 'Identifiant du groupe'),
                onSaved: (value) => _groupId = value,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: initiateCall,
                child: const Text('Initier Appel'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 20),
              if (_timer != null && _timer!.isActive)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.videocam),
                      onPressed: () {
                        setState(() {
                          _type = 'video';
                        });
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.headset),
                      onPressed: () {
                        setState(() {
                          _type = 'audio';
                        });
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.call_end, color: Colors.red),
                      onPressed: endCall, // Appeler la méthode endCall
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
