import 'package:flutter/material.dart';
import './users/user_list_screen.dart';
import './auth/register_screen.dart';
import '../screens/motos/list_motos_screen.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rendez-vous'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Écran Rendez-vous',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Naviguer vers UserListScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const UserListScreen()),
                );
              },
              child: const Text('Afficher la Liste des Utilisateurs'),
            ),
            ElevatedButton(
              onPressed: () {
                // Naviguer vers UserListScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ListMotoScreen()),
                );
              },
              child: const Text('liste motos'),
            ),
          ],
        ),
      ),
    );
  }
}
