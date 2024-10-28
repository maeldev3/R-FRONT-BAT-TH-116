import 'package:flutter/material.dart';

class GarageActionCard extends StatelessWidget {
  const GarageActionCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categories Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Spécialité garages',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[800],
                ),
              ),
              // Uncomment if you want a button to see all
              // TextButton(onPressed: () {}, child: Text('Voir Tout', style: TextStyle(color: Colors.blue))),
            ],
          ),
          SizedBox(height: 10),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                SizedBox(width: 20),
                categoryIcon(Icons.directions_car, 'Réparation Auto',
                    Colors.red.shade100, Colors.red),
                SizedBox(width: 20),
                categoryIcon(Icons.motorcycle, 'Réparation Moto',
                    Colors.green.shade100, Colors.green),
                SizedBox(width: 20),
                categoryIcon(Icons.electric_car, 'Systèmes Électriques',
                    Colors.orange.shade100, Colors.orange),
                SizedBox(width: 20),
                categoryIcon(Icons.tune, 'Performance', Colors.purple.shade100,
                    Colors.purple),
                SizedBox(width: 20),
                categoryIcon(Icons.directions_car, 'Services de Pneus',
                    Colors.yellow.shade100, Colors.yellow),
              ],
            ),
          ),

          SizedBox(height: 20),

          // Popular Services Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Garages',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[800],
                ),
              ),
              TextButton(
                  onPressed: () {},
                  child:
                      Text('Voir Tout', style: TextStyle(color: Colors.blue))),
            ],
          ),
          SizedBox(height: 10),

          SizedBox(
            height: 250,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                serviceCard(
                  'Changement d\'huile',
                  'Mécanicien John',
                  50,
                  4.8,
                  'Meilleure Vente',
                  'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
                ),
                serviceCard(
                  'Remplacement de Freins',
                  'Mécanicien Mike',
                  120,
                  4.9,
                  'Recommandé',
                  'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget categoryIcon(
      IconData icon, String label, Color bgColor, Color iconColor) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: bgColor,
          child: Icon(icon, size: 30, color: iconColor),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget serviceCard(String title, String mechanic, double price, double rating,
      String tag, String imageUrl) {
    return Container(
      width: 200,
      margin: EdgeInsets.symmetric(horizontal: 8),
      child: Card(
        elevation: 4, // Adding elevation for shadow effect
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Service Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 8),

              // Service Information
              Text(
                title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4),
              Text(
                mechanic,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              SizedBox(height: 8),

              // Rating and Price
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 18),
                      SizedBox(width: 2),
                      Text('$rating', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '\$$price',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4),

              // Tag
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.yellow.shade700,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  tag,
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
