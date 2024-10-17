import 'package:flutter/material.dart';

class CheckingScreen extends StatelessWidget {
  const CheckingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Checking Screen'),
      ),
      body: Center(
        child: Text(
          'Écran Checking',
          style: TextStyle(fontSize: 24),
        ),
      ),
      // Premier bouton flottant avec icône large
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Grand bouton flottant
          FloatingActionButton.large(
            tooltip: "Grand bouton",
            backgroundColor: Colors.cyan.shade800,
            foregroundColor: Colors.white,
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            onPressed: () {
              // Action pour le grand bouton
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Grand bouton pressé')),
              );
            },
            child: Icon(Icons.settings),
          ),
          SizedBox(height: 16), // Espacement entre les boutons

          // Petit bouton flottant
          FloatingActionButton.small(
            tooltip: "Petit bouton",
            backgroundColor: Colors.cyan.shade800,
            foregroundColor: Colors.white,
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            onPressed: () {
              // Action pour le petit bouton
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Petit bouton pressé')),
              );
            },
            child: Icon(Icons.format_size_sharp),
          ),
          SizedBox(height: 16), // Espacement entre les boutons

          // Bouton flottant étendu avec label
          FloatingActionButton.extended(
            tooltip: "Bouton avec label",
            backgroundColor: Colors.cyan.shade800,
            foregroundColor: Colors.white,
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            onPressed: () {
              // Action pour le bouton étendu
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Bouton avec label pressé')),
              );
            },
            icon: Icon(Icons.settings),
            label: Text("Paramètres"),
          ),
        ],
      ),
    );
  }
}
