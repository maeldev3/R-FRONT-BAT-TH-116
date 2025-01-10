import 'package:automoto/widgets/annonce/filtre/list_brand.dart';
import 'package:automoto/widgets/data/liste_type_vechicule.dart';
import 'package:flutter/material.dart';

Widget buildFilter({
  required String title,
  required Widget content,
  required IconData icon,
  required bool isSectionVisible,
  required Function() toggleVisibility,
  required String toggleText, // Nouveau paramètre pour le texte
}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    elevation: 2,
    margin: EdgeInsets.symmetric(vertical: 8.0),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.black),
              SizedBox(width: 8.0),
              Text(title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13.0,
                  )),
            ],
          ),
          SizedBox(height: 16.0),
          content,
          SizedBox(height: 16.0),
          // Afficher le texte passé en paramètre
          GestureDetector(
            onTap: toggleVisibility,
            child: Text(
              toggleText, // Utilisation du texte dynamique
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ],
      ),
    ),
  );
}
