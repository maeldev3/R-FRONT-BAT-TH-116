// import 'package:flutter/material.dart';
// import '../../models/vehicle.dart';
// import '../../config.dart';

// class VehicleDetailScreen extends StatelessWidget {
//   final Vehicle vehicle;

//   const VehicleDetailScreen({Key? key, required this.vehicle})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('${vehicle.marque} ${vehicle.modele}'),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: <Widget>[
//               // Car Image Carousel and Thumbnails
//               Container(
//                 height: 250,
//                 child: PageView(
//                   children: vehicle.images.isNotEmpty
//                       ? vehicle.images.map((image) {
//                           return Image.network(
//                             image.url,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) {
//                               return Image.network(
//                                 AppConfig.defaultvehicule,
//                                 fit: BoxFit.cover,
//                               );
//                             },
//                           );
//                         }).toList()
//                       : [
//                           Image.network(
//                             AppConfig
//                                 .defaultvehicule, // Image par défaut si la liste est vide
//                             fit: BoxFit.cover,
//                           ),
//                         ],
//                 ),
//               ),
//               SizedBox(height: 8),
//               // Thumbnails (Replace with a proper carousel indicator if needed)
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircleAvatar(radius: 4, backgroundColor: Colors.blue),
//                   SizedBox(width: 4),
//                   CircleAvatar(radius: 4, backgroundColor: Colors.grey),
//                   SizedBox(width: 4),
//                   CircleAvatar(radius: 4, backgroundColor: Colors.grey),
//                 ],
//               ),
//               SizedBox(height: 16),

//               // Vehicle Title and Rating

//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: SingleChildScrollView(
//                       // Permettre le défilement
//                       scrollDirection: Axis.horizontal,
//                       child: Text(
//                         '${vehicle.marque} ${vehicle.modele}',
//                         style: TextStyle(
//                             fontSize: 24, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ),
//                   Row(
//                     children: [
//                       Icon(Icons.star, color: Colors.orange, size: 20),
//                       SizedBox(width: 4),
//                       Text(
//                         vehicle.moteur.toString(),
//                         style: TextStyle(fontSize: 18),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),

//               SizedBox(height: 8),

