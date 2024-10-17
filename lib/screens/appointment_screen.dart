import 'package:flutter/material.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rendez-vous'),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(16.0), // Ajout d'un padding autour de la liste
        child: ListView(
          children: [
            _buildAppointmentItem('Rendez-vous 1', '2024-10-15 à 14h00'),
            _buildAppointmentItem('Rendez-vous 2', '2024-10-16 à 10h30'),
            _buildAppointmentItem('Rendez-vous 3', '2024-10-17 à 11h45'),
            _buildAppointmentItem('Rendez-vous 4', '2024-10-18 à 09h00'),
            _buildAppointmentItem('Rendez-vous 5', '2024-10-19 à 16h15'),
          ],
        ),
      ),
    );
  }

  // Méthode pour construire un élément de rendez-vous
  Widget _buildAppointmentItem(String title, String dateTime) {
    return Card(
      elevation: 2, // Légère élévation pour l'ombre
      margin: const EdgeInsets.symmetric(vertical: 8), // Marges verticales
      child: ListTile(
        title: Text(title, style: const TextStyle(fontSize: 18)),
        subtitle: Text(dateTime, style: const TextStyle(color: Colors.grey)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          // Action à effectuer lors du tap sur l'élément
          // Vous pouvez naviguer vers un autre écran si nécessaire
        },
      ),
    );
  }
}
