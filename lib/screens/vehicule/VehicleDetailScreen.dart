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

// class VehicleDetailScreen extends StatelessWidget {
//   final Vehicle vehicle;

//   const VehicleDetailScreen({Key? key, required this.vehicle})
//       : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(vehicle.model),
//         backgroundColor: Colors.white,
//         elevation: 0,
//         iconTheme: IconThemeData(color: Colors.black),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             // Vehicle image and carousel
//             SizedBox(
//               height: 250,
//               child: Stack(
//                 children: [
//                   Center(
//                     child: Image.network(
//                         vehicle.imageUrl), // Display vehicle image
//                   ),
//                   Positioned(
//                     left: 10,
//                     child: Column(
//                       children: vehicle.images.map((image) {
//                         return GestureDetector(
//                           onTap: () {
//                             // Handle image tap
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 8.0),
//                             child: Image.network(
//                               image,
//                               width: 50,
//                               height: 50,
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),

//             // Specifications section
//             Text(
//               'Specifications',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 10),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildSpecCard('Engine Type', vehicle.engineType),
//                 _buildSpecCard('Transmission', vehicle.transmission),
//                 _buildSpecCard('Horsepower', '${vehicle.horsepower} hp'),
//                 _buildSpecCard('Color', vehicle.color),
//               ],
//             ),
//             SizedBox(height: 20),

//             // Car Renter info
//             ListTile(
//               leading: CircleAvatar(
//                 backgroundImage: NetworkImage(vehicle.renter.profileImage),
//               ),
//               title: Text(vehicle.renter.name),
//               subtitle: Text('Car Renter'),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   IconButton(
//                     icon: Icon(Icons.phone),
//                     onPressed: () {
//                       // Handle call
//                     },
//                   ),
//                   IconButton(
//                     icon: Icon(Icons.message),
//                     onPressed: () {
//                       // Handle message
//                     },
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 20),

//             // Location section
//             Row(
//               children: [
//                 Icon(Icons.location_pin),
//                 SizedBox(width: 8),
//                 Expanded(
//                   child: Text(
//                     vehicle.location,
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 20),

//             // Contract period and rent price
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 DropdownButton<String>(
//                   value: '2 weeks',
//                   onChanged: (value) {
//                     // Handle contract period change
//                   },
//                   items: ['1 week', '2 weeks', '1 month'].map((String period) {
//                     return DropdownMenuItem<String>(
//                       value: period,
//                       child: Text(period),
//                     );
//                   }).toList(),
//                 ),
//                 ElevatedButton(
//                   onPressed: () {
//                     // Handle rent
//                   },
//                   style: ElevatedButton.styleFrom(
//                     padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                     backgroundColor: Colors.black,
//                   ),
//                   child: Text('Rent - \$2100'),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Helper function to build a specification card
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

// // Dummy model classes
// class Vehicle {
//   final String model;
//   final String imageUrl;
//   final List<String> images;
//   final String engineType;
//   final String transmission;
//   final int horsepower;
//   final String color;
//   final String location;
//   final Renter renter;

//   Vehicle({
//     required this.model,
//     required this.imageUrl,
//     required this.images,
//     required this.engineType,
//     required this.transmission,
//     required this.horsepower,
//     required this.color,
//     required this.location,
//     required this.renter,
//   });
// }

// class Renter {
//   final String name;
//   final String profileImage;

//   Renter({
//     required this.name,
//     required this.profileImage,
//   });
// }
