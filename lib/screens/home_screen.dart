// import 'package:flutter/material.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text(
//         'Bienvenue dans l\'Accueil',
//         style: TextStyle(fontSize: 24),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../repositories/vehicle_repository.dart';
// import '../models/vehicle.dart';
// import './vehicule/VehicleDetailScreen.dart';
// import '../screens/vehicule/add_vehicule_screen.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({Key? key}) : super(key: key);

//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final VehicleRepository vehicleRepository = VehicleRepository();
//   List<Vehicle> vehicles = [];
//   bool isLoading = true;
//   bool _isExpanded = false; // Ajouté pour gérer l'état d'expansion des FABs

//   @override
//   void initState() {
//     super.initState();
//     fetchVehicles();
//   }

//   void fetchVehicles() async {
//     setState(() {
//       isLoading = true;
//     });
//     try {
//       List<Vehicle> fetchedVehicles = await vehicleRepository.fetchVehicles();
//       setState(() {
//         vehicles = fetchedVehicles;
//         isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Erreur lors du chargement des véhicules : $error'),
//         ),
//       );
//     }
//   }

//   void _toggleFab() {
//     setState(() {
//       _isExpanded = !_isExpanded; // Alterne l'état d'expansion
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             padding: EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Section des meilleures marques
//                 _buildSectionTitle('Meilleure marque', () {}),
//                 SizedBox(height: 10),
//                 _buildBrandFilter(),
//                 SizedBox(height: 20),

//                 // Section des meilleurs tarifs
//                 _buildSectionTitle('Meilleur tarif', () {}),
//                 SizedBox(height: 10),
//                 isLoading
//                     ? Center(child: CircularProgressIndicator())
//                     : vehicles.isEmpty
//                         ? Center(child: Text('Aucun véhicule trouvé.'))
//                         : _buildVehicleList(),
//                 SizedBox(height: 20),

//                 // Section des voitures de luxe
//                 _buildSectionTitle('Voitures de luxe', () {}),
//                 _buildLuxuryVehicleList(),
//               ],
//             ),
//           ),

