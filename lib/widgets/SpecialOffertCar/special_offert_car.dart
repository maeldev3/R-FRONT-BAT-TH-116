// import 'package:automoto/screens/annonce/list_annonce_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// class SpecialOfferScreen extends StatefulWidget {
//   @override
//   _SpecialOfferScreenState createState() => _SpecialOfferScreenState();
// }

// class _SpecialOfferScreenState extends State<SpecialOfferScreen> {
//   final PageController _pageController = PageController();

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(
//           height: 350,
//           child: Stack(
//             children: [
//               // PageView avec les cartes
//               PageView.builder(
//                 controller: _pageController,
//                 itemCount:
//                     3, // Changez ce nombre selon le nombre de cartes que vous avez
//                 itemBuilder: (context, index) {
//                   return SpecialOfferCard();
//                 },
//               ),
//               // Positionnement des points de pagination en bas de l'image
//               Positioned(
//                 bottom: 10, // Positionnement en bas
//                 left: 0,
//                 right: 0,
//                 child: Center(
//                   child: SmoothPageIndicator(
//                     controller: _pageController,
//                     count: 3, // Correspond au nombre de cartes
//                     effect: ScrollingDotsEffect(
//                       dotHeight: 8,
//                       dotWidth: 8,
//                       activeDotColor: Colors.orange,
//                       dotColor: Colors.grey,
//                       fixedCenter: true, // Maintient les points centrés
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class SpecialOfferCard extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//       child: Row(
//         children: [
//           Container(
//             width: 350,
//             height: 300,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16),
//               gradient: LinearGradient(
//                 colors: [Colors.black87, Colors.black54],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: Stack(
//               children: [
//                 // Image de fond avec une opacité réduite
//                 Positioned.fill(
//                   child: Opacity(
//                     opacity: 0.3,
//                     child: Image.network(
//                       'http://192.168.88.23:8000/storage/images/vehicles/default/default.jpg', // Remplacez par votre URL d'image
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Texte "Limited Time!"
//                       Container(
//                         padding:
//                             EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Text(
//                           "Durée limitée !",
//                           style: TextStyle(
//                             color: Colors.black,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 16),
//                       // Texte "Get Special Offer"
//                       Text(
//                         "Obtenir une offre spéciale",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       SizedBox(height: 8),
//                       // Texte "Up to 40%"
//                       RichText(
//                         text: TextSpan(
//                           children: [
//                             TextSpan(
//                               text: "Jusqu'à ",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 18,
//                               ),
//                             ),
//                             TextSpan(
//                               text: "40%",
//                               style: TextStyle(
//                                 color: Colors.orange,
//                                 fontSize: 36,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 8),
//                       // Texte de description
//                       Text(
//                         "Tous les services sont disponibles.",
//                         style: TextStyle(
//                           color: Colors.grey[300],
//                           fontSize: 12,
//                         ),
//                       ),
//                       Spacer(),
//                       // Bouton "Claim"
//                       // Align(
//                       //   alignment: Alignment.bottomRight,
//                       //   child: ElevatedButton(
//                       //     style: ElevatedButton.styleFrom(
//                       //       backgroundColor: Colors.orange,
//                       //       shape: RoundedRectangleBorder(
//                       //         borderRadius: BorderRadius.circular(20),
//                       //       ),
//                       //     ),
//                       //     onPressed: () async {
//                       //       await Navigator.push(
//                       //         context,
//                       //         MaterialPageRoute(
//                       //           builder: (context) => AnnonceListScreen(),
//                       //         ),
//                       //       );
//                       //     },
//                       //     child: Text("Voir les annonces"),
//                       //   ),
//                       // ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// class SpecialOfferScreen extends StatefulWidget {
//   @override
//   _SpecialOfferScreenState createState() => _SpecialOfferScreenState();
// }

// class _SpecialOfferScreenState extends State<SpecialOfferScreen> {
//   final PageController _pageController = PageController();

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     const int itemCount = 3; // Nombre d'éléments dans la PageView

//     return Column(
//       children: [
//         SizedBox(
//           height: 350,
//           child: Stack(
//             children: [
//               // PageView avec les cartes
//               PageView.builder(
//                 controller: _pageController,
//                 itemCount: itemCount,
//                 itemBuilder: (context, index) {
//                   return SpecialOfferCard(
//                     title: "Conseil Récent $index",
//                     description: "Découvrez cette offre récemment consultée..",
//                     indicateurDePrix: "40%",
//                     imageUrl:
//                         'http://192.168.88.23:8000/storage/images/vehicles/default/default.jpg', // Remplacez par votre URL
//                   );
//                 },
//               ),
//               // Points de pagination
//               Positioned(
//                 bottom: 10,
//                 left: 0,
//                 right: 0,
//                 child: Center(
//                   child: SmoothPageIndicator(
//                     controller: _pageController,
//                     count: itemCount,
//                     effect: ScrollingDotsEffect(
//                       dotHeight: 8,
//                       dotWidth: 8,
//                       activeDotColor: Colors.orange,
//                       dotColor: Colors.grey,
//                       fixedCenter: true,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class SpecialOfferCard extends StatelessWidget {
//   final String title;
//   final String description;
//   final String indicateurDePrix;
//   final String imageUrl;

//   const SpecialOfferCard({
//     required this.title,
//     required this.description,
//     required this.indicateurDePrix,
//     required this.imageUrl,
//   });

//   @override
//   Widget build(BuildContext context) {
//     const double cardWidth = 350;
//     const double cardHeight = 300;
//     const double textSize = 18;

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//       child: Row(
//         children: [
//           Container(
//             width: cardWidth,
//             height: cardHeight,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16),
//               gradient: LinearGradient(
//                 colors: [Colors.black87, Colors.black54],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: Stack(
//               children: [
//                 Positioned.fill(
//                   child: Opacity(
//                     opacity: 0.3,
//                     child: Image.network(
//                       imageUrl,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       _buildLimitedTimeBadge(),
//                       SizedBox(height: 16),
//                       _buildTitle(),
//                       SizedBox(height: 8),
//                       _buildPriceIndicator(),
//                       SizedBox(height: 8),
//                       _buildDescription(),
//                       SizedBox(height: 8), // Espace pour séparer
//                       _buildRecentlyViewedText(), // Texte ajouté
//                       Spacer(),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildLimitedTimeBadge() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Text(
//         "Durée limitée !",
//         style: TextStyle(
//           color: Colors.black,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }

//   Widget _buildTitle() {
//     return Text(
//       title,
//       style: TextStyle(
//         color: Colors.white,
//         fontSize: 24,
//         fontWeight: FontWeight.bold,
//       ),
//     );
//   }

//   Widget _buildPriceIndicator() {
//     return RichText(
//       text: TextSpan(
//         children: [
//           TextSpan(
//             text: "Jusqu'à ",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//             ),
//           ),
//           TextSpan(
//             text: indicateurDePrix,
//             style: TextStyle(
//               color: Colors.orange,
//               fontSize: 36,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDescription() {
//     return Text(
//       description,
//       style: TextStyle(
//         color: Colors.grey[300],
//         fontSize: 12,
//       ),
//     );
//   }

//   // Nouveau widget pour afficher le texte "Idée Annonce Consultée Récemment"
//   Widget _buildRecentlyViewedText() {
//     return Text(
//       "Idée Annonce Consultée Récemment", // Le texte que vous voulez ajouter
//       style: TextStyle(
//         color: Colors.orange,
//         fontSize: 14,
//         fontStyle: FontStyle.italic,
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:provider/provider.dart'; // Importer Provider
import 'package:automoto/models/annonce.dart'; // Importer votre modèle Annonce

class SpecialOfferScreen extends StatefulWidget {
  @override
  _SpecialOfferScreenState createState() => _SpecialOfferScreenState();
}

class _SpecialOfferScreenState extends State<SpecialOfferScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const int itemCount = 3; // Nombre d'éléments dans la PageView

    return Column(
      children: [
        SizedBox(
          height: 350,
          child: Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: itemCount,
                itemBuilder: (context, index) {
                  final annonce = Provider.of<Annonce>(
                      context); // Récupérer l'objet Annonce via Provider

                  String imageUrl = annonce?.vehicule?.imageUrl ??
                      'http://192.168.88.23:8000/storage/images/vehicles/default/default.jpg'; // Image par défaut si l'un est nul

                  return SpecialOfferCard(
                    title: "Conseil Récent $index",
                    description: "Découvrez cette offre récemment consultée.",
                    indicateurDePrix: annonce!.indicateur_de_prix ?? "",
                    imageUrl: imageUrl,
                  );
                },
              ),
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Center(
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    count: itemCount,
                    effect: ScrollingDotsEffect(
                      dotHeight: 8,
                      dotWidth: 8,
                      activeDotColor: Colors.orange,
                      dotColor: Colors.grey,
                      fixedCenter: true,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SpecialOfferCard extends StatelessWidget {
  final String title;
  final String description;
  final String indicateurDePrix;
  final String imageUrl;

  const SpecialOfferCard({
    required this.title,
    required this.description,
    required this.indicateurDePrix,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    const double cardWidth = 350;
    const double cardHeight = 300;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Container(
            width: cardWidth,
            height: cardHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [Colors.black87, Colors.black54],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.3,
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLimitedTimeBadge(),
                      SizedBox(height: 16),
                      _buildTitle(),
                      SizedBox(height: 8),
                      _buildPriceIndicator(),
                      SizedBox(height: 8),
                      _buildDescription(),
                      SizedBox(height: 8),
                      // _buildRecentlyViewedText(),
                      // Spacer(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLimitedTimeBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        "Annonce !",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      title,
      style: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildPriceIndicator() {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "Jusqu'à ",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
          TextSpan(
            text: indicateurDePrix,
            style: TextStyle(
              color: Colors.orange,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Container(
      padding: const EdgeInsets.all(8.0), // Ajoute un peu d'espace autour
      child: Text(
        description,
        style: TextStyle(
          color: Colors.grey[300],
          fontSize: 12,
        ),
        maxLines: 2, // Affiche au maximum 3 lignes
        overflow: TextOverflow.ellipsis, // Tronque avec "..." si nécessaire
      ),
    );
  }

  Widget _buildRecentlyViewedText() {
    return Text(
      "Idée Annonce Consultée Récemment", // Le texte que vous voulez ajouter
      style: TextStyle(
        color: Colors.orange,
        fontSize: 14,
        fontStyle: FontStyle.italic,
      ),
    );
  }
}
