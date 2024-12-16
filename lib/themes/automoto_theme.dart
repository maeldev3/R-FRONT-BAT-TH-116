import 'package:flutter/material.dart';

class AutomotoTheme {
  // Tailles de police ajustées pour un style plus professionnel et mobile-friendly
  static const double titleFontSize = 16; // Réduit de 18 à 16
  static const double subtitleFontSize = 12; // Réduit de 14 à 12
  static const double priceFontSize = 18; // Réduit de 20 à 18
  static const double footerFontSize = 10; // Réduit à 10 pour un style discret

  // Styles avec les nouvelles tailles de police
  static const titleStyle = TextStyle(
    fontSize: titleFontSize,
    fontWeight: FontWeight.w600, // Moins épais pour un style professionnel
    letterSpacing: 0.4, // Réduction légère de l'espacement
  );

  static final subtitleStyle = TextStyle(
    fontSize: subtitleFontSize,
    color: Colors.grey[600], // Couleur plus douce
  );

  static const priceStyle = TextStyle(
    fontSize: priceFontSize,
    fontWeight: FontWeight.bold,
    color: Colors.black87, // Teinte légèrement plus douce que pur noir
  );

  static const footerTextStyle = TextStyle(
    fontSize: footerFontSize,
    fontWeight: FontWeight.w500, // Légèrement plus fin
    color: Colors.black54, // Couleur discrète pour le footer
  );
}
