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







// import 'package:flutter/material.dart';
// import '../../models/vehicle.dart';

// class VehicleDetailScreen extends StatelessWidget {
//   final Vehicle vehicle;

//   const VehicleDetailScreen({Key? key, required this.vehicle})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(vehicle.marque ?? 'Véhicule'),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         iconTheme: IconThemeData(color: Colors.black),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             // Image du véhicule et carousel
//             SizedBox(
//               height: 250,
//               child: Stack(
//                 children: [
//                   Center(
//                     child: Image.network(
//                       vehicle.imageUrl ??
//                           'assets/images/car.jpg', // Image par défaut
//                     ),
//                   ),
//                   Positioned(
//                     left: 10,
//                     child: Column(
//                       children: vehicle.images.map((image) {
//                         return GestureDetector(
//                           onTap: () {
//                             // Gérer le clic sur l'image
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 8.0),
//                             child: Image.network(
//                               image.url,
//                               width: 50,
//                               height: 50,
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),

//             // Section des spécifications
//             Text(
//               'Spécifications',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 10),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildSpecCard('Type de moteur', vehicle.moteur ?? 'N/A'),
//                 _buildSpecCard('Transmission', vehicle.puissance ?? 'N/A'),
//                 _buildSpecCard('Puissance', '${vehicle.puissance ?? 'N/A'} hp'),
//                 _buildSpecCard('Couleur', vehicle.marque ?? 'N/A'),
//               ],
//             ),
//             SizedBox(height: 20),

//             // Informations sur le locataire
//             ListTile(
//               leading: CircleAvatar(
//                 backgroundImage: NetworkImage(vehicle.client?.name ??
//                     'assets/images/default_profile.png'), // Image par défaut
//               ),
//               title: Text(vehicle.client?.name ?? 'Locataire inconnu'),
//               subtitle: Text('Locataire de voiture'),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   IconButton(
//                     icon: Icon(Icons.phone),
//                     onPressed: () {
//                       // Gérer l'appel
//                     },
//                   ),
//                   IconButton(
//                     icon: Icon(Icons.message),
//                     onPressed: () {
//                       // Gérer le message
//                     },
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),

//             // Section de localisation
//             Row(
//               children: [
//                 Icon(Icons.location_pin),
//                 SizedBox(width: 8),
//                 Expanded(
//                   child: Text(
//                     vehicle.client?.address ?? 'Adresse non fournie',
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 20),

//             // Période de contrat et prix de location
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 DropdownButton<String>(
//                   value: '2 semaines',
//                   onChanged: (value) {
//                     // Gérer le changement de période de contrat
//                   },
//                   items: ['1 semaine', '2 semaines', '1 mois']
//                       .map((String period) {
//                     return DropdownMenuItem<String>(
//                       value: period,
//                       child: Text(period),
//                     );
//                   }).toList(),
//                 ),
//                 ElevatedButton(
//                   onPressed: () {
//                     // Gérer la location
//                   },
//                   style: ElevatedButton.styleFrom(
//                     padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                     backgroundColor: Colors.black,
//                   ),
//                   child: Text(
//                       '${vehicle.modele}'), // Assurez-vous d'avoir une propriété price dans votre modèle
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Fonction utilitaire pour construire une carte de spécifications
//   Widget _buildSpecCard(String title, String value) {
//     return Card(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             Text(
//               title,
//               style: TextStyle(fontSize: 12, color: Colors.grey),
//             ),
//             SizedBox(height: 8),
//             Text(
//               value,
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


