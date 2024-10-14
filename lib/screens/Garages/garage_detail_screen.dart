// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:flutter/material.dart';

// class GarageDetailScreen extends StatelessWidget {
//   final Garage garage;

//   GarageDetailScreen({required this.garage});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // backgroundColor: Color(0xFF1C1C2E), // Couleur de fond sombre
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: Text(garage.name, style: TextStyle(color: Colors.black)),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios, color: Colors.black),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: SingleChildScrollView(
//         // Permet le défilement si le contenu est trop long
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Nom et ville du garage
//               Center(
//                 child: Column(
//                   children: [
//                     Text(garage.name,
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold)),
//                     SizedBox(height: 8), // Espacement entre le nom et la ville
//                     // Text("Ville: ${garage.ville}",
//                     //     style: TextStyle(color: Colors.black70, fontSize: 18)),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 30), // Espacement vertical important

//               // Image principale du garage
//               Center(
//                 child: Image.network(
//                   garage.images.isNotEmpty
//                       ? garage.images[0].url
//                       : 'https://via.placeholder.com/150',
//                   height: 250, // Hauteur de l'image principale
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               SizedBox(height: 30), // Espacement vertical important

//               // Détails du garage
//               Text(garage.name,
//                   style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold)),
//               SizedBox(height: 15), // Espacement avant les détails
//               Row(
//                 children: [
//                   Icon(Icons.location_on, color: Colors.blue),
//                   SizedBox(width: 10),
//                   Expanded(
//                     child: Text(garage.address,
//                         style: TextStyle(color: Colors.black, fontSize: 16)),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 15),
//               Row(
//                 children: [
//                   Icon(Icons.phone, color: Colors.blue),
//                   SizedBox(width: 10),
//                   Text(garage.phone,
//                       style: TextStyle(color: Colors.black, fontSize: 16)),
//                 ],
//               ),
//               SizedBox(height: 15),
//               Row(
//                 children: [
//                   Icon(Icons.build, color: Colors.blue),
//                   SizedBox(width: 10),
//                   Text("Spécialité: ${garage.speciality}",
//                       style: TextStyle(color: Colors.black, fontSize: 16)),
//                 ],
//               ),

//               SizedBox(height: 25), // Espacement important

//               // Colonnes défilantes sous "Détails du Garage"
//               Text("A propos du Garage",
//                   style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold)),
//               SizedBox(height: 15), // Espacement avant la section de services
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: [
//                     _buildServiceColumn(Icons.garage, garage.speciality),
//                     SizedBox(width: 15), // Espacement entre les colonnes
//                     _buildServiceColumn(Icons.language, garage.languages),
//                     SizedBox(width: 15), // Espacement entre les colonnes
//                     _buildServiceColumn(Icons.flag, garage.pays),
//                     SizedBox(width: 15), // Espacement entre les colonnes
//                     _buildServiceColumn(Icons.phone, garage.phone),
//                     SizedBox(width: 15), // Espacement entre les colonnes
//                     _buildServiceColumn(Icons.support, 'Service 5'),
//                     SizedBox(width: 15), // Espacement entre les colonnes
//                     _buildServiceColumn(Icons.access_alarm, 'Service 6'),
//                     // Column(
//                     //   children: [
//                     //     Container(
//                     //       width: 120,
//                     //       height: 100,
//                     //       decoration: BoxDecoration(
//                     //           color: Colors.blueGrey,
//                     //           borderRadius: BorderRadius.circular(15)),
//                     //       child: Center(
//                     //           child: Column(
//                     //         mainAxisAlignment: MainAxisAlignment.center,
//                     //         children: [
//                     //           Icon(Icons.phone),
//                     //           SizedBox(
//                     //             height: 8,
//                     //           ),
//                     //           Text('Service 2',
//                     //               style: TextStyle(
//                     //                   color: Colors.black, fontSize: 14))
//                     //         ],
//                     //       )),
//                     //     ),
//                     //   ],
//                     // ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 15), // Espacement avant les détails
//               Row(
//                 children: [
//                   Icon(Icons.location_on, color: Colors.blue),
//                   SizedBox(width: 10),
//                   Expanded(
//                     child: Text(garage.address,
//                         style: TextStyle(color: Colors.black, fontSize: 16)),
//                   ),
//                 ],
//               ),
//               // Section des images supplémentaires
//               Text("Images",
//                   style: TextStyle(color: Colors.black, fontSize: 18)),
//               SizedBox(height: 15), // Espace avant la liste des images
//               Container(
//                 height: 120, // Hauteur pour la liste d'images
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: garage.images.length,
//                   itemBuilder: (context, index) {
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 6.0),
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(10),
//                         child: Image.network(
//                           garage.images[index].url,
//                           height: 120,
//                           width: 120,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               SizedBox(height: 30), // Espacement avant le bouton

