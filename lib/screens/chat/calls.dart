// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:automoto/models/call.dart';
// import 'package:automoto/repositories/call_repository.dart';

// class InitiateCallScreen extends StatefulWidget {
//   @override
//   _InitiateCallScreenState createState() => _InitiateCallScreenState();
// }

// class _InitiateCallScreenState extends State<InitiateCallScreen> {
//   final _formKey = GlobalKey<FormState>();
//   String _type = 'audio'; // Valeur par défaut
//   String? _vehicleRegistration;
//   String? _receiverId;
//   String? _groupId;
//   int _callDuration = 0; // Durée de l'appel en secondes
//   Timer? _timer;

//   final CallRepository callRepository = CallRepository();

//   // Fonction pour initier un appel
//   Future<void> initiateCall() async {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();

//       try {
//         final call = Call(
//           type: _type,
//           vehicleRegistration: _vehicleRegistration!,
//           receiverId: int.tryParse(_receiverId ?? '') ?? 0,
//           groupId: int.tryParse(_groupId ?? '') ?? 0,
//         );

//         // Appel API
//         await callRepository.createCall(call);

//         // Démarrage du timer après le succès
//         startTimer();

//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Appel initié avec succès !')),
//         );
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Erreur : $e')),
//         );
//       }
//     }
//   }

//   // Fonction pour arrêter l'appel
//   Future<void> endCall() async {
//     if (_vehicleRegistration != null) {
//       try {
//         await callRepository.endCall(_vehicleRegistration!); // Terminer l'appel
//         stopTimer(); // Arrêter le timer
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Appel terminé avec succès.')),
//         );
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//               content: Text('Erreur lors de la terminaison de l\'appel: $e')),
//         );
//       }
//     }
//   }

//   // Fonction pour démarrer le timer
//   void startTimer() {
//     _callDuration = 0;
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       setState(() {
//         _callDuration++;
//       });
//     });
//   }

//   // Fonction pour arrêter le timer
//   void stopTimer() {
//     _timer?.cancel();
//   }

//   // Formater la durée (en minutes et secondes)
//   String formatDuration(int seconds) {
//     final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
//     final secs = (seconds % 60).toString().padLeft(2, '0');
//     return '$minutes:$secs';
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Initier un Appel'),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'Durée :',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   Text(
//                     formatDuration(_callDuration),
//                     style: const TextStyle(
//                         fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               DropdownButtonFormField<String>(
//                 decoration: const InputDecoration(labelText: 'Type d\'appel'),
//                 value: _type,
//                 items: ['audio', 'video']
//                     .map((type) => DropdownMenuItem(
//                           value: type,
//                           child: Row(
//                             children: [
//                               Icon(
//                                 type == 'audio'
//                                     ? Icons.headset
//                                     : Icons.videocam,
//                               ),
//                               const SizedBox(width: 8),
//                               Text(type),
//                             ],
//                           ),
//                         ))
//                     .toList(),
//                 onChanged: (value) => setState(() {
//                   _type = value!;
//                 }),
//               ),
//               TextFormField(
//                 decoration: const InputDecoration(labelText: 'Immatriculation'),
//                 onSaved: (value) => _vehicleRegistration = value,
//                 validator: (value) => value == null || value.isEmpty
//                     ? 'Veuillez entrer une immatriculation'
//                     : null,
//               ),
//               TextFormField(
//                 decoration: const InputDecoration(
//                     labelText: 'Identifiant du destinataire'),
//                 onSaved: (value) => _receiverId = value,
//                 validator: (value) => value == null || value.isEmpty
//                     ? 'Veuillez entrer l\'identifiant du destinataire'
//                     : null,
//               ),
//               TextFormField(
//                 decoration:
//                     const InputDecoration(labelText: 'Identifiant du groupe'),
//                 onSaved: (value) => _groupId = value,
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: initiateCall,
//                 child: const Text('Initier Appel'),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blueAccent,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               if (_timer != null && _timer!.isActive)
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.videocam),
//                       onPressed: () {
//                         setState(() {
//                           _type = 'video';
//                         });
//                       },
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.headset),
//                       onPressed: () {
//                         setState(() {
//                           _type = 'audio';
//                         });
//                       },
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.call_end, color: Colors.red),
//                       onPressed: endCall, // Appeler la méthode endCall
//                     ),
//                   ],
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:automoto/models/call.dart';
import 'package:automoto/repositories/call_repository.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class InitiateCallScreen extends StatefulWidget {
  @override
  _InitiateCallScreenState createState() => _InitiateCallScreenState();
}

