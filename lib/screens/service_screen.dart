import 'package:flutter/material.dart';
import '../config.dart';
import '../screens/reparation/reparation_screen.dart';
import '../screens/controletechnique/controletechnique.dart';
import '../screens/diagnostique/diagnostic_screen.dart';
import '../screens/entretien/entretien_screen.dart';

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileSection(),
            SizedBox(height: 20),
            _buildServiceCard('Garage', 'Service exclusif pour nos membres'),

            SizedBox(height: 20),
            Text('Services',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                // children: [
                //   _buildOrderIcon(Icons.build, 'Entretien', Colors.orange),
                //   SizedBox(width: 20),
                //   _buildOrderIcon(
                //       Icons.fact_check, 'Contrôle technique', Colors.green),
                //   SizedBox(width: 20),
                //   _buildOrderIcon(
                //       Icons.engineering, 'Diagnostique', Colors.blue),
                //   SizedBox(width: 20),
                //   _buildOrderIcon(Icons.car_repair, 'Réparation', Colors.red),
                //   SizedBox(width: 20),
                //   _buildOrderIcon(
                //       Icons.check_circle, 'AutoMoto Entretien', Colors.teal),
                // ],
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              EntretienScreen(), // Remplacer par la page de destination
                        ),
                      );
                    },
                    child: _buildOrderIcon(
                        Icons.build, 'Entretien', Colors.orange),
                  ),
                  SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ControleTechniqueScreen(), // Remplacer par la page de destination
                        ),
                      );
                    },
                    child: _buildOrderIcon(
                        Icons.fact_check, 'Contrôle technique', Colors.green),
                  ),
                  SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DiagnosticScreen(), // Remplacer par la page de destination
                        ),
                      );
                    },
                    child: _buildOrderIcon(
                        Icons.engineering, 'Diagnostique', Colors.blue),
                  ),
                  SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ControleTechniqueScreen(), // Remplacer par la page de destination
                        ),
                      );
                    },
                    child: _buildOrderIcon(
                        Icons.car_repair, 'Réparation', Colors.red),
                  ),
                  SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) =>
                      //         AutoMotoEntretienPage(), // Remplacer par la page de destination
                      //   ),
                      // );
                    },
                    child: _buildOrderIcon(
                        Icons.check_circle, 'AutoMoto Entretien', Colors.teal),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text('Voiture en entretien',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(width: 20),
            _buildVehiclesInServiceSection(),
            SizedBox(height: 20),
            _buildInterventionsSection(),
            SizedBox(height: 20),
            Text('Motos en entretien',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(width: 20),

            _buildMotorcyclesSection(), // Ajout de la section motos
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return Row(
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(AppConfig.defaultvehicule),
          radius: 30,
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('AutoMoto Garage',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Client Privilégié', style: TextStyle(color: Colors.black)),
          ],
        ),
        Spacer(),
        _buildProfileStat('4', 'Ent'),
        SizedBox(width: 10),
        _buildProfileStat('28', 'Rép'),
        SizedBox(width: 10),
        _buildProfileStat('3', 'Pan'),
      ],
    );
  }

  Widget _buildMyServicesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Mes Services',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: [
            _buildOrderIcon(Icons.build, 'Entretien', Colors.orange),
            _buildOrderIcon(
                Icons.fact_check, 'Contrôle technique', Colors.green),
            _buildOrderIcon(Icons.engineering, 'Diagnostique', Colors.blue),
            _buildOrderIcon(Icons.car_repair, 'Réparation', Colors.red),
            _buildOrderIcon(
                Icons.miscellaneous_services, 'Vidange', Colors.purple),
            _buildOrderIcon(
                Icons.check_circle, 'AutoMoto Entretien', Colors.teal),
          ],
        ),
      ],
    );
  }

  Widget _buildInterventionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Interventions Disponibles',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: [
            _buildServiceIcon(
                Icons.engineering, 'Mécanique', Colors.blueAccent),
            _buildServiceIcon(
                Icons.electrical_services, 'Électrique', Colors.orange),
            _buildServiceIcon(
                Icons.cleaning_services, 'Nettoyage', Colors.green),
            _buildServiceIcon(
                Icons.check_circle, 'Contrôle qualité', Colors.red),
            _buildServiceIcon(Icons.warning, 'Sécurité', Colors.yellow),
            _buildServiceIcon(Icons.build, 'Réparation', Colors.purple),
          ],
        ),
      ],
    );
  }

// Section des véhicules en entretien
  Widget _buildVehiclesInServiceSection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(height: 10),
          _buildVehicleItemLuxeCard(AppConfig.vr, 'v-r'), // Image VR
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.vr1, 'v-r1'), // Image VR1
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.vr2, 'v-r2'), // Image VR2
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.vr3, 'v-r3'), // Image VR3
          SizedBox(width: 10),
        ],
      ),
    );
  }

  // Fonction pour construire l'élément de carte de véhicule de luxe
  Widget _buildVehicleItemLuxeCard(String imageUrl, vehicle) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image de la voiture
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              height: 120,
              width: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  AppConfig.defaultvehicule,
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          SizedBox(width: 10),
          // Icône de favoris
        ],
      ),
    );
  }

  // Section des motos
  Widget _buildMotorcyclesSection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(height: 10),
          _buildVehicleItemLuxeCard(AppConfig.motos, 'x'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.motos_1, 'q'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.motos_2, 'q'),
          SizedBox(width: 10),
        ],
      ),
    );
  }

  // Widget pour le card d'un véhicule
  Widget _buildVehicleCard(String imageUrl) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Column(
          children: [
            Image.network(
              imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // Widget pour le card d'une moto
  Widget _buildMotorcycleCard(String imageUrl) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Column(
          children: [
            Image.network(
              imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 8),
            Text(
              'Moto', // Remplacer par des informations dynamiques si nécessaire
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // Méthode pour construire l'icône d'un véhicule
  Widget _buildVehicleIcon(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 30,
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 5),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }

  // Méthode pour construire une icône de service
  Widget _buildServiceIcon(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 30,
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 5),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }

  // Méthode pour construire une icône de commande
  Widget _buildOrderIcon(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 60, // Largeur du carré
          height: 60, // Hauteur du carré
          decoration: BoxDecoration(
            color: color, // Couleur de fond
            borderRadius:
                BorderRadius.circular(8), // Coins arrondis (facultatif)
          ),
          child: Center(
            child: Icon(icon, color: Colors.white), // Icône centrée
          ),
        ),
        SizedBox(height: 5),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }

  // Méthode pour construire un statut de profil
  Widget _buildProfileStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 18),
        ),
        Text(label, style: TextStyle(color: Colors.black54)),
      ],
    );
  }

  // Widget pour construire la carte de service
  Widget _buildServiceCard(String title, String subtitle) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.lightBlueAccent, Colors.blueAccent],
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              Text(subtitle, style: TextStyle(color: Colors.white70)),
            ],
          ),
          SizedBox(
            width: 70,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              onPressed: () {},
              child: Text(
                'Voir',
                style: TextStyle(fontSize: 11),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceIcons(IconData icon, String text, Color color) {
    return Column(
      children: [
        Icon(icon, size: 30, color: color),
        SizedBox(height: 5),
        Text(text),
      ],
    );
  }
}
