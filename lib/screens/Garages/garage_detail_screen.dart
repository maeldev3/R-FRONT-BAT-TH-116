// import 'package:automoto/config.dart';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:automoto/screens/Appointement/add_appointment_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class GarageDetailScreen extends StatelessWidget {
//   final Garage garage;

//   GarageDetailScreen({required this.garage});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, size: 20),
//           color: Colors.white,
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         actions: [
//           CircleAvatar(
//             backgroundColor: Colors.white, // Fond blanc
//             child: IconButton(
//               icon: Icon(Icons.favorite_border, color: Colors.red),
//               onPressed: () {},
//             ),
//           ),
//           SizedBox(
//             width: 5,
//           ),
//           CircleAvatar(
//             backgroundColor: Colors.white, // Fond blanc
//             child: IconButton(
//               icon: Icon(Icons.share, color: Colors.black),
//               onPressed: () {},
//             ),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Image de fond avec overlay
//             Stack(
//               children: [
//                 Image.network(
//                   garage.images.isNotEmpty
//                       ? garage.images[0].url
//                       : AppConfig.defaultGarages,
//                   height: 300,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//                 Container(
//                   height: 300,
//                   color: Colors.black.withOpacity(0.3),
//                 ),
//                 Positioned(
//                   bottom: 20,
//                   left: 20,
//                   child: Text(
//                     garage.name ?? "Aucun Nom de Garage",
//                     style: GoogleFonts.nunito(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             // Détails du garage
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         padding:
//                             EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: Colors.purple.shade100,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text(
//                           "Car Services",
//                           style: TextStyle(color: Colors.purple),
//                         ),
//                       ),
//                       Spacer(),
//                       Icon(Icons.star, color: Colors.orange),
//                       Text("4.8 (365 reviews)"),
//                     ],
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     garage.name ?? "Aucun Nom de Garage",
//                     style: GoogleFonts.nunito(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   SizedBox(height: 5),
//                   Text(
//                     garage.address ?? "Aucune Adresse",
//                     style: GoogleFonts.nunito(
//                       fontSize: 14,
//                       color: Colors.grey[700],
//                     ),
//                   ),
//                   SizedBox(
//                     height: 10,
//                   ),
//                   DefaultTabController(
//                     length: 4,
//                     child: Column(
//                       children: [
//                         TabBar(
//                           labelColor: Colors.blue,
//                           unselectedLabelColor: Colors.grey,
//                           indicatorColor: Colors.blue,
//                           tabs: [
//                             Tab(text: 'À propos'),
//                             Tab(text: 'Garages'),
//                             Tab(text: 'Avis'),
//                             Tab(text: 'Biographie'),
//                           ],
//                         ),
//                         Container(
//                           height: 200,
//                           child: TabBarView(children: [
//                             Padding(
//                               padding: const EdgeInsets.all(8.0),
//                               child: Column(
//                                 children: [
//                                   _buildInfoCard(
//                                       "SIRET", garage.siret ?? "SIRET"),
//                                   _buildInfoCard(
//                                       "SIREN", garage.siren ?? "SIREN"),
//                                   _buildInfoCard("NIF", garage.nif ?? "NIF"),
//                                   _buildInfoCard("STAT", garage.stat ?? "STAT"),
//                                   _buildInfoCard("ASSURANCE",
//                                       garage.insurance ?? "ASSURANCE"),
//                                 ],
//                               ),
//                             ),
//                             _buildAdditionalDetails(),
//                             ListView(
//                               children: [
//                                 ListTile(
//                                   leading: Icon(Icons.person),
//                                   title: Text('Marie Claire'),
//                                   subtitle: Text('Bon rapport qualité/prix.'),
//                                   trailing: Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       Icon(Icons.star,
//                                           color: Colors.orange, size: 20),
//                                       Icon(Icons.star,
//                                           color: Colors.orange, size: 20),
//                                       Icon(Icons.star,
//                                           color: Colors.orange, size: 20),
//                                       Icon(Icons.star_half,
//                                           color: Colors.orange, size: 20),
//                                       Icon(Icons.star_border, size: 20),
//                                     ],
//                                   ),
//                                 ),
//                                 // Ajoutez d'autres avis si nécessaire
//                               ],
//                             ),
//                             Column(
//                               children: [
//                                 Text(
//                                   "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
//                                   style: TextStyle(color: Colors.grey),
//                                 ),
//                                 TextButton(
//                                   onPressed: () {},
//                                   child: Text("Read more",
//                                       style: TextStyle(color: Colors.purple)),
//                                 ),
//                               ],
//                             )
//                           ]),
//                         )
//                       ],
//                     ),
//                   ),
//                   Divider(),
//                   SizedBox(height: 10),
//                   _buildResponsibleSection(context),
//                   SizedBox(height: 20),
//                   Center(
//                     child: ElevatedButton(
//                       onPressed: () async {
//                         await Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 AddAppointmentFromScreen(garageId: garage.id!),
//                           ),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blue,
//                         padding:
//                             EdgeInsets.symmetric(horizontal: 80, vertical: 15),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       child: Text(
//                         "Prendre Rendez-vous",
//                         style: GoogleFonts.nunito(
//                             color: Colors.white, fontSize: 14),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTabButton(String title, bool isSelected) {
//     return Column(
//       children: [
//         Text(
//           title,
//           style: TextStyle(
//             color: isSelected ? Colors.purple : Colors.grey,
//             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//         if (isSelected)
//           Container(
//             margin: EdgeInsets.only(top: 4),
//             height: 2,
//             width: 30,
//             color: Colors.purple,
//           ),
//       ],
//     );
//   }

//   Widget _buildInfoCard(String title, String value) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 8),
//       padding: EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             blurRadius: 10,
//             spreadRadius: 5,
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title,
//             style: GoogleFonts.nunito(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//           Text(
//             value,
//             style: GoogleFonts.nunito(
//               fontSize: 16,
//               fontWeight: FontWeight.w500,
//               color: Colors.grey[700],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildResponsibleSection(BuildContext context) {
//     return Row(
//       children: [
//         CircleAvatar(
//           backgroundColor: Colors.grey.shade200,
//           child: Icon(Icons.person, color: Colors.black),
//         ),
//         SizedBox(width: 10),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               garage.responsibleName ?? "Nom du Responsable",
//               style: GoogleFonts.nunito(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Text("Responsable", style: GoogleFonts.nunito(fontSize: 14)),
//           ],
//         ),
//         Spacer(),
//         IconButton(
//           icon: Icon(Icons.message),
//           color: Colors.purple,
//           onPressed: () {
//             // Action pour envoyer un message
//           },
//         ),
//         IconButton(
//           icon: Icon(Icons.call),
//           color: Colors.purple,
//           onPressed: () {
//             // Action pour appeler
//           },
//         ),
//       ],
//     );
//   }

//   Widget _buildAdditionalDetails() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildInfoRow(
//             "Spécialité du garage", garage.speciality ?? "Non spécifié"),
//         _buildInfoRow(
//             "Heures de fermeture", garage.closeHours ?? "Non spécifié"),
//         _buildInfoRow("Téléphone", garage.phone ?? "Non spécifié"),
//         _buildInfoRow("Pays", garage.pays ?? "Non spécifié"),
//         _buildInfoRow("Langue parlée", garage.languages ?? "Non spécifié"),
//         _buildInfoRow("Technicien", garage.technician ?? "Non spécifié"),
//       ],
//     );
//   }

//   Widget _buildInfoRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: GoogleFonts.nunito(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           Text(
//             value,
//             style: GoogleFonts.nunito(
//               fontSize: 16,
//               color: Colors.grey[600],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:automoto/config.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/screens/Appointement/add_appointment_screen.dart';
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
          icon: Icon(Icons.arrow_back, size: 20),
          color: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          CircleAvatar(
            backgroundColor: Colors.white, // Fond blanc
            child: IconButton(
              icon: Icon(Icons.favorite_border, color: Colors.red),
              onPressed: () {},
            ),
          ),
          SizedBox(width: 5),
          CircleAvatar(
            backgroundColor: Colors.white, // Fond blanc
            child: IconButton(
              icon: Icon(Icons.share, color: Colors.black),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                  Row(
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          garage.speciality ?? "Spécialité",
                          style: TextStyle(color: Colors.purple),
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.star, color: Colors.orange),
                      Text("4.8 (365 reviews)"),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    garage.name ?? "Aucun Nom de Garage",
                    style: GoogleFonts.nunito(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    garage.address ?? "Aucune Adresse",
                    style: GoogleFonts.nunito(
                      fontSize: 14,
                      color: Colors.grey[800],
                    ),
                  ),
                  SizedBox(height: 10),
                  DefaultTabController(
                    length: 5,
                    child: Column(
                      children: [
                        TabBar(
                          labelColor: Colors.blue,
                          unselectedLabelColor: Colors.grey,
                          indicatorColor: Colors.blue,
                          tabs: [
                            Tab(text: 'À propos'),
                            Tab(text: 'Information du Garages'),
                            Tab(text: 'Avis'),
                            Tab(text: 'Biographie'),
                          ],
                        ),
                        Container(
                          height: 200, // Hauteur fixe pour chaque onglet
                          child: TabBarView(
                            children: [
                              // Tab "À propos" avec défilement
                              SingleChildScrollView(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      _buildInfoCard(
                                          "SIRET", garage.siret ?? "SIRET"),
                                      _buildInfoCard(
                                          "SIREN", garage.siren ?? "SIREN"),
                                      _buildInfoCard(
                                          "NIF", garage.nif ?? "NIF"),
                                      _buildInfoCard(
                                          "STAT", garage.stat ?? "STAT"),
                                      _buildInfoCard("ASSURANCE",
                                          garage.insurance ?? "ASSURANCE"),
                                    ],
                                  ),
                                ),
                              ),
                              // Tab "Garages" avec défilement
                              SingleChildScrollView(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: _buildAdditionalDetails(),
                                ),
                              ),
                              // Tab "Avis" avec défilement
                              ListView(
                                children: [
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
                              // Tab "Biographie" avec défilement
                              SingleChildScrollView(
                                child: Column(
                                  children: [
                                    SizedBox(height: 10),
                                    Text(
                                      garage.bio ?? "Biographie",
                                      style: GoogleFonts.nunito(
                                        fontSize: 14,
                                        color: Colors.grey[800],
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {},
                                      child: Text(
                                        "Read more",
                                        style: TextStyle(color: Colors.purple),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(),
                  SizedBox(height: 10),
                  _buildResponsibleSection(context),
                  SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AddAppointmentFromScreen(garageId: garage.id!),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding:
                            EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        "Prendre Rendez-vous",
                        style: GoogleFonts.nunito(
                            color: Colors.white, fontSize: 14),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String title, bool isSelected) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.purple : Colors.grey,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        if (isSelected)
          Container(
            margin: EdgeInsets.only(top: 4),
            height: 2,
            width: 30,
            color: Colors.purple,
          ),
      ],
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
              garage.responsibleName ?? "Nom du Responsable",
              style: GoogleFonts.nunito(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text("Responsable", style: GoogleFonts.nunito(fontSize: 14)),
          ],
        ),
        Spacer(),
        IconButton(
          icon: Icon(Icons.message),
          color: Colors.purple,
          onPressed: () {
            // Action pour envoyer un message
          },
        ),
        IconButton(
          icon: Icon(Icons.call),
          color: Colors.purple,
          onPressed: () {
            // Action pour appeler
          },
        ),
      ],
    );
  }

  Widget _buildAdditionalDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInfoRow(
            "Spécialité du garage", garage.speciality ?? "Non spécifié"),
        _buildInfoRow(
            "Heures de fermeture", garage.closeHours ?? "Non spécifié"),
        _buildInfoRow("Téléphone", garage.phone ?? "Non spécifié"),
        _buildInfoRow("Pays", garage.pays ?? "Non spécifié"),
        _buildInfoRow("Langue parlée", garage.languages ?? "Non spécifié"),
        _buildInfoRow("Technicien", garage.technician ?? "Non spécifié"),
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
