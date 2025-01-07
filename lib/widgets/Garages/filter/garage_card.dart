import 'package:flutter/material.dart';
import 'package:automoto/models/garage/garages_model.dart';

class GarageCard extends StatelessWidget {
  final Garage garage;

  const GarageCard({
    Key? key,
    required this.garage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(garage.name ?? 'Nom non disponible'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ville: ${garage.ville ?? 'N/A'}'),
            Text('Adresse: ${garage.address ?? 'N/A'}'),
            Text('Téléphone: ${garage.phone ?? 'N/A'}'),
            Text('Email: ${garage.email ?? 'N/A'}'),
            Text('SIRET: ${garage.siret ?? 'N/A'}'),
          ],
        ),
      ),
    );
  }
}
