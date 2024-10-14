import 'package:flutter/material.dart';

class BrandButton extends StatelessWidget {
  final String imageUrl;
  final String name;

  const BrandButton({Key? key, required this.imageUrl, required this.name})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // Action lors du clic sur une marque
      },
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[200],
            radius: 20,
            child: ClipOval(
              child: Image.network(
                imageUrl,
                height: 30,
                width: 30,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.error, size: 30);
                },
              ),
            ),
          ),
          SizedBox(width: 2),
          Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
