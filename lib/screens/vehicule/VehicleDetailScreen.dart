import 'package:flutter/material.dart';
import '../../models/vehicle.dart';

class VehicleDetailScreen extends StatelessWidget {
  final Vehicle vehicle;

  const VehicleDetailScreen({Key? key, required this.vehicle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${vehicle.marque} ${vehicle.modele}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: <Widget>[
            AspectRatio(
              aspectRatio: 18.0 / 11.0,
              child: Image.network(
                vehicle.images.isNotEmpty
                    ? vehicle.images[0].url
                    : 'https://via.placeholder.com/150',
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16.0),
            Text(
              'Marque: ${vehicle.marque ?? 'Non spécifiée'}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8.0),
            Text(
              'Modèle: ${vehicle.modele ?? 'Non spécifié'}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8.0),
            Text(
              'Année: ${vehicle.annee ?? 'Non spécifiée'}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8.0),
            Text(
              'Kilométrage: ${vehicle.kilometrage ?? 'Non spécifié'}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8.0),
            Text(
              'Description: ${vehicle.description ?? 'Pas de description disponible'}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16.0),
            Divider(),
            const SizedBox(height: 16.0),
            Text(
              'Informations du client:',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8.0),
            if (vehicle.client != null) ...[
              Text(
                'Nom: ${vehicle.client!.name ?? 'Non spécifié'}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                'Adresse: ${vehicle.client!.address ?? 'Non spécifiée'}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                'Ville: ${vehicle.client!.ville ?? 'Non spécifiée'}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                'Téléphone: ${vehicle.client!.phone ?? 'Non spécifié'}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ] else
              Text(
                'Informations sur le client non disponibles.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
          ],
        ),
      ),
    );
  }
}