//               // Bouton pour prendre rendez-vous
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // Logique de réservation ou appel
//                   },
//                   style: ElevatedButton.styleFrom(
//                     // primary: Colors.blue,
//                     padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: Text("Prendre Rendez-vous",
//                       style: TextStyle(fontSize: 18)),
//                 ),
//               ),
//               SizedBox(height: 30), // Espace en bas
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Méthode pour construire une colonne de service
//   Widget _buildServiceColumn(IconData icon, String title) {
//     return Container(
//       width: 120,
//       height: 100,
//       decoration: BoxDecoration(
//         color: const Color.fromARGB(255, 95, 141, 164),
//         borderRadius: BorderRadius.circular(15), // Bordure arrondie
//       ),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center, // Centrer verticalement
//           children: [
//             Icon(icon, color: Colors.black), // Icône
//             SizedBox(height: 8), // Espacement entre l'icône et le texte
//             Text(title,
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontSize: 14,
//                 )), // Texte centré
//           ],
//         ),
//       ),
//     );
//   }
// }

// child: Column(
//   children: [
//     // Image principale avec l'adresse du garage
//     Stack(
//       children: [
//         Image.network(
//           garage.images.isNotEmpty
//               ? garage.images[0].url
//               : 'https://via.placeholder.com/150',
//           height: 250,
//           width: double.infinity,
//           fit: BoxFit.cover,
//         ),
//         Positioned(
//           bottom: 10,
//           left: 10,
//           child: Container(
//             padding: EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: Colors.black.withOpacity(0.5),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Text(
//               garage.address,
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 16,
//               ),
//             ),
//           ),
//         ),
//       ],
//     ),
//     SizedBox(height: 20),

//     // Section principale avec nom et informations
//     Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             garage.name,
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: 10),

//           // Informations sur le listing agent
//           Row(
//             children: [
//               CircleAvatar(
//                 backgroundColor: Colors.grey.shade200,
//                 child: Icon(Icons.person, color: Colors.black),
//               ),
//               SizedBox(width: 10),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Michael Angelo",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                       )),
//                   Text("Partner"),
//                 ],
//               ),
//             ],
//           ),
//           SizedBox(height: 20),

//           // Informations du garage
//           Row(
//             children: [
//               Icon(Icons.phone, color: Colors.blue),
//               SizedBox(width: 10),
//               Text(garage.phone, style: TextStyle(fontSize: 16)),
//             ],
//           ),
//           SizedBox(height: 10),
//           Row(
//             children: [
//               Icon(Icons.build, color: Colors.blue),
//               SizedBox(width: 10),
//               Text("Spécialité: ${garage.speciality}",
//                   style: TextStyle(fontSize: 16)),
//             ],
//           ),
//           SizedBox(height: 10),

//           // Détails supplémentaires
//           Text(
//             "A propos du Garage",
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: 10),
//           Text(
//             garage.pays ?? "Aucune description disponible.",
//             style: TextStyle(fontSize: 16),
//           ),
//         ],
//       ),
//     ),
//     SizedBox(height: 20),

//     // Bouton pour prendre rendez-vous
//     Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//       child: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             // Logique de réservation ou appel
//           },
//           style: ElevatedButton.styleFrom(
//             padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//           child: Text("Prendre Rendez-vous",
//               style: TextStyle(fontSize: 18)),
//         ),
//       ),
//     ),
//     SizedBox(height: 30),
//   ],
// ),

// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class GarageDetailScreen extends StatelessWidget {
//   final Garage garage;

