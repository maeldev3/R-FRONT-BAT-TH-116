import 'package:flutter/material.dart';

class GarageSkeleton extends StatelessWidget {
  const GarageSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey[300], // Couleur de fond pour le skeleton
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.4),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Placeholder de l'image
            Container(
              height: 180,
              width: double.infinity,
              color: Colors.grey[400], // Couleur pour simuler l'image
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre placeholder
                  Container(
                    width: 180,
                    height: 20,
                    color: Colors.grey[400], // Couleur pour le titre
                  ),
                  SizedBox(height: 10),
                  // Sous-titre placeholder
                  Container(
                    width: 100,
                    height: 15,
                    color: Colors.grey[300], // Couleur pour le sous-titre
                  ),
                  SizedBox(height: 16),
                  // Informations placeholder
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 120,
                        height: 14,
                        color: Colors.grey[300], // Couleur pour les infos
                      ),
                      Container(
                        width: 80,
                        height: 14,
                        color: Colors.grey[300], // Couleur pour les infos
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Placeholder étoiles de notation
                  Row(
                    children: List.generate(
                      5,
                      (index) => Padding(
                        padding: const EdgeInsets.only(right: 4.0),
                        child: Icon(
                          Icons.star,
                          size: 18,
                          color: Colors.grey[300], // Couleur pour les étoiles
                        ),
                      ),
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
}
