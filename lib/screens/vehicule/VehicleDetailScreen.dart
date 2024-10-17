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
//         title: Text('${vehicle.marque} ${vehicle.modele}'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: <Widget>[
//             AspectRatio(
//               aspectRatio: 18.0 / 11.0,
//               child: Image.network(
//                 vehicle.images.isNotEmpty
//                     ? vehicle.images[0].url
//                     : 'https://via.placeholder.com/150',
//                 fit: BoxFit.cover,
//               ),
//             ),
//             const SizedBox(height: 16.0),
//             Text(
//               'Marque: ${vehicle.marque ?? 'Non spécifiée'}',
//               style: Theme.of(context).textTheme.headlineSmall,
//             ),
//             const SizedBox(height: 8.0),
//             Text(
//               'Modèle: ${vehicle.modele ?? 'Non spécifié'}',
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             const SizedBox(height: 8.0),
//             Text(
//               'Année: ${vehicle.annee ?? 'Non spécifiée'}',
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             const SizedBox(height: 8.0),
//             Text(
//               'Kilométrage: ${vehicle.kilometrage ?? 'Non spécifié'}',
//               style: Theme.of(context).textTheme.titleMedium,
//             ),
//             const SizedBox(height: 8.0),
//             Text(
//               'Description: ${vehicle.description ?? 'Pas de description disponible'}',
//               style: Theme.of(context).textTheme.bodyLarge,
//             ),
//             const SizedBox(height: 16.0),
//             Divider(),
//             const SizedBox(height: 16.0),
//             Text(
//               'Informations du client:',
//               style: Theme.of(context).textTheme.headlineSmall,
//             ),
//             const SizedBox(height: 8.0),
//             if (vehicle.client != null) ...[
//               Text(
//                 'Nom: ${vehicle.client!.name ?? 'Non spécifié'}',
//                 style: Theme.of(context).textTheme.titleMedium,
//               ),
//               Text(
//                 'Adresse: ${vehicle.client!.address ?? 'Non spécifiée'}',
//                 style: Theme.of(context).textTheme.titleMedium,
//               ),
//               Text(
//                 'Ville: ${vehicle.client!.ville ?? 'Non spécifiée'}',
//                 style: Theme.of(context).textTheme.titleMedium,
//               ),
//               Text(
//                 'Téléphone: ${vehicle.client!.phone ?? 'Non spécifié'}',
//                 style: Theme.of(context).textTheme.titleMedium,
//               ),
//             ] else
//               Text(
//                 'Informations sur le client non disponibles.',
//                 style: Theme.of(context).textTheme.bodyLarge,
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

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
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.share),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Car Image Carousel and Thumbnails
              Container(
                height: 250,
                child: PageView(
                  children: vehicle.images.map((image) {
                    return Image.network(image.url, fit: BoxFit.cover);
                  }).toList(),
                ),
              ),
              SizedBox(height: 8),
              // Thumbnails (Replace with a proper carousel indicator if needed)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(radius: 4, backgroundColor: Colors.blue),
                  SizedBox(width: 4),
                  CircleAvatar(radius: 4, backgroundColor: Colors.grey),
                  SizedBox(width: 4),
                  CircleAvatar(radius: 4, backgroundColor: Colors.grey),
                ],
              ),
              SizedBox(height: 16),

              // Vehicle Title and Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${vehicle.marque} ${vehicle.modele}',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 20),
                      SizedBox(width: 4),
                      Text(
                        vehicle.moteur.toString(),
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 8),

              // Tabs for About, Gallery, Review
              DefaultTabController(
                length: 3,
                child: Column(
                  children: [
                    TabBar(
                      labelColor: Colors.blue,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: Colors.blue,
                      tabs: [
                        Tab(text: 'About'),
                        Tab(text: 'Gallery'),
                        Tab(text: 'Review'),
                      ],
                    ),
                    Container(
                      height: 200, // Adjust height as needed
                      child: TabBarView(
                        children: [
                          // About Section
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              vehicle.description ??
                                  'Pas de description disponible.',
                            ),
                          ),
                          // Gallery Section
                          Center(child: Text('Gallery Section')),
                          // Review Section
                          Center(child: Text('Review Section')),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),

              // Rent Partner Information
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage(
                      'assets/partner.jpg'), // Placeholder for partner image
                ),
                title: Text(vehicle.kilometrage ?? 'Non spécifié'),
                subtitle: Text('Owner'), // Assuming fixed text here
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.message),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(Icons.call),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),

              // Price and Book Now Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${vehicle.puissance} / day',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Handle book now
                    },
                    child: Text('Book Now'),
                    style: ElevatedButton.styleFrom(
                      padding:
                          EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
