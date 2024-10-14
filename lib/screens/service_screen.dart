// import 'package:flutter/material.dart';

// class ServiceScreen extends StatelessWidget {
//   const ServiceScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: Text('Service Screen', style: TextStyle(color: Colors.black)),
//         actions: [
//           IconButton(
//               icon: Icon(Icons.notifications, color: Colors.black),
//               onPressed: () {}),
//           IconButton(
//               icon: Icon(Icons.settings, color: Colors.black),
//               onPressed: () {}),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Profile Section
//             Row(
//               children: [
//                 CircleAvatar(
//                   backgroundImage: AssetImage('assets/profile_image.png'),
//                   radius: 30,
//                 ),
//                 SizedBox(width: 10),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('Luck HotPot',
//                         style: TextStyle(
//                             fontSize: 18, fontWeight: FontWeight.bold)),
//                     Text('Member',
//                         style: TextStyle(color: Colors.orangeAccent)),
//                   ],
//                 ),
//                 Spacer(),
//                 Column(
//                   children: [
//                     Text('4', style: TextStyle(fontWeight: FontWeight.bold)),
//                     Text('Crushed'),
//                   ],
//                 ),
//                 SizedBox(width: 10),
//                 Column(
//                   children: [
//                     Text('28', style: TextStyle(fontWeight: FontWeight.bold)),
//                     Text('Browsed'),
//                   ],
//                 ),
//                 SizedBox(width: 10),
//                 Column(
//                   children: [
//                     Text('3', style: TextStyle(fontWeight: FontWeight.bold)),
//                     Text('Dropped'),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: 20),

//             // V CLUB Section
//             Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                     colors: [Colors.deepPurpleAccent, Colors.blueAccent]),
//                 borderRadius: BorderRadius.circular(15),
//               ),
//               padding: EdgeInsets.all(15),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text('V CLUB',
//                           style: TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold)),
//                       Text('Member of the exclusive',
//                           style: TextStyle(color: Colors.white70)),
//                     ],
//                   ),
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.white,
//                       foregroundColor: Colors.deepPurpleAccent,
//                     ),
//                     onPressed: () {},
//                     child: Text('Open'),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),

//             // My Order Section
//             Text('My order',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             SizedBox(height: 10),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildOrderIcon(Icons.credit_card, 'Payment'),
//                 _buildOrderIcon(Icons.local_shipping, 'Delivery'),
//                 _buildOrderIcon(Icons.store, 'Take'),
//                 _buildOrderIcon(Icons.done, 'Complete'),
//               ],
//             ),
//             SizedBox(height: 20),

