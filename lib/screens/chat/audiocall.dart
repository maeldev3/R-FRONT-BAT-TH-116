import 'package:flutter/material.dart';

class AudioCallScreen extends StatelessWidget {
  final String callerName;
  final String callerImage;

  const AudioCallScreen({
    Key? key,
    required this.callerName,
    required this.callerImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Informations sur l'appelant
            Column(
              children: [
                const SizedBox(height: 50),
                CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage(callerImage),
                  onBackgroundImageError: (error, stackTrace) {
                    print("Erreur lors du chargement de l'image");
                  },
                  child: callerImage.isEmpty
                      ? const Icon(Icons.person, size: 70, color: Colors.white)
                      : null,
                ),
                const SizedBox(height: 20),
                Text(
                  callerName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Audio Call",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ],
            ),

            // Boutons de contrôle de l'appel
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Activer/Désactiver le micro
                  _buildControlButton(
                    icon: Icons.mic,
                    iconColor: Colors.white,
                    backgroundColor: Colors.green,
                    onPressed: () {
                      print("Microphone activé/désactivé");
                    },
                  ),
                  // Raccrocher l'appel
                  _buildControlButton(
                    icon: Icons.call_end,
                    iconColor: Colors.white,
                    backgroundColor: Colors.red,
                    onPressed: () {
                      print("Appel terminé");
                      Navigator.pop(context);
                    },
                  ),
                  // Activer/Désactiver le haut-parleur
                  _buildControlButton(
                    icon: Icons.volume_up,
                    iconColor: Colors.white,
                    backgroundColor: Colors.blue,
                    onPressed: () {
                      print("Haut-parleur activé/désactivé");
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour un bouton de contrôle
  Widget _buildControlButton({
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: CircleAvatar(
        radius: 30,
        backgroundColor: backgroundColor,
        child: Icon(
          icon,
          color: iconColor,
          size: 28,
        ),
      ),
    );
  }
}
