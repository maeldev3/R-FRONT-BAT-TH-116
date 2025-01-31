import 'package:automoto/widgets/annonce/map_user_annonce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:latlong2/latlong.dart';

class InfoVendeurAnnonce extends StatelessWidget {
  final String vendeur;
  final String name;
  final String adresse;
  final IconData icon;
  final String title;
  final String modalTitle;
  final double? longitude;
  final double? latitude;

  const InfoVendeurAnnonce({
    Key? key,
    required this.vendeur,
    required this.icon,
    required this.title,
    required this.adresse,
    required this.name,
    required this.modalTitle,
    required this.longitude,
    required this.latitude,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
          ),
          builder: (BuildContext context) {
            return Container(
              padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize:
                      MainAxisSize.min, // Ajuste la hauteur au contenu
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          modalTitle,
                          style: GoogleFonts.nunito(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.close, color: Colors.black),
                        ),
                      ],
                    ),
                    Divider(height: 20, thickness: 1),

                    _additionalSellerVehicle(
                      name,
                      adresse,
                      longitude,
                      latitude,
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
              Icon(icon, color: Colors.black),
              SizedBox(width: 5),
              Text(
                title,
                style: GoogleFonts.nunito(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100, // Couleur de fond du badge
                  borderRadius: BorderRadius.circular(15), // Coins arrondis
                  border: Border.all(color: Colors.blue, width: 1),
                ),
                child: Text(
                  vendeur, // Nom du vendeur
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue.shade800,
                  ),
                ),
              ),
              Spacer(),
              Icon(Icons.keyboard_arrow_right, color: Colors.black),
            ],
          ),
          SizedBox(height: 100),
        ],
      ),
    );
  }
}

Widget _additionalSellerVehicle(
    String name, String address, double? latitude, double? longitude) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Column(
      crossAxisAlignment:
          CrossAxisAlignment.start, // Aligner les textes à gauche
      children: [
        Text(
          name,
          style: GoogleFonts.nunito(
              fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black87),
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
              fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black87),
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
            latitude: latitude ?? 0.0,
            longitude: longitude ?? 0.0,
          ),
        ),
        const SizedBox(height: 20),
        Text("data")
      ],
    ),
  );
}