//             // My Goods Section
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text('My goods',
//                     style:
//                         TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                 Text('Stay back! >', style: TextStyle(color: Colors.grey)),
//               ],
//             ),
//             SizedBox(height: 20),

//             // My Service Section
//             Text('My service',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             SizedBox(height: 10),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildServiceIcon(Icons.person, 'Client'),
//                 _buildServiceIcon(Icons.group, 'Invite'),
//                 _buildServiceIcon(Icons.message, 'Advice'),
//                 _buildServiceIcon(Icons.help, 'Help'),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Widget to create icons for "My order"
//   Widget _buildOrderIcon(IconData icon, String text) {
//     return Column(
//       children: [
//         Icon(icon, size: 30, color: Colors.pinkAccent),
//         SizedBox(height: 5),
//         Text(text),
//       ],
//     );
//   }

//   // Widget to create icons for "My service"
//   Widget _buildServiceIcon(IconData icon, String text) {
//     return Column(
//       children: [
//         Icon(icon, size: 30, color: Colors.blueAccent),
//         SizedBox(height: 5),
//         Text(text),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../config.dart';

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.grey[100], // Couleur de fond claire pour contraste

      body: Padding(
        padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section - Adapté au thème garage
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(AppConfig
                      .defaultvehicule), // Utiliser NetworkImage pour charger l'image depuis l'URL
                  radius: 30,
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('AutoMoto Garage',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Membre VIP', style: TextStyle(color: Colors.black)),
                  ],
                ),
                Spacer(),
                Column(
                  children: [
                    Text('4', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('Ent'),
                  ],
                ),
                SizedBox(width: 10),
                Column(
                  children: [
                    Text('28', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('Rép'),
                  ],
                ),
                SizedBox(width: 10),
                Column(
                  children: [
                    Text('3', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('Pann'),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),

            // Garage VIP Section
            Container(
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
                      Text('Garage',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      Text('Service exclusif pour nos membres',
                          style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                  SizedBox(
                    width: 90, // Définir une largeur fixe
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: () {},
                      child: Text('Accéder'),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 20),

            // My Order Section - Avec des icônes liés aux garages
            Text('Mes Services',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection:
                  Axis.horizontal, // Permet le défilement horizontal
              child: Row(
                children: [
                  _buildOrderIcon(
                      Icons.build, 'Entretien'), // Icône pour Entretien
                  SizedBox(width: 20), // Espace entre les icônes
                  _buildOrderIcon(Icons.fact_check,
                      'Contrôle technique'), // Icône pour Contrôle technique
                  SizedBox(width: 20), // Espace entre les icônes
                  _buildOrderIcon(Icons.engineering,
                      'Diagnostique'), // Icône pour Diagnostique
                  SizedBox(width: 20), // Espace entre les icônes
                  _buildOrderIcon(
                      Icons.car_repair, 'Réparation'), // Icône pour Réparation
                  SizedBox(width: 20), // Espace entre les icônes
                ],
              ),
            ),

            SizedBox(height: 20),

            // My Goods Section

            // Section pour Mes Outils
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Mes Outils',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('Voir tout >', style: TextStyle(color: Colors.grey)),
              ],
            ),
            SizedBox(
                height: 10), // Ajoute un espace entre le titre et les icônes
            SingleChildScrollView(
              scrollDirection:
                  Axis.horizontal, // Permet le défilement horizontal
              child: Row(
                children: [
                  _buildOrderIcon(
                      Icons.build, 'Clé à molette'), // Icône pour Clé à molette
                  SizedBox(width: 20), // Espace entre les icônes
                  _buildOrderIcon(Icons.local_gas_station,
                      'Scanner OBD'), // Icône pour Scanner OBD
                  SizedBox(width: 20), // Espace entre les icônes
                  // _buildOrderIcon(Icons.repair,
                  //     'Outils de réparation'), // Icône pour Outils de réparation
                  SizedBox(width: 20), // Espace entre les icônes
                  _buildOrderIcon(Icons.build_circle,
                      'Équipements de garage'), // Icône pour Équipements de garage
                  SizedBox(width: 20), // Espace entre les icônes
                  _buildOrderIcon(
                      Icons.battery_full, 'Chargeur'), // Icône pour Chargeur
                  SizedBox(width: 20), // Espace entre les icônes
                  _buildOrderIcon(Icons.settings,
                      'Outils de réglage'), // Icône pour Outils de réglage
                  SizedBox(width: 20), // Espace entre les icônes
                  _buildOrderIcon(Icons.check_circle,
                      'Outils de test'), // Icône pour Outils de test
                  SizedBox(width: 20), // Espace entre les icônes
                ],
              ),
            ),

            SizedBox(height: 20),

            // My Service Section - Lié aux services garage
            Text('Interventions Disponibles',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection:
                  Axis.horizontal, // Permet le défilement horizontal
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, // Alignement à gauche
                children: [
                  SizedBox(width: 10), // Pour ajouter un peu d'espace au début
                  _buildServiceIcon(Icons.engineering, 'Mécanique'),
                  SizedBox(width: 20),
                  _buildServiceIcon(Icons.electrical_services, 'Électrique'),
                  SizedBox(width: 20),
                  _buildServiceIcon(Icons.cleaning_services, 'Nettoyage'),
                  SizedBox(width: 20),
                  _buildServiceIcon(Icons.check_circle, 'Contrôle qualité'),
                  SizedBox(width: 20), // Contrôle qualité
                  _buildServiceIcon(Icons.warning, 'Sécurité'), // Sécurité
                  SizedBox(width: 20),
                  _buildServiceIcon(
                      Icons.build, 'Réparation'), // Réparation générale
                  SizedBox(width: 20),
                  _buildServiceIcon(Icons.settings, 'Réglage'),
                  SizedBox(width: 20),
                  _buildServiceIcon(Icons.local_gas_station, 'Vidange'),
                  SizedBox(width: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour créer les icônes de la section "Mes services"
  Widget _buildOrderIcon(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.black), // Couleur liée à un garage
        SizedBox(height: 5),
        Text(text),
      ],
    );
  }

  // Widget pour créer les icônes de la section "Interventions Disponibles"
  Widget _buildServiceIcon(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.blueAccent),
        SizedBox(height: 5),
        Text(text),
      ],
    );
  }
}
