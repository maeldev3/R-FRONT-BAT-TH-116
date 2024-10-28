import 'package:flutter/material.dart';

class SkeletonLoading extends StatelessWidget {
  const SkeletonLoading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade300, // Couleur de fond du squelette
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 150,
            height: 120,
            color: Colors.grey.shade400, // Couleur de l'image du squelette
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 20,
                  color: Colors.grey.shade400, // Couleur du texte du squelette
                ),
                SizedBox(height: 5),
                Container(
                  width: 80,
                  height: 16,
                  color: Colors.grey.shade400,
                ),
                SizedBox(height: 5),
                Container(
                  width: 120,
                  height: 16,
                  color: Colors.grey.shade400,
                ),
                SizedBox(height: 10),
                Container(
                  width: 70,
                  height: 30,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