//               DefaultTabController(
//                 length:
//                     4, // Modifier la longueur pour correspondre au nombre d'onglets
//                 child: Column(
//                   children: [
//                     TabBar(
//                       labelColor: Colors.blue,
//                       unselectedLabelColor: Colors.grey,
//                       indicatorColor: Colors.blue,
//                       tabs: [
//                         Tab(text: 'INFORMATIONS GÉNÉRALES'),
//                         Tab(text: 'Galerie'),
//                         Tab(text: 'Équipement'),
//                         Tab(text: 'Sécurité'),
//                       ],
//                     ),
//                     Container(
//                       height:
//                           400, // Augmenter la hauteur pour accueillir plus de contenu
//                       child: TabBarView(
//                         children: [
//                           // Onglet 1 : Informations Générales
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Text(
//                               'Energie : ${vehicle.typeCarburant ?? ""} ch\n'
//                               'Marque : ${vehicle.marque}\n'
//                               'Modèle : ${vehicle.modele}\n'
//                               'Boîte de vitesse : ${vehicle.transmission}\n'
//                               'Puissance fiscale : ${vehicle.puissanceFiscale}\n'
//                               'Puissance DIN : ${vehicle.puissance} ch\n'
//                               'Type de moteur : ${vehicle.moteur}\n'
//                               'Nombre de places : ${vehicle.nombreDePlace}\n'
//                               'Couleur : ${vehicle.couleur ?? "Pas de couleur disponible."}',
//                               style: TextStyle(fontSize: 16),
//                             ),
//                           ),

//                           // Onglet 2 : Galerie
//                           vehicle.images.isNotEmpty
//                               ? GridView.builder(
//                                   gridDelegate:
//                                       SliverGridDelegateWithFixedCrossAxisCount(
//                                     crossAxisCount: 2,
//                                     crossAxisSpacing: 4.0,
//                                     mainAxisSpacing: 4.0,
//                                   ),
//                                   itemCount: vehicle.images.length,
//                                   itemBuilder: (context, index) {
//                                     return Image.network(
//                                       vehicle.images[index].url,
//                                       fit: BoxFit.cover,
//                                     );
//                                   },
//                                 )
//                               : Center(child: Text('Aucune image disponible')),

//                           // Onglet 3 : Équipement
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Text(
//                               'Toit panoramique\n'
//                               'Cuir (volant)\n'
//                               'Régulateur de vitesse\n'
//                               'Feux à LED\n'
//                               'Bluetooth\n'
//                               'Climatisation électronique\n'
//                               'Démarrage sans clé\n'
//                               'Navigation GPS\n'
//                               'Volant réglable en hauteur\n'
//                               'Système d\'assistance au démarrage en côte',
//                               style: TextStyle(fontSize: 16),
//                             ),
//                           ),

//                           // Onglet 4 : Sécurité
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Text(
//                               'Airbags conducteur et passager\n'
//                               'Assistance au freinage d’urgence\n'
//                               'Caméra de recul Haute Définition\n'
//                               'Ceintures de sécurité avec prétensionneur\n'
//                               'Feux de jour à LED\n'
//                               'Système antiblocage des freins (ABS)\n'
//                               'Système de stabilité électronique (ESP)\n'
//                               'Système de surveillance de la pression des pneumatiques (TPMS)\n'
//                               'Points d’ancrage ISOFIX',
//                               style: TextStyle(fontSize: 16),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               SizedBox(height: 16),

//               // Rent Partner Information
//               ListTile(
//                 leading: CircleAvatar(
//                   backgroundImage: NetworkImage(AppConfig.motos_1),
//                 ),

//                 title: Text(vehicle.kilometrage ?? 'Non spécifié'),
//                 subtitle: Text('Owner'), // Assuming fixed text here
//                 trailing: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     IconButton(
//                       icon: Icon(Icons.message),
//                       color: Colors.white,
//                       style: ButtonStyle(
//                         backgroundColor:
//                             MaterialStateProperty.all(Colors.blueAccent),
//                       ),
//                       onPressed: () {},
//                     ),
//                     IconButton(
//                       icon: Icon(Icons.call),
//                       color: Colors.white,
//                       style: ButtonStyle(
//                         backgroundColor:
//                             MaterialStateProperty.all(Colors.blueAccent),
//                       ),
//                       onPressed: () {},
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 16),

//               // Price and Book Now Button
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     '\$${vehicle.puissance} / day',
//                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   ),
//                   ElevatedButton(
//                     onPressed: () {
//                       // Handle book now
//                     },
//                     child: Text('Book Now'),
//                     style: ElevatedButton.styleFrom(
//                         padding:
//                             EdgeInsets.symmetric(horizontal: 32, vertical: 12),
//                         backgroundColor: Colors.blueAccent,
//                         foregroundColor: Colors.white),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../models/vehicle.dart';
import '../../config.dart';

class VehicleDetailScreen extends StatefulWidget {
  final Vehicle vehicle;

  const VehicleDetailScreen({Key? key, required this.vehicle})
      : super(key: key);

  @override
  _VehicleDetailScreenState createState() => _VehicleDetailScreenState();
}

class _VehicleDetailScreenState extends State<VehicleDetailScreen> {
  PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            '${widget.vehicle.marque ?? ''} ${widget.vehicle.modele ?? ''}'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Car Image Carousel
              Container(
                height: 250,
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (int index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: widget.vehicle.images.isNotEmpty
                      ? widget.vehicle.images.length
                      : 1,
                  physics:
                      BouncingScrollPhysics(), // Ajout de la propriété physics
                  itemBuilder: (context, index) {
                    return Image.network(
                      widget.vehicle.images.isNotEmpty
                          ? widget.vehicle.images[index].url
                          : AppConfig.defaultvehicule, // Image par défaut
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.network(
                          AppConfig.defaultmotos, // Image de secours
                          fit: BoxFit.cover,
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 8),
              // Carousel indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.vehicle.images.isNotEmpty
                      ? widget.vehicle.images.length
                      : 1,
                  (index) => AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 4.0),
                    height: 8.0,
                    width: _currentPage == index ? 12.0 : 8.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentPage == index
                          ? Colors.blue
                          : Colors.grey, // Active or inactive color
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),

              // Vehicle Title and Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Text(
                        '${widget.vehicle.marque ?? ''} ${widget.vehicle.modele ?? ''}',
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
                        widget.vehicle.moteur.toString(),
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 8),

              DefaultTabController(
                length: 4, // Correspond au nombre d'onglets
                child: Column(
                  children: [
                    TabBar(
                      labelColor: Colors.blue,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: Colors.blue,
                      tabs: [
                        Tab(text: 'INFORMATIONS GÉNÉRALES'),
                        Tab(text: 'Galerie'),
                        Tab(text: 'Équipement'),
                        Tab(text: 'Sécurité'),
                      ],
                    ),
                    Container(
                      height: 400, // Ajuster selon le contenu
                      child: TabBarView(
                        children: [
                          // Onglet 1 : Informations Générales
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'Energie : ${widget.vehicle.typeCarburant ?? ""}\n'
                              'Marque : ${widget.vehicle.marque ?? ''}\n'
                              'Modèle : ${widget.vehicle.modele ?? ''}\n'
                              'Boîte de vitesse : ${widget.vehicle.transmission ?? ''}\n'
                              'Puissance fiscale : ${widget.vehicle.puissanceFiscale ?? ''}\n'
                              'Puissance DIN : ${widget.vehicle.puissance ?? ''} ch\n'
                              'Type de moteur : ${widget.vehicle.moteur ?? ''}\n'
                              'Nombre de places : ${widget.vehicle.nombreDePlace ?? ''}\n'
                              'Couleur : ${widget.vehicle.couleur ?? ""}',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),

                          // Onglet 2 : Galerie
                          widget.vehicle.images.isNotEmpty
                              ? GridView.builder(
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 4.0,
                                    mainAxisSpacing: 4.0,
                                  ),
                                  itemCount: widget.vehicle.images.length,
                                  itemBuilder: (context, index) {
                                    return Image.network(
                                      widget.vehicle.images[index].url,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                )
                              : Center(child: Text('Aucune image disponible')),

                          // Onglet 3 : Équipement
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'Toit panoramique\n'
                              'Cuir (volant)\n'
                              'Régulateur de vitesse\n'
                              'Feux à LED\n'
                              'Bluetooth\n'
                              'Climatisation électronique\n'
                              'Démarrage sans clé\n'
                              'Navigation GPS\n'
                              'Volant réglable en hauteur\n'
                              'Système d\'assistance au démarrage en côte',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),

                          // Onglet 4 : Sécurité
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'Airbags conducteur et passager\n'
                              'Assistance au freinage d’urgence\n'
                              'Caméra de recul Haute Définition\n'
                              'Ceintures de sécurité avec prétensionneur\n'
                              'Feux de jour à LED\n'
                              'Système antiblocage des freins (ABS)\n'
                              'Système de stabilité électronique (ESP)\n'
                              'Système de surveillance de la pression des pneumatiques (TPMS)\n'
                              'Points d’ancrage ISOFIX',
                              style: TextStyle(fontSize: 16),
                            ),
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
                title: Text(widget.vehicle.kilometrage ?? 'Non spécifié'),
                subtitle: Text('Propriétaire'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.message),
                      color: Colors.blueAccent,
                      onPressed: () {
                        // Action sur le message
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.call),
                      color: Colors.blueAccent,
                      onPressed: () {
                        // Action sur l'appel
                      },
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
                    '\$${widget.vehicle.puissance} / jour',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Gérer la réservation
                    },
                    child: Text('Réserver maintenant'),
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

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
