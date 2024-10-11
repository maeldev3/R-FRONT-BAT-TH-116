import 'package:automoto/models/garage/garages_model.dart';
import 'package:flutter/material.dart';

class GarageDetailScreen extends StatelessWidget {
  final Garage garage;

  GarageDetailScreen({required this.garage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1C1C2E), // Couleur de fond sombre
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Details du Garage", style: TextStyle(color: Colors.black)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        // Permet le défilement si le contenu est trop long
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Nom et ville du garage
              Center(
                child: Column(
                  children: [
                    Text(garage.name,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 8), // Espacement entre le nom et la ville
                    // Text("Ville: ${garage.ville}",
                    //     style: TextStyle(color: Colors.white70, fontSize: 18)),
                  ],
                ),
              ),
              SizedBox(height: 30), // Espacement vertical important

              // Image principale du garage
              Center(
                child: Image.network(
                  garage.images.isNotEmpty
                      ? garage.images[0].url
                      : 'https://via.placeholder.com/150',
                  height: 250, // Hauteur de l'image principale
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 30), // Espacement vertical important

              // Détails du garage
              Text("Détails du Garage",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 15), // Espacement avant les détails
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.blue),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(garage.address,
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Icon(Icons.phone, color: Colors.blue),
                  SizedBox(width: 10),
                  Text(garage.phone,
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                ],
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Icon(Icons.build, color: Colors.blue),
                  SizedBox(width: 10),
                  Text("Spécialité: ${garage.speciality}",
                      style: TextStyle(color: Colors.white, fontSize: 16)),
                ],
              ),

              SizedBox(height: 25), // Espacement important

              // Colonnes défilantes sous "Détails du Garage"
              Text("A propos du Garage",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 15), // Espacement avant la section de services
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildServiceColumn(Icons.garage, garage.speciality),
                    SizedBox(width: 15), // Espacement entre les colonnes
                    _buildServiceColumn(Icons.language, garage.languages),
                    SizedBox(width: 15), // Espacement entre les colonnes
                    _buildServiceColumn(Icons.flag, garage.pays),
                    SizedBox(width: 15), // Espacement entre les colonnes
                    _buildServiceColumn(Icons.phone, garage.phone),
                    SizedBox(width: 15), // Espacement entre les colonnes
                    _buildServiceColumn(Icons.support, 'Service 5'),
                    SizedBox(width: 15), // Espacement entre les colonnes
                    _buildServiceColumn(Icons.access_alarm, 'Service 6'),
                    // Column(
                    //   children: [
                    //     Container(
                    //       width: 120,
                    //       height: 100,
                    //       decoration: BoxDecoration(
                    //           color: Colors.blueGrey,
                    //           borderRadius: BorderRadius.circular(15)),
                    //       child: Center(
                    //           child: Column(
                    //         mainAxisAlignment: MainAxisAlignment.center,
                    //         children: [
                    //           Icon(Icons.phone),
                    //           SizedBox(
                    //             height: 8,
                    //           ),
                    //           Text('Service 2',
                    //               style: TextStyle(
                    //                   color: Colors.white, fontSize: 14))
                    //         ],
                    //       )),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              ),
              SizedBox(height: 15), // Espacement avant les détails
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.blue),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(garage.address,
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ],
              ),
              // Section des images supplémentaires
              Text("Images",
                  style: TextStyle(color: Colors.white, fontSize: 18)),
              SizedBox(height: 15), // Espace avant la liste des images
              Container(
                height: 120, // Hauteur pour la liste d'images
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: garage.images.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          garage.images[index].url,
                          height: 120,
                          width: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 30), // Espacement avant le bouton

              // Bouton pour prendre rendez-vous
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Logique de réservation ou appel
                  },
                  style: ElevatedButton.styleFrom(
                    // primary: Colors.blue,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text("Prendre Rendez-vous",
                      style: TextStyle(fontSize: 18)),
                ),
              ),
              SizedBox(height: 30), // Espace en bas
            ],
          ),
        ),
      ),
    );
  }

  // Méthode pour construire une colonne de service
  Widget _buildServiceColumn(IconData icon, String title) {
    return Container(
      width: 120,
      height: 100,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 95, 141, 164),
        borderRadius: BorderRadius.circular(15), // Bordure arrondie
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centrer verticalement
          children: [
            Icon(icon, color: Colors.white), // Icône
            SizedBox(height: 8), // Espacement entre l'icône et le texte
            Text(title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                )), // Texte centré
          ],
        ),
      ),
    );
  }
}
