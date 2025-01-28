import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InfoDescriptionSlogan extends StatelessWidget {
  final String presentation;
  final String title;
  final String modalTitle;
  final String modalContent;

  const InfoDescriptionSlogan({
    Key? key,
    required this.presentation,
    required this.title,
    required this.modalTitle,
    required this.modalContent,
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

                    _additionalDescriptionVehicle(modalContent),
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
          Text(
            presentation,
            style: GoogleFonts.nunito(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 10),
          Text(title),
          // Container(
          //   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          //   decoration: BoxDecoration(
          //     color: Colors.blue.shade100, // Couleur de fond du badge
          //     borderRadius: BorderRadius.circular(15), // Coins arrondis
          //     border: Border.all(color: Colors.blue, width: 1),
          //   ),
          //   child: Text(
          //     title, // Nom du vendeur
          //     style: GoogleFonts.nunito(
          //       fontSize: 14,
          //       fontWeight: FontWeight.w600,
          //       color: Colors.blue.shade800,
          //     ),
          //   ),
          // ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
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
      textAlign:
          TextAlign.justify, // Alignement propre pour les longues descriptions
      overflow: TextOverflow.visible, // Le texte s'affichera entièrement
    ),
  );
}
