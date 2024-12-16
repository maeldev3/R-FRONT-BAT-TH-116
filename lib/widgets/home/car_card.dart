import 'package:flutter/material.dart';
import '../../config.dart';

class CarCard extends StatelessWidget {
  const CarCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  AppConfig.defaultvehicule,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Icon(Icons.favorite, color: Colors.red),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Hyundai Verna',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$25.00/hr',
                  style: TextStyle(fontSize: 16, color: Colors.blue),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal, // Défilement horizontal
                    child: Row(
                      children: [
                        Icon(Icons.settings, size: 16),
                        SizedBox(width: 4),
                        Text('Manuelle'),
                        SizedBox(width: 16),
                        Icon(Icons.local_gas_station, size: 16),
                        SizedBox(width: 4),
                        Text('Essence'),
                        SizedBox(width: 16),
                        Icon(Icons.airline_seat_recline_extra, size: 16),
                        SizedBox(width: 4),
                        Text('5 places'),
                        SizedBox(width: 16),
                        // Ajoutez d'autres éléments si nécessaire
                      ],
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
