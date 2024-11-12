import 'package:flutter/material.dart';

class SkeletonLoader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: double.infinity,
        height: 300,
        color: Colors.grey[300], // Couleur de fond pour le skeleton
        child: Center(
          child: Icon(
            Icons.image, // Icône d'image par défaut
            size: 50,
            color: Colors.grey[500],
          ),
        ),
      ),
    );
  }
}
