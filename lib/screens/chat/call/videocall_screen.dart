import 'package:flutter/material.dart';

class VideoCallScreen extends StatefulWidget {
  @override
  _VideoCallScreenState createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  bool isMicMuted = false;
  bool isSpeakerEnabled = true;
  bool isFrontCamera = true;
  Duration callDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    startCallTimer();
  }

  void startCallTimer() {
    // Incrémente la durée d'appel chaque seconde
    Future.delayed(Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          callDuration += Duration(seconds: 1);
        });
        startCallTimer();
      }
    });
  }

  String formatDuration(Duration duration) {
    String minutes =
        duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    String seconds =
        duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  void endCall() {
    // Action pour terminer l'appel et revenir à la page précédente
    Navigator.pop(context);
  }

  void inviteParticipant() {
    // Action pour inviter un participant (à personnaliser)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Invitation envoyée!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Vidéo principale en arrière-plan
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/car.jpg'), // Vidéo principale
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Vidéo utilisateur en mode picture-in-picture
          Positioned(
            top: 50,
            right: 20,
            child: GestureDetector(
              onTap: () {
                // Ajouter la fonctionnalité plein écran ou drag and drop
              },
              child: Container(
                width: 120,
                height: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white, width: 2),
                  image: DecorationImage(
                    image: AssetImage('assets/images/logo.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          // Contrôles en bas
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Timer d'appel
                  Text(
                    formatDuration(callDuration),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  // Rangée des contrôles
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Couper Micro
                      ControlButton(
                        icon: isMicMuted ? Icons.mic_off : Icons.mic,
                        label: isMicMuted ? 'Micro\ncoupé' : 'Micro\nactivé',
                        isActive: isMicMuted,
                        onPressed: () {
                          setState(() {
                            isMicMuted = !isMicMuted;
                          });
                        },
                      ),
                      // Haut-Parleur
                      ControlButton(
                        icon: isSpeakerEnabled
                            ? Icons.volume_up
                            : Icons.volume_off,
                        label: isSpeakerEnabled
                            ? 'Haut-parleur\nactivé'
                            : 'Haut-parleur\ndésactivé',
                        isActive: isSpeakerEnabled,
                        onPressed: () {
                          setState(() {
                            isSpeakerEnabled = !isSpeakerEnabled;
                          });
                        },
                      ),
                      // Changer Caméra
                      ControlButton(
                        icon: Icons.cameraswitch,
                        label: 'Changer\nCaméra',
                        onPressed: () {
                          setState(() {
                            isFrontCamera = !isFrontCamera;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(isFrontCamera
                                  ? 'Caméra avant activée'
                                  : 'Caméra arrière activée'),
                            ),
                          );
                        },
                      ),
                      // Inviter
                      ControlButton(
                        icon: Icons.person_add,
                        label: 'Inviter',
                        onPressed: inviteParticipant,
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  // Bouton Terminer l'appel
                  FloatingActionButton(
                    backgroundColor: Colors.red,
                    onPressed: endCall,
                    child: Icon(Icons.call_end, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onPressed;

  const ControlButton({
    required this.icon,
    required this.label,
    this.isActive = false,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Icon(icon),
          color: isActive ? Colors.blue : Colors.white,
          iconSize: 30,
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}
