import 'package:flutter/material.dart';
import '../../../models/vehicle.dart';
import '../../../screens/vehicule/VehicleDetailScreen.dart';
import '../../../config.dart';

class VehicleItem extends StatelessWidget {
  final Vehicle vehicle;

  const VehicleItem({Key? key, required this.vehicle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              vehicle.images.isNotEmpty
                  ? vehicle.images[0].url
                  : AppConfig.defaultvehicule,
              height: 120,
              width: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(AppConfig.defaultvehicule,
                    height: 100, width: 100);
              },
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vehicle.marque ?? 'Marque non spécifiée',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.flash_on, color: Colors.blue),
                    SizedBox(width: 8),
                    Text(vehicle.puissance ?? ''),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.yellow, size: 16),
                    SizedBox(width: 5),
                    Text('${vehicle.kilometrage ?? 0} km'),
                  ],
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            VehicleDetailScreen(vehicle: vehicle),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    minimumSize:
                        Size(90, 40), // Ajuste la largeur et la hauteur
                    padding: EdgeInsets.symmetric(
                        horizontal: 16), // Réduit les marges internes
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    mainAxisSize:
                        MainAxisSize.min, // S'adapte à la taille du contenu
                    children: [
                      // Icône cœur
                      Container(
                        width: 40, // Largeur
                        height: 16, // Hauteur
                        alignment: Alignment
                            .center, // Centre le texte dans le container
                        child: Text(
                          'Détail',
                          style: TextStyle(
                            fontSize: 12, // Taille du texte
                          ),
                        ),
                      )

                      // Icon(Icons.favorite, size: 20, color: Colors.white),
                    ],
                  ),
                )
              ],
            ),
          ),
          Icon(Icons.favorite_border),
        ],
      ),
    );
  }
}
