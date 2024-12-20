import 'package:automoto/config.dart';
import 'package:automoto/models/automoto.dart';
import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/vehicle.dart';
import 'package:automoto/widgets/skeleton/flutter_skeleton_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper_view/flutter_swiper_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../models/annonce.dart';

class AnnonceDetailPage extends StatefulWidget {
  final Annonce annonce;
  final Client? client;
  final Vehicule? vehicle;
  final Garage? garage;

  AnnonceDetailPage({
    required this.annonce,
    required this.client,
    required this.vehicle,
    required this.garage,
  });

  @override
  _AnnonceDetailPageState createState() => _AnnonceDetailPageState();
}

class _AnnonceDetailPageState extends State<AnnonceDetailPage> {
  PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _loadData();
  }

  Future<void> _loadData() async {
    // Simulez un chargement de données asynchrone ici
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      _isLoading = false; // Données chargées
    });
  }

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
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        height: 300,
                        color: Colors.black.withOpacity(0.8),
                        child: PageView.builder(
                          controller: _pageController,
                          onPageChanged: (int index) {
                            setState(() {
                              _currentPage = index;
                            });
                          },
                          itemCount: widget.vehicle?.images.isNotEmpty == true
                              ? widget.vehicle!.images.length
                              : 1,
                          physics: BouncingScrollPhysics(),
                          itemBuilder: (context, index) {
                            // Get the image URL or use a default value if no images exist
                            String imageUrl =
                                widget.vehicle?.images.isNotEmpty == true
                                    ? widget.vehicle!.images[index].url
                                    : '';

                            // If the image URL is empty, return SkeletonLoader, otherwise load the image
                            if (imageUrl.isEmpty) {
                              return SkeletonLoader(); // Show skeleton if image URL is empty
                            } else {
                              return Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                  if (loadingProgress == null) {
                                    return child; // Image loaded, return the child
                                  }
                                  return Center(
                                    child:
                                        CircularProgressIndicator(), // Show loading spinner while loading
                                  );
                                },
                                errorBuilder: (context, error, stackTrace) {
                                  return SkeletonLoader(); // Show skeleton in case of an error
                                },
                              );
                            }
                          },
                        ),
                      ),
                      SizedBox(height: 8),
                      // Carousel indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          widget.vehicle?.images.isNotEmpty == true
                              ? widget.vehicle!.images.length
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
                    ],
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              widget.vehicle?.marque ?? "Aucun vehicule",
                              style: GoogleFonts.nunito(
                                  fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                            Spacer(),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                widget.garage != null
                                    ? 'Labelisé par: ${widget.garage!.name}'
                                    : "Aucun Garage",
                                style: GoogleFonts.nunito(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                                overflow: TextOverflow
                                    .ellipsis, // Ajout pour éviter le débordement du texte
                              ),
                            ),
                            SizedBox(width: 10),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber),
                            SizedBox(width: 5),
                            Text(
                              "5.0 (20 avis)",
                              style: GoogleFonts.nunito(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Spacer(),
                            Icon(Icons.location_on, color: Colors.blue),
                            SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                widget.client?.address ?? "Aucune adresse",
                                style: GoogleFonts.nunito(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                _infoTile(
                                  Icons.local_gas_station,
                                  "Type de Carburant",
                                  widget.vehicle?.typeCarburant ?? "Aucun Type",
                                ),
                                SizedBox(
                                    width: 16), // Espacement entre les tuiles
                                _infoTile(
                                  Icons.settings,
                                  "Boite de vitesse",
                                  widget.vehicle?.boite_de_vitesse ?? "Aucune",
                                ),
                                SizedBox(
                                    width: 16), // Espacement entre les tuiles
                                _infoTile(
                                  Icons.event_seat,
                                  "Nb de places",
                                  widget.vehicle?.nombreDePlace.toString() ??
                                      "Pas de places",
                                ),
                                // Ajoutez d'autres tuiles si nécessaire
                              ],
                            ),
                          ),
                        ),
                        Divider(height: 30, thickness: 1),
                        _additionalInfoTile("Consommation",
                            '${widget.vehicle?.consommation ?? 0} L/100 Km'),
                        _additionalInfoTile(
                            "Année", '${widget.vehicle?.annee ?? "0000"}'),
                        _additionalInfoTile("Kilométrage",
                            '${widget.vehicle?.kilometrage ?? "0 Km"} Km '),
                        _additionalInfoTile(
                            "Couleur", widget.vehicle?.couleur ?? "Aucun"),
                        _additionalInfoTile("Puissance",
                            '${widget.vehicle?.puissance ?? "0 Ch"} Ch'),
                        _additionalInfoTile("Nombres de portes",
                            '${widget.vehicle?.nombreDePlace} Places'),
                        _additionalInfoTile("Assurance", "ARO"),
                        _additionalInfoTile("Garantie",
                            '${widget.vehicle?.garantie ?? "Aucun"} mois'),
                        _additionalInfoTile("Capacité batterie",
                            '${widget.vehicle?.capacite_batterie ?? "1"} A'),
                        SizedBox(height: 20),
                        Center(
                          child: Column(
                            children: [
                              Text('${widget.annonce.price ?? 0.0} €',
                                  style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold)),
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

  // Widget _infoTile(IconData icon, String title, String subtitle) {
  //   return Column(
  //     children: [
  //       Icon(icon, size: 30),
  //       SizedBox(height: 5),
  //       Text(title,
  //           style: GoogleFonts.nunito(
  //               fontSize: 14,
  //               color: Colors.black,
  //               fontWeight: FontWeight.bold)),
  //       SizedBox(height: 2),
  //       Text(
  //         subtitle,
  //         style: GoogleFonts.nunito(fontSize: 14, color: Colors.grey[700]),
  //       ),
  //     ],
  //   );
  // }

  Widget _infoTile(IconData icon, String title, String subtitle) {
    return Container(
      margin: EdgeInsets.all(8.0),
      padding: EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 30, color: Colors.blue),
          SizedBox(height: 5),
          Text(
            title,
            style: GoogleFonts.nunito(
                fontSize: 14, color: Colors.black, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 2),
          Text(
            subtitle,
            style: GoogleFonts.nunito(fontSize: 14, color: Colors.grey[700]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _additionalInfoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: GoogleFonts.nunito(
                  fontSize: 16, fontWeight: FontWeight.w600)),
          Text(value,
              style: GoogleFonts.nunito(
                  fontSize: 16, fontWeight: FontWeight.w300)),
        ],
      ),
    );
  }
}
