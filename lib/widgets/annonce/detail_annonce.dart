// import 'package:flutter/material.dart';
// import '../../models/annonce.dart';
// import 'package:intl/intl.dart';

// class AnnonceDetailPage extends StatelessWidget {
//   final Annonce annonce;

//   AnnonceDetailPage({required this.annonce});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(annonce.title ?? 'Détails de l\'Annonce'),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildImage(context), // Passer le contexte ici
//               SizedBox(height: 16),
//               _buildTitle(),
//               SizedBox(height: 8),
//               _buildDescription(),
//               SizedBox(height: 8),
//               _buildPublicationDate(),
//               SizedBox(height: 16),
//               // _buildActions(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildImage(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         // Afficher l'image dans un dialog
//         showDialog(
//           context: context,
//           builder: (context) {
//             return Dialog(
//               child: Container(
//                 // Vous pouvez ajuster la taille ici
//                 height: 400,
//                 width: double.infinity,
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.network(
//                     annonce.imageUrl != null && annonce.imageUrl!.isNotEmpty
//                         ? annonce.imageUrl!
//                         : 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(8),
//         child: Image.network(
//           annonce.imageUrl != null && annonce.imageUrl!.isNotEmpty
//               ? annonce.imageUrl!
//               : 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0', // Fallback image URL
//           height: 300,
//           width: double.infinity,
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }

//   Widget _buildTitle() {
//     return Text(
//       annonce.title ?? 'No Title',
//       style: TextStyle(
//         fontSize: 24,
//         fontWeight: FontWeight.bold,
//         color: Colors.blueAccent,
//       ),
//     );
//   }

//   Widget _buildDescription() {
//     return Text(
//       annonce.description ?? 'No Description',
//       style: TextStyle(fontSize: 16),
//     );
//   }

//   Widget _buildPublicationDate() {
//     return Text(
//       'Publié le : ${annonce.datePublication != null ? DateFormat.yMMMd().format(annonce.datePublication!) : 'Date inconnue'}',
//       style: TextStyle(fontSize: 12, color: Colors.grey),
//     );
//   }

//   Widget _buildActions() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         ElevatedButton.icon(
//           onPressed: () {
//             // Logique pour aimer l'annonce
//           },
//           icon: Icon(Icons.thumb_up),
//           label: Text('J\'aime'),
//         ),
//         ElevatedButton.icon(
//           onPressed: () {
//             // Logique pour commenter l'annonce
//           },
//           icon: Icon(Icons.comment),
//           label: Text('Commenter'),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_swiper_view/flutter_swiper_view.dart';
// import 'package:intl/intl.dart';

// import '../../models/annonce.dart';

// class AnnonceDetailPage extends StatelessWidget {
//   final Annonce annonce;
//   final List<String> carImages = [
//     'assets/car1.jpg', // Remplacez par les chemins de vos images
//     'assets/car2.jpg',
//     'assets/car3.jpg',
//   ];

