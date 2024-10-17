// import 'package:flutter/material.dart';
// import '../models/brand.dart';
// import '../repositories/brand_repository.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({Key? key}) : super(key: key);

//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final _brandRepository = BrandRepository();
//   List<Brand> listbrands = [];
//   bool isLoading = true;

//   // Liste des actions de garage et des services associés
//   final List<Map<String, dynamic>> garageActions = [
//     {
//       'action': 'Entretien',
//       'services': [
//         'Vidange',
//         'Révision',
//         'Contrôle des freins',
//         'Contrôle des pneus'
//       ]
//     },
//     {
//       'action': 'Réparation',
//       'services': [
//         'Réparation moteur',
//         'Changement de pare-brise',
//         'Réparation des freins'
//       ]
//     },
//     {
//       'action': 'Contrôle technique',
//       'services': [
//         'Contrôle des émissions',
//         'Vérification des éclairages',
//         'Test des freins'
//       ]
//     },
//     {
//       'action': 'Diagnostic',
//       'services': [
//         'Diagnostic électronique',
//         'Analyse des systèmes de sécurité',
//         'Diagnostic moteur'
//       ]
//     },
//   ];

//   final List<Map<String, String>> brands = [
//     {
//       'path': 'http://192.168.88.16:8000/storage/images/brand/bmw.png',
//       'name': 'BMW'
//     },
//     {
//       'path': 'http://192.168.88.16:8000/storage/images/brand/toyota.png',
//       'name': 'Toyota'
//     },
//     {
//       'path':
//           'http://192.168.88.16:8000/storage/images/brand/mercedes-benz.png',
//       'name': 'Mercedes-Benz'
//     },
//     {
//       'path': 'http://192.168.88.16:8000/storage/images/brand/tesla.png',
//       'name': 'Tesla'
//     },
//     {
//       'path': 'http://192.168.88.16:8000/storage/images/brand/nissan.png',
//       'name': 'Nissan'
//     },
//     {
//       'path': 'http://192.168.88.16:8000/storage/images/brand/opel.png',
//       'name': 'Opel'
//     },
//     {
//       'path': 'http://192.168.88.16:8000/storage/images/brand/peugeot.png',
//       'name': 'Peugeot'
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     fetchBrands();
//   }

//   void fetchBrands() async {
//     setState(() {
//       isLoading = true;
//     });
//     try {
//       List<Brand> fetchedBrand = await _brandRepository.fetchBrands();
//       setState(() {
//         listbrands = fetchedBrand;
//         print(
//             'Liste des marques: ${listbrands.map((brand) => brand.name).toList()}');
//         isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         isLoading = false;
//       });
//       print('Erreur lors du chargement des marques : $error');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Erreur lors du chargement des marques : $error'),
//         ),
//       );
//     }
//   }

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
//         // actions: [
//         //   IconButton(
//         //     icon: Icon(Icons.person, color: Colors.blue),
//         //     onPressed: () {},
//         //   ),
//         // ],
//       ),
//       body: SingleChildScrollView(
//         // Ajout d'un scroll vertical global
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Barre de recherche
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       decoration: InputDecoration(
//                         hintText: 'Recherche',
//                         prefixIcon: Icon(Icons.search),
//                         filled: true,
//                         fillColor: Colors.grey[200],
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: BorderSide.none,
//                         ),
//                         contentPadding:
//                             EdgeInsets.symmetric(vertical: 10, horizontal: 15),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 10),
//                   IconButton(
//                     icon: Icon(Icons.tune, color: Colors.blue),
//                     onPressed: () {
//                       // Action pour le filtre
//                     },
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20),

//               // Section Marque
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Marques',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 16),

//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: listbrands
//                       .map<Widget>((brand) => Row(
//                             children: [
//                               _buildBrandIcon(
//                                   brand.url ?? '', brand.name ?? ''),
//                               SizedBox(width: 16),
//                             ],
//                           ))
//                       .toList(),
//                 ),
//               ),
//               SizedBox(height: 24),

//               // Section Voiture Populaire
// Row(
//   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//   children: [
//     Text(
//       'Voitures Populaires',
//       style: TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.bold,
//       ),
//     ),
//     Text(
//       'Voir Tout',
//       style: TextStyle(
//         fontSize: 16,
//         color: Colors.blue,
//       ),
//     ),
//   ],
// ),
//               _buildCarCard(),

//               SizedBox(height: 16),

//               // Section Garage
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Action Garage',
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     'Voir Tout',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.blue,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 16),

//               // Liste des actions de garage
//               ListView.builder(
//                 shrinkWrap: true, // Empêche ListView d'étendre sa hauteur
//                 physics:
//                     NeverScrollableScrollPhysics(), // Empêche le scroll interne
//                 itemCount: garageActions.length,
//                 itemBuilder: (context, index) {
//                   return _buildGarageActionCard(garageActions[index]);
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Fonction pour afficher les icônes des marques
//   Widget _buildBrandIcon(String assetPath, String brandName) {
//     return Column(
//       children: [
//         CircleAvatar(
//           backgroundColor: Colors.grey[200],
//           radius: 30,
//           child: Image.network(assetPath, height: 35, width: 35),
//         ),
//         SizedBox(height: 8),
//         Text(brandName),
//       ],
//     );
//   }