//   GarageDetailScreen({required this.garage});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // AppBar transparent
//       extendBodyBehindAppBar: true, // Permet à l'image d'aller sous l'AppBar
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, size: 15),
//           color: Colors.white,
//           style: ButtonStyle(
//             backgroundColor: MaterialStateProperty.all(Colors.blueAccent),
//           ), // Icône blanche
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Stack(
//               children: [
//                 // Image en haut
//                 Image.network(
//                   garage.images.isNotEmpty
//                       ? garage.images[0].url
//                       : 'https://via.placeholder.com/150',
//                   height: 300,
//                   width: double.infinity,
//                   opacity: AlwaysStoppedAnimation(.8),
//                   fit: BoxFit.cover,
//                 ),
//               ],
//             ),

//             // Informations du garage
//             Container(
//               margin: EdgeInsets.fromLTRB(10, 10, 10, 0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     garage.name,
//                     style: GoogleFonts.nunito(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.green),
//                   ),
//                   Text(
//                     garage.speciality,
//                     style: GoogleFonts.nunito(
//                         fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     garage.name,
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Row(
//                     children: [
//                       Icon(
//                         Icons.place,
//                         color: Colors.blue,
//                         size: 18,
//                       ),
//                       SizedBox(width: 10),
//                       Expanded(
//                         child: Text(
//                           garage.address,
//                           style: GoogleFonts.nunito(
//                             fontSize: 14,
//                             color: Colors.grey[600],
//                             fontWeight: FontWeight.w400,
//                           ),
//                           overflow: TextOverflow.visible,
//                         ),
//                       )
//                     ],
//                   ),
//                   // Informations sur le listing agent
//                   SizedBox(height: 10),

//                   SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         // SIRET
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           margin: const EdgeInsets.symmetric(horizontal: 8),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.2),
//                                 spreadRadius: 2,
//                                 blurRadius: 5,
//                                 offset: const Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             children: [
//                               Text(
//                                 'SIRET',
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               Text(
//                                 garage.siret,
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.grey[700],
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         // SIREN
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           margin: const EdgeInsets.symmetric(horizontal: 8),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.2),
//                                 spreadRadius: 2,
//                                 blurRadius: 5,
//                                 offset: const Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             children: [
//                               Text(
//                                 'SIREN',
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               Text(
//                                 garage.siren,
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.grey[700],
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         // NIF
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           margin: const EdgeInsets.symmetric(horizontal: 8),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.2),
//                                 spreadRadius: 2,
//                                 blurRadius: 5,
//                                 offset: const Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             children: [
//                               Text(
//                                 'NIF',
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               Text(
//                                 garage.nif,
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.grey[700],
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         // STAT
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           margin: const EdgeInsets.symmetric(horizontal: 8),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.2),
//                                 spreadRadius: 2,
//                                 blurRadius: 5,
//                                 offset: const Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             children: [
//                               Text(
//                                 'STAT',
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               Text(
//                                 garage.stat,
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.grey[700],
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         // ASSURANCE
//                         Container(
//                           padding: const EdgeInsets.all(10),
//                           margin: const EdgeInsets.symmetric(horizontal: 8),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.2),
//                                 spreadRadius: 2,
//                                 blurRadius: 5,
//                                 offset: const Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             children: [
//                               Text(
//                                 'ASSURANCE',
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               Text(
//                                 garage.insurance,
//                                 style: GoogleFonts.nunito(
//                                   color: Colors.grey[700],
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   SizedBox(height: 10),
//                   Text(
//                     "A Propos du résponsable",
//                     style: GoogleFonts.nunito(
//                         color: Colors.black,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 5),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: [
//                           CircleAvatar(
//                             backgroundColor: Colors.grey.shade200,
//                             child: Icon(
//                               Icons.person,
//                               color: Colors.black,
//                             ),
//                           ),
//                           SizedBox(width: 10),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(garage.responsibleName,
//                                   style: TextStyle(
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.bold,
//                                   )),
//                               Text("Partner"),
//                             ],
//                           ),
//                         ],
//                       ),
//                       Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           IconButton(
//                             icon: Icon(Icons.message, size: 15),
//                             color: Colors.white,
//                             style: ButtonStyle(
//                               backgroundColor:
//                                   MaterialStateProperty.all(Colors.blueAccent),
//                             ),
//                             onPressed: () {},
//                           ),
//                           IconButton(
//                             icon: Icon(Icons.call, size: 15),
//                             color: Colors.white,
//                             style: ButtonStyle(
//                               backgroundColor:
//                                   MaterialStateProperty.all(Colors.blueAccent),
//                             ),
//                             onPressed: () {},
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Text(
//                     "Description du Garage",
//                     style: GoogleFonts.nunito(
//                         color: Colors.black,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 5),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           garage.bio,
//                           style: GoogleFonts.nunito(
//                             fontSize: 14,
//                             color: Colors.grey[600],
//                             fontWeight: FontWeight.w400,
//                           ),
//                           overflow: TextOverflow.visible,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(
//                     height: 10,
//                   ),
//                   // Informations du garage

//                   SizedBox(height: 10),

//                   // Détails supplémentaires
//                   Text(
//                     "A propos du Garage",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     garage.pays ?? "Aucune description disponible.",
//                     style: TextStyle(fontSize: 16),
//                   ),
//                   SizedBox(
//                     height: 10,
//                   )
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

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
                      : 'https://via.placeholder.com/150',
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
                    garage.name,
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
                          garage.address,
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
                  _buildInfoCard("SIRET", garage.siret),
                  _buildInfoCard("SIREN", garage.siren),
                  _buildInfoCard("NIF", garage.nif),
                  _buildInfoCard("STAT", garage.stat),
                  _buildInfoCard("ASSURANCE", garage.insurance),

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
                    garage.bio,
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
              garage.responsibleName,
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
        _buildInfoRow("Spécialité du garage", garage.speciality),
        _buildInfoRow("Heures de fermeture", garage.closeHours),
        _buildInfoRow("Heures de fermeture", garage.closeHours),
        _buildInfoRow("Télephone", garage.phone),
        _buildInfoRow("Pays", garage.pays),
        _buildInfoRow("Langue parlée", garage.languages),
        _buildInfoRow("Technicien", garage.technician),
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
