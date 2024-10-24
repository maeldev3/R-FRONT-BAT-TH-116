import 'package:automoto/models/inspections/inspection.dart';
import 'package:flutter/material.dart';

class InspectionDetailScreen extends StatelessWidget {
  final Inspections inspections;

  const InspectionDetailScreen({required this.inspections});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("Inspéction d'un Véhicule"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text(
              "A propos du Garage",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue),
            ),
            SizedBox(height: 10),
            _buildInfoGarage(
                "Nom du Garage: ", inspections.garage?.name ?? "Pas de nom"),
            SizedBox(height: 5),
            _buildInfoGarage("Technicien du Garage: ",
                inspections.garage?.technician ?? "Pas de technicien"),
            SizedBox(height: 5),
            _buildInfoGarage("Responsable: ",
                inspections.garage?.responsibleName ?? "Pas de Responsable"),
            SizedBox(height: 5),
            _buildInfoGarage("Spécialité: ",
                inspections.garage?.speciality ?? "Pas de Spécialité"),
            SizedBox(height: 10),
            Text(
              "A propos du client",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue),
            ),
            SizedBox(height: 10),
            _buildInfoClient(
                "Nom du client: ", inspections.client?.name ?? "Pas de nom"),
            SizedBox(height: 10),
            _buildInfoClient("Télephone du client: ",
                inspections.client?.phone ?? "Pas de télephone"),
            SizedBox(height: 10),
            Text(
              "A propos du Vehicule",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue),
            ),
            SizedBox(height: 10),
            _buildInfoAuto("Modèle du véhicule: ",
                inspections.automoto?.modele ?? "Pas de modèle"),
            SizedBox(height: 5),
            _buildInfoAuto("Marque du véhicule: ",
                inspections.automoto?.marque ?? "Pas de marque"),
            SizedBox(height: 5),
            _buildInfoAuto(
                "VIN: ",
                inspections.automoto?.immatriculation ??
                    "Pas d'immatriculation"),
            SizedBox(height: 5),
            _buildInfoAuto(
                "Kilométrage: ", "${inspections.automoto?.kilometrage} Km"),
            SizedBox(height: 5),
            _buildInfoAuto(
                "Puissance: ", "${inspections.automoto?.puissance} Chevaux"),
            SizedBox(height: 5),
            _buildInfoAuto("Moteur: ",
                inspections.automoto?.moteur ?? "Pas d'immatriculation"),
            SizedBox(height: 5),
            _buildInfoAuto("Année: ",
                inspections.automoto?.annee ?? "Pas d'immatriculation"),
          ],
        ),
      ),
    );
  }

//widget info client
  Widget _buildInfoClient(String label, String value) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800]),
          ),
          Text(
            value,
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoGarage(String label, String value) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800]),
          ),
          Text(
            value,
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoAuto(String label, String value) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800]),
          ),
          Text(
            value,
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
