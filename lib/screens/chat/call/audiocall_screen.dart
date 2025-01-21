import 'dart:ui';
import 'package:flutter/material.dart';

class AudioCallScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/car.jpg', // Chemin de l'image de fond
              fit: BoxFit.cover,
            ),
          ),
          // Blur Effect
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                color: Colors.black.withOpacity(0.4),
              ),
            ),
          ),
          // Main Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Profile Picture with Circular Border
              CircleAvatar(
                radius: screenWidth * 0.2,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: screenWidth * 0.18,
                  backgroundImage: AssetImage(
                      'assets/images/logo.png'), // Chemin de la photo de profil
                ),
              ),
              SizedBox(height: 20),
              // Caller Name
              Text(
                'Jellal',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              SizedBox(height: 5),
              // Call Status
              Text(
                'appel en cours...',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 50),
              // Action Buttons (Row)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildActionButton(
                    icon: Icons.mic_off,
                    label: 'Couper micro',
                    color: Colors.grey,
                    onPressed: () => print('Couper micro'),
                  ),
                  _buildActionButton(
                    icon: Icons.volume_up,
                    label: 'Amplifier',
                    color: Colors.blue,
                    onPressed: () => print('Amplifier'),
                  ),
                  _buildActionButton(
                    icon: Icons.cameraswitch,
                    label: 'Changer Caméra',
                    color: Colors.grey,
                    onPressed: () => print('Changer Caméra'),
                  ),
                  _buildActionButton(
                    icon: Icons.person_add,
                    label: 'Inviter',
                    color: Colors.grey,
                    onPressed: () => print('Inviter'),
                  ),
                ],
              ),
              SizedBox(height: 30),
              // Hang Up Button
              _buildEndCallButton(
                icon: Icons.call_end,
                label: 'REFUSER',
                color: Colors.red,
                onPressed: () => print('Refuser l\'appel'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Reusable Action Button Widget
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onPressed,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // End Call Button
  Widget _buildEndCallButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 35),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: AudioCallScreen(),
  ));
}