//   AnnonceDetailPage({required this.annonce});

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
//           SizedBox(width: 5),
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
//             Stack(
//               children: [
//                 Image.network(annonce.title),
//                 Container(
//                   height: 300,
//                   color: Colors.black.withOpacity(0.3),
//                 ),
//               ],
//             ),
//             // Swiper d'images
//             // SizedBox(
//             //   height: 250,
//             //   child: Swiper(
//             //     itemCount: carImages.length,
//             //     itemBuilder: (BuildContext context, int index) {
//             //       return Image.asset(
//             //         carImages[index],
//             //         fit: BoxFit.cover,
//             //       );
//             //     },
//             //     autoplay: true, // Défiler automatiquement les images
//             //     pagination: SwiperPagination(),
//             //   ),
//             // ),
//             SizedBox(height: 10),
//             // Détails de la voiture
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "BMW 5 Series 2023",
//                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 10),
//                   Row(
//                     children: [
//                       Icon(Icons.star, color: Colors.amber),
//                       SizedBox(width: 5),
//                       Text("5.0 (20 avis)"),
//                       Spacer(),
//                       Icon(Icons.location_on),
//                       Text("Londres, Royaume-Uni"),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   // Informations principales
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _infoTile(
//                           Icons.local_gas_station, "Essence", "Carburant"),
//                       _infoTile(Icons.settings, "Automatique", "Transmission"),
//                       _infoTile(Icons.event_seat, "5 Places", "Capacité"),
//                     ],
//                   ),
//                   Divider(height: 30, thickness: 1),
//                   // Informations supplémentaires
//                   _additionalInfoTile("Consommation", "10-12 L/100km"),
//                   _additionalInfoTile("Kilométrage", "15,000 km"),
//                   _additionalInfoTile("Couleur", "Gris Métallique"),
//                   _additionalInfoTile("Assurance", "Incluse"),
//                   _additionalInfoTile("GPS", "Inclus"),
//                   SizedBox(height: 20),
//                   // Bouton de réservation
//                   Center(
//                     child: Column(
//                       children: [
//                         Text("\$1450",
//                             style: TextStyle(
//                                 fontSize: 24, fontWeight: FontWeight.bold)),
//                         SizedBox(height: 10),
//                         ElevatedButton(
//                           onPressed: () {},
//                           child: Text("Réserver maintenant"),
//                           style: ElevatedButton.styleFrom(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 40, vertical: 15),
//                             textStyle: TextStyle(fontSize: 16),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _infoTile(IconData icon, String title, String subtitle) {
//     return Column(
//       children: [
//         Icon(icon, size: 30),
//         SizedBox(height: 5),
//         Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//         SizedBox(height: 2),
//         Text(subtitle),
//       ],
//     );
//   }

//   Widget _additionalInfoTile(String title, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title,
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//           Text(value, style: TextStyle(fontSize: 16)),
//         ],
//       ),
//     );
//   }
// }

import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/vehicle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper_view/flutter_swiper_view.dart';
import 'package:intl/intl.dart';

import '../../models/annonce.dart';

class AnnonceDetailPage extends StatefulWidget {
  final Annonce annonce;
  final Client? client;
  final Vehicle? vehicle;

  AnnonceDetailPage(
      {required this.annonce, required this.client, required this.vehicle});

  @override
  _AnnonceDetailPageState createState() => _AnnonceDetailPageState();
}

class _AnnonceDetailPageState extends State<AnnonceDetailPage> {
  final List<String> carImages = [
    'assets/car1.jpg', // Remplacez par les chemins de vos images
    'assets/car2.jpg',
    'assets/car3.jpg',
  ];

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
            backgroundColor: Colors.white,
            child: IconButton(
              icon: Icon(Icons.favorite_border, color: Colors.red),
              onPressed: () {},
            ),
          ),
          SizedBox(width: 5),
          CircleAvatar(
            backgroundColor: Colors.white,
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
                Image.network(widget.annonce.title),
                Container(
                  height: 300,
                  color: Colors.black.withOpacity(0.3),
                ),
              ],
            ),
            // Swiper d'images
            // SizedBox(
            //   height: 250,
            //   child: Swiper(
            //     itemCount: carImages.length,
            //     itemBuilder: (BuildContext context, int index) {
            //       return Image.asset(
            //         carImages[index],
            //         fit: BoxFit.cover,
            //       );
            //     },
            //     autoplay: true,
            //     pagination: SwiperPagination(),
            //   ),
            // ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.vehicle?.marque ?? "Aucun vehicule",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber),
                      SizedBox(width: 5),
                      Text("5.0 (20 avis)"),
                      Spacer(),
                      Icon(Icons.location_on),
                      Text(widget.client?.address ?? "Aucun addresse"),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _infoTile(Icons.local_gas_station, "Essence",
                          widget.vehicle?.typeCarburant ?? "Aucun Type"),
                      _infoTile(Icons.settings, "Automatique", "Transmission"),
                      _infoTile(Icons.event_seat, "5 Places", "Capacité"),
                    ],
                  ),
                  Divider(height: 30, thickness: 1),
                  _additionalInfoTile("Consommation", "10-12 L/100km"),
                  _additionalInfoTile("Kilométrage", "15,000 km"),
                  _additionalInfoTile("Couleur", "Gris Métallique"),
                  _additionalInfoTile("Assurance", "Incluse"),
                  _additionalInfoTile("GPS", "Inclus"),
                  SizedBox(height: 20),
                  Center(
                    child: Column(
                      children: [
                        Text("\$1450",
                            style: TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {},
                          child: Text("Réserver maintenant"),
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                                horizontal: 40, vertical: 15),
                            textStyle: TextStyle(fontSize: 16),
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
    );
  }

  Widget _infoTile(IconData icon, String title, String subtitle) {
    return Column(
      children: [
        Icon(icon, size: 30),
        SizedBox(height: 5),
        Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 2),
        Text(subtitle),
      ],
    );
  }

  Widget _additionalInfoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          Text(value, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