//           // Bouton flottant principal
//           Align(
//             alignment: Alignment.bottomRight,
//             child: Stack(
//               children: [
//                 // Boutons supplémentaires qui apparaissent lors de l'expansion
//                 if (_isExpanded) ...[
//                   Positioned(
//                     bottom: 60,
//                     right: 60,
//                     child: FloatingActionButton(
//                       onPressed: () {
//                         // Action pour créer une voiture
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (_) => AddVehicleScreen()),
//                         );
//                       },
//                       backgroundColor: Colors.green,
//                       child: Icon(Icons.car_repair),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 120,
//                     right: 120,
//                     child: FloatingActionButton(
//                       onPressed: () {
//                         // Action pour accéder au garage
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (_) => GarageScreen()),
//                         );
//                       },
//                       backgroundColor: Colors.blue,
//                       child: Icon(Icons.garage),
//                     ),
//                   ),
//                 ],
//                 // Bouton flottant principal
//                 FloatingActionButton(
//                   onPressed: _toggleFab,
//                   child: Icon(_isExpanded ? Icons.close : Icons.add),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Widget d'aide pour les titres de section
//   Widget _buildSectionTitle(String title, VoidCallback onSeeAll) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           title,
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         GestureDetector(
//           onTap: onSeeAll,
//           child: Text(
//             'Voir Tout',
//             style: TextStyle(color: Colors.blue),
//           ),
//         ),
//       ],
//     );
//   }

//   // Boutons de filtre des marques principales
//   Widget _buildBrandFilter() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         _buildBrandButton('All'),
//         _buildBrandButton('Mercedes'),
//         _buildBrandButton('Audi'),
//         _buildBrandButton('Tesla'),
//       ],
//     );
//   }

//   Widget _buildBrandButton(String brand) {
//     return ElevatedButton(
//       onPressed: () {},
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.grey[200], // couleur d'arrière-plan
//         foregroundColor: Colors.black, // couleur du texte
//         elevation: 0,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//         ),
//       ),
//       child: Text(brand),
//     );
//   }

//   // Liste des véhicules les mieux notés à partir des données récupérées
//   Widget _buildVehicleList() {
//     return Column(
//       children: vehicles.map((vehicle) {
//         return _buildVehicleItem(
//             vehicle.marque ?? 'Marque non spécifiée',
//             vehicle.modele,
//             vehicle.kilometrage != null
//                 ? '${vehicle.kilometrage} (${vehicle.annee})'
//                 : 'Aucune évaluation disponible',
//             vehicle.images.isNotEmpty
//                 ? vehicle.images[0].url
//                 : 'assets/images/car.jpg',
//             vehicle);
//       }).toList(),
//     );
//   }

//   // Carte d'élément de véhicule
//   Widget _buildVehicleItem(
//       String name, price, String rating, String imageUrl, vehicle) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 2,
//       child: Row(
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Image.network(
//               imageUrl,
//               height: 100,
//               width: 100,
//               fit: BoxFit.cover,
//               errorBuilder: (context, error, stackTrace) {
//                 return Image.network(
//                   'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
//                   height: 100,
//                   width: 100,
//                   fit: BoxFit.cover,
//                 );
//               },
//             ),
//           ),
//           SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(name,
//                     style:
//                         TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                 SizedBox(height: 5),
//                 Text('$price',
//                     style: TextStyle(fontSize: 14, color: Colors.grey)),
//                 SizedBox(height: 5),
//                 Row(
//                   children: [
//                     Icon(Icons.star, color: Colors.yellow, size: 16),
//                     SizedBox(width: 5),
//                     Text(rating, style: TextStyle(fontSize: 12)),
//                   ],
//                 ),
//                 SizedBox(height: 10),
//                 SizedBox(
//                   height: 25, // Définir la hauteur souhaitée du bouton
//                   width: 100, // Définir la largeur souhaitée du bouton
//                   child: ElevatedButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) =>
//                               VehicleDetailScreen(vehicle: vehicle),
//                         ),
//                       );
//                     },
//                     child: Text('Détail'),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blueAccent,
//                       foregroundColor: Colors.white,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//               ],
//             ),
//           ),
//           Icon(Icons.favorite_border),
//           SizedBox(width: 10),
//         ],
//       ),
//     );
//   }

//   // Liste des véhicules de luxe
//   Widget _buildLuxuryVehicleList() {
//     return Column(
//       children: [
//         _buildVehicleItem(
//             'Audi Q7',
//             '6,00,000',
//             '4.8 (200 reviews)',
//             'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
//             'x'),
//         SizedBox(height: 10),
//         _buildVehicleItem(
//             'Porsche Panamera',
//             '7,00,000',
//             '4.9 (100 reviews)',
//             'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
//             'q'),
//       ],
//     );
//   }
// }

// class GarageScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Garage")),
//       body: Center(child: Text("Écran du garage")),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({Key? key}) : super(key: key);

//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         title: Row(
//           children: [
//             Icon(Icons.location_on, color: Colors.blue),
//             SizedBox(width: 8),
//             Text(
//               'France',
//               style: TextStyle(color: Colors.black),
//             ),
//             Icon(Icons.keyboard_arrow_down, color: Colors.black),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.person, color: Colors.blue),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Search Bar
//             TextField(
//               decoration: InputDecoration(
//                 hintText: 'Recherche',
//                 prefixIcon: Icon(Icons.search),
//                 filled: true,
//                 fillColor: Colors.grey[200],
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),

//             // Brands
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Marque',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   'Voir Tout',
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.blue,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 _buildBrandIcon(
//                     'http://192.168.88.16:8000/storage/images/brand/bmw.png'), // Ajoutez ici vos icônes de marques
//                 _buildBrandIcon(
//                     'http://192.168.88.16:8000/storage/images/brand/toyota.png'),
//                 _buildBrandIcon(
//                     'http://192.168.88.16:8000/storage/images/brand/mercedes-benz.png'),
//                 _buildBrandIcon(
//                     'http://192.168.88.16:8000/storage/images/brand/tesla.png'),
//               ],
//             ),
//             SizedBox(height: 24),

//             // Popular Car
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Popular Car',
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   'Voir Tout',
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.blue,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),

//             // Car Card
//             _buildCarCard(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildBrandIcon(String assetPath) {
//     return Column(
//       children: [
//         CircleAvatar(
//           backgroundColor: Colors.grey[200],
//           radius: 30,
//           child: Image.network(assetPath, height: 30, width: 30),
//         ),
//         SizedBox(height: 8),
//         Text('Marque'),
//       ],
//     );
//   }

//   Widget _buildCarCard() {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Stack(
//               children: [
//                 Image.network(
//                   'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
//                   height: 150,
//                   width: 400,
//                 ),
//                 Positioned(
//                   right: 8,
//                   top: 8,
//                   child: Icon(Icons.favorite, color: Colors.red),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//             Text(
//               'Hyundai Verna',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 8),
//             Text(
//               '\$25.00/hr',
//               style: TextStyle(fontSize: 16, color: Colors.blue),
//             ),
//             SizedBox(height: 8),
//             Row(
//               children: [
//                 Icon(Icons.settings, size: 16),
//                 SizedBox(width: 4),
//                 Text('Manual'),
//                 SizedBox(width: 16),
//                 Icon(Icons.local_gas_station, size: 16),
//                 SizedBox(width: 4),
//                 Text('Petrol'),
//                 SizedBox(width: 16),
//                 Icon(Icons.airline_seat_recline_extra, size: 16),
//                 SizedBox(width: 4),
//                 Text('5 Seats'),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Liste des actions de garage et des services associés
  final List<Map<String, dynamic>> garageActions = [
    {
      'action': 'Entretien',
      'services': [
        'Vidange',
        'Révision',
        'Contrôle des freins',
        'Contrôle des pneus'
      ]
    },
    {
      'action': 'Réparation',
      'services': [
        'Réparation moteur',
        'Changement de pare-brise',
        'Réparation des freins'
      ]
    },
    {
      'action': 'Contrôle technique',
      'services': [
        'Contrôle des émissions',
        'Vérification des éclairages',
        'Test des freins'
      ]
    },
    {
      'action': 'Diagnostic',
      'services': [
        'Diagnostic électronique',
        'Analyse des systèmes de sécurité',
        'Diagnostic moteur'
      ]
    },
  ];

  final List<Map<String, String>> brands = [
    {
      'path': 'http://192.168.88.16:8000/storage/images/brand/bmw.png',
      'name': 'BMW'
    },
    {
      'path': 'http://192.168.88.16:8000/storage/images/brand/toyota.png',
      'name': 'Toyota'
    },
    {
      'path':
          'http://192.168.88.16:8000/storage/images/brand/mercedes-benz.png',
      'name': 'Mercedes-Benz'
    },
    {
      'path': 'http://192.168.88.16:8000/storage/images/brand/tesla.png',
      'name': 'Tesla'
    },
    {
      'path': 'http://192.168.88.16:8000/storage/images/brand/nissan.png',
      'name': 'Nissan'
    },
    {
      'path': 'http://192.168.88.16:8000/storage/images/brand/opel.png',
      'name': 'Opel'
    },
    {
      'path': 'http://192.168.88.16:8000/storage/images/brand/peugeot.png',
      'name': 'Peugeot'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Icon(Icons.location_on, color: Colors.blue),
            SizedBox(width: 8),
            Text(
              'France',
              style: TextStyle(color: Colors.black),
            ),
            Icon(Icons.keyboard_arrow_down, color: Colors.black),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.person, color: Colors.blue),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        // Ajout d'un scroll vertical global
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Barre de recherche
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Recherche',
                        prefixIcon: Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  IconButton(
                    icon: Icon(Icons.tune, color: Colors.blue),
                    onPressed: () {
                      // Action pour le filtre
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Section Marque
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Marques',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: brands
                      .map<Widget>((brand) => Row(
                            children: [
                              _buildBrandIcon(brand['path']!, brand['name']!),
                              SizedBox(width: 16),
                            ],
                          ))
                      .toList(),
                ),
              ),
              SizedBox(height: 24),

              // Section Voiture Populaire
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Voitures Populaires',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Voir Tout',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              _buildCarCard(),

              SizedBox(height: 16),

              // Section Garage
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Action Garage',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Voir Tout',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),

              // Liste des actions de garage
              ListView.builder(
                shrinkWrap: true, // Empêche ListView d'étendre sa hauteur
                physics:
                    NeverScrollableScrollPhysics(), // Empêche le scroll interne
                itemCount: garageActions.length,
                itemBuilder: (context, index) {
                  return _buildGarageActionCard(garageActions[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fonction pour afficher les icônes des marques
  Widget _buildBrandIcon(String assetPath, String brandName) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey[200],
          radius: 30,
          child: Image.network(assetPath, height: 30, width: 30),
        ),
        SizedBox(height: 8),
        Text(brandName),
      ],
    );
  }

  // Fonction pour la carte de voiture
  Widget _buildCarCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                    'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
                    width: double.infinity, // Prend toute la largeur disponible
                    height: 200,
                    fit: BoxFit.cover),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Icon(Icons.favorite, color: Colors.red),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Hyundai Verna',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$25.00/hr',
                  style: TextStyle(fontSize: 16, color: Colors.blue),
                ),
              ],
            ),
            SizedBox(height: 8),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.settings, size: 16),
                SizedBox(width: 4),
                Text('Manuelle'),
                SizedBox(width: 16),
                Icon(Icons.local_gas_station, size: 16),
                SizedBox(width: 4),
                Text('Essence'),
                SizedBox(width: 16),
                Icon(Icons.airline_seat_recline_extra, size: 16),
                SizedBox(width: 4),
                Text('5 places'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Fonction pour la carte d'action garage
  // Widget _buildGarageActionCard(Map<String, dynamic> action) {
  //   return Card(
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //     child: Padding(
  //       padding: const EdgeInsets.all(16.0),
  //       child: ExpansionTile(
  //         title: Row(
  //           children: [
  //             Icon(Icons.build, color: Colors.blue, size: 32),
  //             SizedBox(width: 16),
  //             Text(
  //               action['action'],
  //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  //             ),
  //           ],
  //         ),
  //         children: [
  //           Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: action['services'].map<Widget>((service) {
  //               return Padding(
  //                 padding: const EdgeInsets.symmetric(vertical: 4),
  //                 child: Row(
  //                   children: [
  //                     Icon(Icons.check_circle, color: Colors.green, size: 16),
  //                     SizedBox(width: 8),
  //                     Text(service),
  //                   ],
  //                 ),
  //               );
  //             }).toList(),
  //           )
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildGarageActionCard(Map<String, dynamic> action) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white, // Couleur de fond pour la carte
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ExpansionTile(
          title: Row(
            children: [
              Icon(Icons.build, color: Colors.blue, size: 32),
              SizedBox(width: 16),
              Expanded(
                child: Text(
                  action['action'],
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black), // Ajout de la couleur du texte
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: action['services'].map<Widget>((service) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green, size: 16),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          service,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color:
                                  Colors.black), // Ajout de la couleur du texte
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
