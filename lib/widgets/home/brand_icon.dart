import 'package:flutter/material.dart';

import '../../config.dart';

class BrandIcon extends StatelessWidget {
  final String imageUrl;
  final String brandName;

  const BrandIcon({Key? key, required this.imageUrl, required this.brandName})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: 8.0), // Ajoute de l'espace à gauche et à droite
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[200],
            radius: 30,
            child: Image.network(imageUrl, height: 35, width: 35),
          ),
          SizedBox(height: 8),
          Text(brandName),
        ],
      ),
    );
  }
}
