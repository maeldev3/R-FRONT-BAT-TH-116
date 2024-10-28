import 'package:flutter/material.dart';

class BrandSkeleton extends StatelessWidget {
  const BrandSkeleton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[200],
            radius: 30,
            child: Container(
              color: Colors.grey[400], // Couleur de fond du squelette
              height: 35,
              width: 35,
            ),
          ),
          SizedBox(height: 8),
          Container(
            width: 50,
            height: 10,
            color: Colors.grey[400], // Couleur de fond pour le texte
          ),
        ],
      ),
    );
  }
}
