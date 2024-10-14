import 'package:automoto/config.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GarageDetailScreen extends StatelessWidget {
  final Garage garage;

  GarageDetailScreen({required this.garage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 15),
          color: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Image de fond avec overlay
            Stack(
              children: [
                Image.network(
                  garage.images.isNotEmpty
                      ? garage.images[0].url
                      : AppConfig.defaultGarages,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: 300,
                  color: Colors.black.withOpacity(0.3),
                ),
              ],
            ),
            // Détails du garage
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (garage.name ?? "Aucun Nom de Garage"),
                    style: GoogleFonts.nunito(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.place, color: Colors.blue),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          (garage.address ?? "Aucun Adresse"),
                          style: GoogleFonts.nunito(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  // Informations supplémentaires du garage
                  _buildInfoCard("SIRET", (garage.siret ?? "SIRET")),
                  _buildInfoCard("SIREN", (garage.siren ?? "SIREN")),
                  _buildInfoCard("NIF", (garage.nif ?? "NIF")),
                  _buildInfoCard("STAT", (garage.stat ?? "STAT")),
                  _buildInfoCard(
                      "ASSURANCE", (garage.insurance ?? "ASSURANCE")),

                  SizedBox(height: 20),

                  // Section responsable
                  Text(
                    "A propos du Responsable",
                    style: GoogleFonts.nunito(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildResponsibleSection(context),

                  SizedBox(height: 20),

                  // Description du garage
                  Text(
                    "Description du Garage",
                    style: GoogleFonts.nunito(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    (garage.bio ?? "BIOGRAPHIE"),
                    style: GoogleFonts.nunito(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),

                  SizedBox(height: 20),

                  // Détails supplémentaires
                  Text(
                    "A propos du Garage",
                    style: GoogleFonts.nunito(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildAdditionalDetails(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String value) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.nunito(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.nunito(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponsibleSection(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey.shade200,
          child: Icon(Icons.person, color: Colors.black),
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              (garage.responsibleName ?? "NOM du RESPONSABLE"),
              style: GoogleFonts.nunito(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text("Partner", style: GoogleFonts.nunito(fontSize: 14)),
          ],
        ),
        Spacer(),
        IconButton(
          icon: Icon(Icons.message),
          color: Colors.blue,
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.call),
          color: Colors.green,
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildAdditionalDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInfoRow("Spécialité du garage", (garage.speciality ?? "AUCUN")),
        _buildInfoRow("Heures de fermeture", (garage.closeHours ?? "AUCUN")),
        _buildInfoRow("Heures de fermeture", (garage.closeHours ?? "AUCUN")),
        _buildInfoRow("Télephone", (garage.phone ?? "AUCUN")),
        _buildInfoRow("Pays", (garage.pays ?? "AUCUN")),
        _buildInfoRow("Langue parlée", (garage.languages ?? "AUCUN")),
        _buildInfoRow("Technicien", (garage.technician ?? "AUCUN")),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.nunito(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
