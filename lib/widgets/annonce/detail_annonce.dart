import 'package:automoto/config.dart';
import 'package:automoto/models/automoto.dart';
import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/vehicle.dart';
import 'package:automoto/themes/code_couleur.dart';
import 'package:automoto/widgets/annonce/info_annonceSection.dart';
import 'package:automoto/widgets/annonce/map_user_annonce.dart';
import 'package:automoto/widgets/skeleton/flutter_skeleton_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper_view/flutter_swiper_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:latlong2/latlong.dart';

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
                        // Row(
                        //   children: [
                        //     Expanded(
                        //       child: Text(
                        //         widget.garage != null
                        //             ? 'Labelisé par: ${widget.garage!.name}'
                        //             : "Aucun Garage",
                        //         style: GoogleFonts.nunito(
                        //           fontSize: 16,
                        //           fontWeight: FontWeight.bold,
                        //           color: Colors.red,
                        //         ),
                        //         overflow: TextOverflow
                        //             .ellipsis, // Ajout pour éviter le débordement du texte
                        //       ),
                        //     ),
                        //     SizedBox(width: 10),
                        //   ],
                        // ),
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
                        // Padding(
                        //   padding: const EdgeInsets.symmetric(vertical: 10.0),
                        //   child: SingleChildScrollView(
                        //     scrollDirection: Axis.horizontal,
                        //     child: Row(
                        //       mainAxisAlignment: MainAxisAlignment.start,
                        //       children: [
                        //         _infoTile(
                        //           Icons.local_gas_station,
                        //           "Type de Carburant",
                        //           widget.vehicle?.typeCarburant ?? "Aucun Type",
                        //         ),
                        //         SizedBox(
                        //             width: 16), // Espacement entre les tuiles
                        //         _infoTile(
                        //           Icons.settings,
                        //           "Boite de vitesse",
                        //           widget.vehicle?.boite_de_vitesse ?? "Aucune",
                        //         ),
                        //         SizedBox(
                        //             width: 16), // Espacement entre les tuiles
                        //         _infoTile(
                        //           Icons.event_seat,
                        //           "Nb de places",
                        //           widget.vehicle?.nombreDePlace.toString() ??
                        //               "Pas de places",
                        //         ),
                        //         // Ajoutez d'autres tuiles si nécessaire
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Divider(height: 30, thickness: 1),
                            // Row(
                            //   children: [
                            //     Icon(Icons.history, color: Colors.black),
                            //     SizedBox(width: 5),
                            //     Text(
                            //       "Historique du véhicule",
                            //       style: GoogleFonts.nunito(
                            //         fontSize: 16,
                            //         fontWeight: FontWeight.w600,
                            //       ),
                            //     ),
                            //     Spacer(),
                            //   ],
                            // ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: _additionalInfoTile(
                                      Icons.add_road,
                                      "Kilométrage",
                                      '${widget.vehicle?.kilometrage ?? "0 Km"} Km'),
                                ),
                                Expanded(
                                  child: _additionalInfoTile(
                                      Icons.color_lens,
                                      "Couleur",
                                      widget.vehicle?.couleur_exterieur ??
                                          "Aucun"),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: _additionalInfoTile(
                                      Icons.electric_bolt,
                                      "Puissance",
                                      '${widget.vehicle?.puissance ?? "0 CH"} CH'),
                                ),
                                Expanded(
                                  child: _additionalInfoTile(
                                      Icons.settings,
                                      "Boite vitesse",
                                      widget.vehicle?.boite_de_vitesse ??
                                          "Aucun"),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: _additionalInfoTile(
                                      Icons.event_seat,
                                      "Nombre de place",
                                      '${widget.vehicle?.nombreDePlace ?? "0 Km"}'),
                                ),
                                Expanded(
                                  child: _additionalInfoTile(
                                      Icons.meeting_room,
                                      "Nombre de porte",
                                      widget.vehicle?.nombre_de_porte ??
                                          "Aucun"),
                                ),
                              ],
                            ),
                          ],
                        ),

                        // _additionalInfoTile(Icons.settings, "Consommation",
                        //     '${widget.vehicle?.consommation ?? 0} L/100 Km'),
                        // _additionalInfoTile(Icons.settings, "Année",
                        //     '${widget.vehicle?.annee ?? "0000"}'),
                        // _additionalInfoTile(Icons.settings, "Kilométrage",
                        //     '${widget.vehicle?.kilometrage ?? "0 Km"} Km '),
                        // _additionalInfoTile(Icons.settings, "Couleur",
                        //     widget.vehicle?.couleur ?? "Aucun"),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Divider(height: 30, thickness: 1),
                            Row(
                              children: [
                                Icon(Icons.car_rental, color: Colors.black),
                                SizedBox(width: 5),
                                Text(
                                  "Données élémentaires",
                                  style: GoogleFonts.nunito(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Spacer(),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            _additionalInformationVehicle("Carrosserie",
                                '${widget.vehicle?.carrosserie ?? ''}'),
                            _additionalInformationVehicle("État",
                                '${widget.vehicle?.etat_vehicule ?? ''}'),
                            _additionalInformationVehicle("Couleur",
                                '${widget.vehicle?.couleur_exterieur ?? ''} '),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Divider(height: 30, thickness: 1),
                            Row(
                              children: [
                                Icon(Icons.data_usage, color: Colors.black),
                                SizedBox(width: 5),
                                Text(
                                  "Historique du véhicule",
                                  style: GoogleFonts.nunito(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Spacer(),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            _additionalInformationVehicle("Consommation",
                                '${widget.vehicle?.consommation ?? 0}'),
                            _additionalInformationVehicle("Année du sortie",
                                '${widget.vehicle?.annee ?? ''}'),
                            _additionalInformationVehicle("Kilométrage",
                                '${widget.vehicle?.kilometrage ?? ''} Km'),
                          ],
                        ),
                        Column(
                          children: [
                            InfoAnnoncesection(
                              icon: Icons.data_array,
                              title: "Données techniques",
                              modalTitle: "Détails des données techniques",
                              modalContent: [
                                {
                                  "title": "Puissance",
                                  "value":
                                      '${widget.vehicle?.puissance ?? 0} CH (${widget.vehicle?.puissanceFiscale ?? 0} KW)'
                                },
                                {
                                  "title": "Transmission",
                                  "value":
                                      '${widget.vehicle?.transmission ?? ''}'
                                },
                                {
                                  "title": "Boite de vitesse",
                                  "value":
                                      '${widget.vehicle?.boite_de_vitesse ?? ''}'
                                },
                              ],
                            ),
                            InfoAnnoncesection(
                              icon: Icons.local_gas_station,
                              title: "Consommation en énérgies",
                              modalTitle: "Détails de consommation en énergies",
                              modalContent: [
                                {
                                  "title": "Carburant",
                                  "value":
                                      '${widget.vehicle?.typeCarburant ?? 0}'
                                },
                                {
                                  "title": "Émissions de CO₂",
                                  "value":
                                      '${widget.vehicle?.emissionCO2 ?? ''}'
                                },
                                {
                                  "title": "Crit'air",
                                  "value": '${widget.vehicle?.crit_airs ?? ''}'
                                },
                              ],
                            ),
                            InfoAnnoncesection(
                              icon: Icons.color_lens_rounded,
                              title: "Couleur et Garniture",
                              modalTitle: "Couleur et Garniture",
                              modalContent: [
                                {
                                  "title": "Couleur intérieur",
                                  "value": '${widget.vehicle?.couleur ?? 0}'
                                },
                                {
                                  "title": "Couleur éxterieur",
                                  "value":
                                      '${widget.vehicle?.couleur_exterieur ?? ''}'
                                },
                                {
                                  "title": "Type de peinture",
                                  "value":
                                      '${widget.vehicle?.type_peinture ?? ''}'
                                },
                                {
                                  "title": "Garniture",
                                  "value": '${widget.vehicle?.sellerie ?? ''}'
                                },
                              ],
                            ),
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(0)),
                                  ),
                                  builder: (BuildContext context) {
                                    return Container(
                                      padding: EdgeInsets.all(20),
                                      child: SingleChildScrollView(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize
                                              .min, // Ajuste la hauteur au contenu
                                          children: [
                                            // Header
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  "Déscription du véhicule",
                                                  style: GoogleFonts.nunito(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: Icon(Icons.close,
                                                      color: Colors.black),
                                                ),
                                              ],
                                            ),
                                            Divider(height: 20, thickness: 1),

                                            _additionalDescriptionVehicle(
                                                '${widget.vehicle?.description ?? "Pas de description"}'),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Divider(height: 30, thickness: 1),
                                  Row(
                                    children: [
                                      Icon(Icons.description,
                                          color: Colors.black),
                                      SizedBox(width: 5),
                                      Text(
                                        "Déscription du véhicule",
                                        style: GoogleFonts.nunito(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Spacer(),
                                      Icon(Icons.keyboard_arrow_right,
                                          color: Colors.black),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(0)),
                                  ),
                                  builder: (BuildContext context) {
                                    return Container(
                                      padding: EdgeInsets.all(20),
                                      child: SingleChildScrollView(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize
                                              .min, // Ajuste la hauteur au contenu
                                          children: [
                                            // Header
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  "Vendeur",
                                                  style: GoogleFonts.nunito(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: Icon(Icons.close,
                                                      color: Colors.black),
                                                ),
                                              ],
                                            ),
                                            Divider(height: 20, thickness: 1),

                                            _additionalSellerVehicle(
                                              '${widget.client?.name ?? "Aucun nom"}',
                                              '${widget.client?.address ?? "Aucun addresse"}',
                                              widget.client?.longitude ?? 0.0,
                                              widget.client?.latitude ?? 0.0,
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Divider(height: 30, thickness: 1),
                                  Row(
                                    children: [
                                      Icon(Icons.sell, color: Colors.black),
                                      SizedBox(width: 5),
                                      Text(
                                        "Vendeur",
                                        style: GoogleFonts.nunito(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(
                                          width:
                                              10), // Espacement entre le titre et le badge
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: Colors.blue
                                              .shade100, // Couleur de fond du badge
                                          borderRadius: BorderRadius.circular(
                                              15), // Coins arrondis
                                          border: Border.all(
                                              color: Colors.blue,
                                              width: 1), // Bordure du badge
                                        ),
                                        child: Text(
                                          '${widget.annonce.vendeur ?? 'Inconnu'}', // Nom du vendeur
                                          style: GoogleFonts.nunito(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.blue
                                                .shade800, // Couleur du texte
                                          ),
                                        ),
                                      ),
                                      Spacer(),
                                      Icon(Icons.keyboard_arrow_right,
                                          color: Colors.black),
                                    ],
                                  ),
                                  SizedBox(height: 100),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      floatingActionButton: Stack(
        children: [
          // Positionnement du premier bouton (gauche)
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10.0, left: 30.0),
              child: SizedBox(
                height: 50.0,
                width: 175.0,
                child: FloatingActionButton.extended(
                  onPressed: () {},
                  label: Text(
                    "Appeler",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  icon: const Icon(Icons.phone, size: 24),
                  backgroundColor: CodeCouleur.lightTheme.primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
          ),

          // Positionnement du deuxième bouton (droit)
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10.0, right: 0.0),
              child: SizedBox(
                height: 50.0,
                width: 175.0,
                child: FloatingActionButton.extended(
                  onPressed: () {
                    showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(0)),
                        ),
                        builder: (BuildContext context) {
                          return Container(
                            padding: EdgeInsets.all(20),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Envoyer un message a ce vendeur",
                                        style: GoogleFonts.nunito(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          );
                        });
                  },
                  label: Text(
                    "Message", // Changez le texte du bouton
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  icon: const Icon(Icons.message, size: 24), // Adaptez l'icône
                  backgroundColor: CodeCouleur.lightTheme
                      .primaryColor, // Couleur différente pour distinction
                  foregroundColor: Colors.white,
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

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

  Widget _additionalInformationVehicle(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: GoogleFonts.nunito(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700)),
          Text(value,
              style: GoogleFonts.nunito(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _additionalDescriptionVehicle(String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        value,
        style: GoogleFonts.nunito(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.grey.shade700,
          height: 1.5, // Ajout d'espacement entre les lignes
        ),
        textAlign: TextAlign
            .justify, // Alignement propre pour les longues descriptions
        overflow: TextOverflow.visible, // Le texte s'affichera entièrement
      ),
    );
  }

  Widget _additionalSellerVehicle(
      String name, String address, double latitude, double longitude) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start, // Aligner les textes à gauche
        children: [
          Text(
            name,
            style: GoogleFonts.nunito(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black87),
          ),
          Text(
            "Vendeur sur AutoMoto depuis 20-12-2024",
            style: GoogleFonts.nunito(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
          const Divider(height: 30, thickness: 1),
          Text(
            "Adresse",
            style: GoogleFonts.nunito(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.black87),
          ),
          Text(
            address,
            style: GoogleFonts.nunito(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.maxFinite,
            height: 300, // Hauteur de la carte
            child: MapUserAnnonce(
              latitude: latitude,
              longitude: longitude,
            ),
          ),
          const SizedBox(height: 20),
          Text("data")
        ],
      ),
    );
  }

  Widget _additionalInfoTile(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icône avec un fond circulaire
          CircleAvatar(
            radius: 15,
            backgroundColor: Colors.blue.shade100,
            child: Icon(icon, size: 15, color: Colors.blue),
          ),
          const SizedBox(width: 10), // Espacement entre l'icône et le texte
          // Texte principal
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