// // Fonction pour construire chaque icône de marque
//   // Widget _buildBrandIcon(String imageUrl, String name) {
//   //   return Column(
//   //     children: [
//   //       // Image de la marque
//   //       Image.network(
//   //         imageUrl,
//   //         width: 40,
//   //         height: 40,
//   //         errorBuilder: (context, error, stackTrace) {
//   //           return Icon(Icons.broken_image, size: 60); // Si l'image échoue
//   //         },
//   //       ),
//   //       SizedBox(height: 8),
//   //       // Nom de la marque
//   //       Text(
//   //         name,
//   //         style: TextStyle(fontSize: 16),
//   //       ),
//   //     ],
//   //   );
//   // }

//   // Fonction pour la carte de voiture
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
//                     'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
//                     width: double.infinity, // Prend toute la largeur disponible
//                     height: 200,
//                     fit: BoxFit.cover),
//                 Positioned(
//                   right: 8,
//                   top: 8,
//                   child: Icon(Icons.favorite, color: Colors.red),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Hyundai Verna',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 Text(
//                   '\$25.00/hr',
//                   style: TextStyle(fontSize: 16, color: Colors.blue),
//                 ),
//               ],
//             ),
//             SizedBox(height: 8),
//             SizedBox(height: 8),
//             Row(
//               children: [
//                 Icon(Icons.settings, size: 16),
//                 SizedBox(width: 4),
//                 Text('Manuelle'),
//                 SizedBox(width: 16),
//                 Icon(Icons.local_gas_station, size: 16),
//                 SizedBox(width: 4),
//                 Text('Essence'),
//                 SizedBox(width: 16),
//                 Icon(Icons.airline_seat_recline_extra, size: 16),
//                 SizedBox(width: 4),
//                 Text('5 places'),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Fonction pour la carte d'action garage
//   // Widget _buildGarageActionCard(Map<String, dynamic> action) {
//   //   return Card(
//   //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//   //     child: Padding(
//   //       padding: const EdgeInsets.all(16.0),
//   //       child: ExpansionTile(
//   //         title: Row(
//   //           children: [
//   //             Icon(Icons.build, color: Colors.blue, size: 32),
//   //             SizedBox(width: 16),
//   //             Text(
//   //               action['action'],
//   //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//   //             ),
//   //           ],
//   //         ),
//   //         children: [
//   //           Column(
//   //             crossAxisAlignment: CrossAxisAlignment.start,
//   //             children: action['services'].map<Widget>((service) {
//   //               return Padding(
//   //                 padding: const EdgeInsets.symmetric(vertical: 4),
//   //                 child: Row(
//   //                   children: [
//   //                     Icon(Icons.check_circle, color: Colors.green, size: 16),
//   //                     SizedBox(width: 8),
//   //                     Text(service),
//   //                   ],
//   //                 ),
//   //               );
//   //             }).toList(),
//   //           )
//   //         ],
//   //       ),
//   //     ),
//   //   );
//   // }

//   Widget _buildGarageActionCard(Map<String, dynamic> action) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       color: Colors.white, // Couleur de fond pour la carte
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ExpansionTile(
//           title: Row(
//             children: [
//               Icon(Icons.build, color: Colors.blue, size: 32),
//               SizedBox(width: 16),
//               Expanded(
//                 child: Text(
//                   action['action'],
//                   style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black), // Ajout de la couleur du texte
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//             ],
//           ),
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: action['services'].map<Widget>((service) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 4),
//                   child: Row(
//                     children: [
//                       Icon(Icons.check_circle, color: Colors.green, size: 16),
//                       SizedBox(width: 8),
//                       Expanded(
//                         child: Text(
//                           service,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                               color:
//                                   Colors.black), // Ajout de la couleur du texte
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               }).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../models/brand.dart';
import '../repositories/brand_repository.dart';
import '../widgets/home/brand_icon.dart';
import '../widgets/home/car_card.dart';
import '../widgets/home/garage_action_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _brandRepository = BrandRepository();
  List<Brand> listbrands = [];
  bool isLoading = true;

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

  @override
  void initState() {
    super.initState();
    fetchBrands();
  }

  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Brand> fetchedBrand = await _brandRepository.fetchBrands();
      setState(() {
        listbrands = fetchedBrand;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des marques : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          // padding: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.only(top: 20, left: 16, right: 16),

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
                  // IconButton(
                  //   icon: Icon(Icons.tune, color: Colors.blue),
                  //   onPressed: () {},
                  // ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors
                          .grey[300], // Couleur de fond grise pour l'icône
                      borderRadius:
                          BorderRadius.circular(12), // Arrondir les coins
                    ),
                    child: IconButton(
                      icon: Icon(Icons.tune,
                          color: Colors.blue), // Couleur de l'icône
                      onPressed: () {},
                    ),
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

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: listbrands
                      .map<Widget>((brand) => BrandIcon(
                            imageUrl: brand.url ?? '',
                            brandName: brand.name ?? '',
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
                    'Voitures',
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
              CarCard(), // Utilisation du widget CarCard

              SizedBox(height: 16),

              // Liste des actions de garage
              // Liste des actions de garage
              // ListView.builder(
              //   shrinkWrap: true,
              //   physics: NeverScrollableScrollPhysics(),
              //   itemCount: garageActions.length,
              //   itemBuilder: (context, index) {
              //     return GarageActionCard(action: garageActions[index]);
              //   },
              // ),
              GarageActionCard(),
            ],
          ),
        ),
      ),
    );
  }
}
