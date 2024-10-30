import 'package:flutter/material.dart';
import '../../models/vehicle.dart';
import '../../config.dart';

class VehicleDetailScreen extends StatelessWidget {
  final Vehicle vehicle;

  const VehicleDetailScreen({Key? key, required this.vehicle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${vehicle.marque} ${vehicle.modele}'),
        // actions: [
        //   IconButton(
        //     icon: Icon(Icons.favorite_border),
        //     onPressed: () {},
        //   ),
        //   IconButton(
        //     icon: Icon(Icons.share),
        //     onPressed: () {},
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Car Image Carousel and Thumbnails
              Container(
                height: 250,
                child: PageView(
                  children: vehicle.images.isNotEmpty
                      ? vehicle.images.map((image) {
                          return Image.network(
                            image.url,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.network(
                                AppConfig.defaultvehicule,
                                fit: BoxFit.cover,
                              );
                            },
                          );
                        }).toList()
                      : [
                          Image.network(
                            AppConfig
                                .defaultvehicule, // Image par défaut si la liste est vide
                            fit: BoxFit.cover,
                          ),
                        ],
                ),
              ),
              SizedBox(height: 8),
              // Thumbnails (Replace with a proper carousel indicator if needed)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(radius: 4, backgroundColor: Colors.blue),
                  SizedBox(width: 4),
                  CircleAvatar(radius: 4, backgroundColor: Colors.grey),
                  SizedBox(width: 4),
                  CircleAvatar(radius: 4, backgroundColor: Colors.grey),
                ],
              ),
              SizedBox(height: 16),

              // Vehicle Title and Rating

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      // Permettre le défilement
                      scrollDirection: Axis.horizontal,
                      child: Text(
                        '${vehicle.marque} ${vehicle.modele}',
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 20),
                      SizedBox(width: 4),
                      Text(
                        vehicle.moteur.toString(),
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 8),

              DefaultTabController(
                length: 3,
                child: Column(
                  children: [
                    TabBar(
                      labelColor: Colors.blue,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: Colors.blue,
                      tabs: [
                        Tab(text: 'À propos'),
                        Tab(text: 'Galerie'),
                        Tab(text: 'Avis'),
                      ],
                    ),
                    Container(
                      height: 200, // Ajustez la hauteur selon vos besoins
                      child: TabBarView(
                        children: [
                          // À propos
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'Marque : ${vehicle.marque}\n'
                              'Modèle : ${vehicle.modele}\n'
                              'Puissance : ${vehicle.puissance} ch\n'
                              'Type de moteur : ${vehicle.moteur}\n'
                              'Description : ${vehicle.description ?? "Pas de description disponible."}',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),

                          // Galerie
                          vehicle.images.isNotEmpty
                              ? GridView.builder(
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 4.0,
                                    mainAxisSpacing: 4.0,
                                  ),
                                  itemCount: vehicle.images.length,
                                  itemBuilder: (context, index) {
                                    return Image.network(
                                      vehicle.images[index].url,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                )
                              : Center(child: Text('Aucune image disponible')),

                          // Avis
                          ListView(
                            children: [
                              ListTile(
                                leading: Icon(Icons.person),
                                title: Text('Jean Dupont'),
                                subtitle: Text(
                                    'Super véhicule, très agréable à conduire.'),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.star,
                                        color: Colors.orange, size: 20),
                                    Icon(Icons.star,
                                        color: Colors.orange, size: 20),
                                    Icon(Icons.star,
                                        color: Colors.orange, size: 20),
                                    Icon(Icons.star,
                                        color: Colors.orange, size: 20),
                                    Icon(Icons.star_border, size: 20),
                                  ],
                                ),
                              ),
                              ListTile(
                                leading: Icon(Icons.person),
                                title: Text('Marie Claire'),
                                subtitle: Text('Bon rapport qualité/prix.'),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.star,
                                        color: Colors.orange, size: 20),
                                    Icon(Icons.star,
                                        color: Colors.orange, size: 20),
                                    Icon(Icons.star,
                                        color: Colors.orange, size: 20),
                                    Icon(Icons.star_half,
                                        color: Colors.orange, size: 20),
                                    Icon(Icons.star_border, size: 20),
                                  ],
                                ),
                              ),
                              // Ajoutez d'autres avis si nécessaire
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16),

              // Rent Partner Information
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(AppConfig.motos_1),
                ),

                title: Text(vehicle.kilometrage ?? 'Non spécifié'),
                subtitle: Text('Owner'), // Assuming fixed text here
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.message),
                      color: Colors.white,
                      style: ButtonStyle(
                        backgroundColor:
                            MaterialStateProperty.all(Colors.blueAccent),
                      ),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(Icons.call),
                      color: Colors.white,
                      style: ButtonStyle(
                        backgroundColor:
                            MaterialStateProperty.all(Colors.blueAccent),
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),

              // Price and Book Now Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${vehicle.puissance} / day',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Handle book now
                    },
                    child: Text('Book Now'),
                    style: ElevatedButton.styleFrom(
                        padding:
                            EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