class _InitiateCallScreenState extends State<InitiateCallScreen> {
  RTCVideoRenderer _localRenderer = RTCVideoRenderer();
  RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
  bool _isMuted = false;
  bool _isCameraOff = false;

  final _formKey = GlobalKey<FormState>();
  String _type = 'audio'; // Default value
  String? _vehicleRegistration;
  String? _receiverId;
  String? _groupId;
  int _callDuration = 0; // Call duration in seconds
  Timer? _timer;

  final CallRepository callRepository = CallRepository();

  @override
  void initState() {
    super.initState();
    _initRenderers();
  }

  _initRenderers() async {
    await _localRenderer.initialize();
    await _remoteRenderer.initialize();
    _localRenderer.onFirstFrameRendered = () {
      setState(() {
        // Handle first frame rendered if needed
      });
    };
  }

  // Function to initiate a call
  Future<void> initiateCall() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Get local video stream (if it's a video call)
      if (_type == 'video') {
        MediaStream localStream = await navigator.mediaDevices.getUserMedia({
          'video': {'facingMode': 'user'},
          'audio': true
        });

        _localRenderer.srcObject = localStream;
      }

      // Send call via API (adjust this part according to your backend)
      try {
        final call = Call(
          type: _type,
          vehicleRegistration: _vehicleRegistration!,
          receiverId: int.tryParse(_receiverId ?? '') ?? 0,
          groupId: int.tryParse(_groupId ?? '') ?? 0,
        );

        await callRepository.createCall(call);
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

  // Function to end the call
  Future<void> endCall() async {
    if (_vehicleRegistration != null) {
      try {
        await callRepository.endCall(_vehicleRegistration!); // End the call
        stopTimer(); // Stop the timer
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

  // Function to start the timer
  void startTimer() {
    _callDuration = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _callDuration++;
      });
    });
  }

  // Function to stop the timer
  void stopTimer() {
    _timer?.cancel();
  }

  // Function to toggle the camera
  void toggleCamera() {
    setState(() {
      _isCameraOff = !_isCameraOff;
    });

    // Disable or enable the video track
    _localRenderer.srcObject?.getVideoTracks().forEach((track) {
      track.enabled = !_isCameraOff;
    });
  }

  // Function to toggle mute
  void toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
    });

    // Disable or enable the audio track
    _localRenderer.srcObject?.getTracks().forEach((track) {
      if (track.kind == 'audio') {
        track.enabled = !_isMuted;
      }
    });
  }

  // Function to format the duration
  String formatDuration(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _localRenderer.dispose();
    _remoteRenderer.dispose();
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
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    height: 200,
                    child: RTCVideoView(_localRenderer),
                  ),
                ),
                if (_type == 'video')
                  Expanded(
                    child: Container(
                      height: 200,
                      child: RTCVideoView(_remoteRenderer),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: Icon(
                    _isMuted ? Icons.mic_off : Icons.mic,
                    color: _isMuted ? Colors.red : Colors.green,
                  ),
                  onPressed: toggleMute,
                ),
                IconButton(
                  icon: Icon(
                    _isCameraOff ? Icons.videocam_off : Icons.videocam,
                    color: _isCameraOff ? Colors.red : Colors.green,
                  ),
                  onPressed: toggleCamera,
                ),
                IconButton(
                  icon: const Icon(Icons.call_end, color: Colors.red),
                  onPressed: endCall, // Call the endCall method
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Durée de l\'appel : ${formatDuration(_callDuration)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
