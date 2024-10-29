// // import 'package:flutter/material.dart';
// // import '../../models/annonce.dart';
// // import 'package:intl/intl.dart';

// // class AnnonceDetailPage extends StatelessWidget {
// //   final Annonce annonce;

// //   AnnonceDetailPage({required this.annonce});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text(annonce.title ?? 'Détails de l\'Annonce'),
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             _buildImage(),
// //             SizedBox(height: 16),
// //             _buildTitle(),
// //             SizedBox(height: 8),
// //             _buildDescription(),
// //             SizedBox(height: 8),
// //             _buildPublicationDate(),
// //             SizedBox(height: 16),
// //             // _buildActions(),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildImage() {
// //     return ClipRRect(
// //       borderRadius: BorderRadius.circular(8),
// //       child: Image.network(
// //         annonce.imageUrl != null && annonce.imageUrl!.isNotEmpty
// //             ? annonce.imageUrl!
// //             : 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0', // Fallback image URL
// //         height: 300,
// //         width: double.infinity,
// //         fit: BoxFit.cover,
// //       ),
// //     );
// //   }

// //   Widget _buildTitle() {
// //     return Text(
// //       annonce.title ?? 'No Title',
// //       style: TextStyle(
// //         fontSize: 24,
// //         fontWeight: FontWeight.bold,
// //         color: Colors.blueAccent,
// //       ),
// //     );
// //   }

// //   Widget _buildDescription() {
// //     return Text(
// //       annonce.description ?? 'No Description',
// //       style: TextStyle(fontSize: 16),
// //     );
// //   }

// //   Widget _buildPublicationDate() {
// //     return Text(
// //       'Publié le : ${annonce.datePublication != null ? DateFormat.yMMMd().format(annonce.datePublication!) : 'Date inconnue'}',
// //       style: TextStyle(fontSize: 12, color: Colors.grey),
// //     );
// //   }

// //   Widget _buildActions() {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //       children: [
// //         ElevatedButton.icon(
// //           onPressed: () {
// //             // Logique pour aimer l'annonce
// //           },
// //           icon: Icon(Icons.thumb_up),
// //           label: Text('J\'aime'),
// //         ),
// //         ElevatedButton.icon(
// //           onPressed: () {
// //             // Logique pour commenter l'annonce
// //           },
// //           icon: Icon(Icons.comment),
// //           label: Text('Commenter'),
// //         ),
// //       ],
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import '../../models/annonce.dart';
// import 'package:intl/intl.dart';

// class AnnonceDetailPage extends StatelessWidget {
//   final Annonce annonce;

//   AnnonceDetailPage({required this.annonce});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(annonce.title ?? 'Détails de l\'Annonce'),
//       ),
//       body: SingleChildScrollView(
//         // Ajout de SingleChildScrollView
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildImage(),
//               SizedBox(height: 16),
//               _buildTitle(),
//               SizedBox(height: 8),
//               _buildDescription(),
//               SizedBox(height: 8),
//               _buildPublicationDate(),
//               SizedBox(height: 16),
//               // _buildActions(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildImage() {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(8),
//       child: Image.network(
//         annonce.imageUrl != null && annonce.imageUrl!.isNotEmpty
//             ? annonce.imageUrl!
//             : 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0', // Fallback image URL
//         height: 300,
//         width: double.infinity,
//         fit: BoxFit.cover,
//       ),
//     );
//   }

//   Widget _buildTitle() {
//     return Text(
//       annonce.title ?? 'No Title',
//       style: TextStyle(
//         fontSize: 24,
//         fontWeight: FontWeight.bold,
//         color: Colors.blueAccent,
//       ),
//     );
//   }

//   Widget _buildDescription() {
//     return Text(
//       annonce.description ?? 'No Description',
//       style: TextStyle(fontSize: 16),
//     );
//   }

//   Widget _buildPublicationDate() {
//     return Text(
//       'Publié le : ${annonce.datePublication != null ? DateFormat.yMMMd().format(annonce.datePublication!) : 'Date inconnue'}',
//       style: TextStyle(fontSize: 12, color: Colors.grey),
//     );
//   }

//   Widget _buildActions() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         ElevatedButton.icon(
//           onPressed: () {
//             // Logique pour aimer l'annonce
//           },
//           icon: Icon(Icons.thumb_up),
//           label: Text('J\'aime'),
//         ),
//         ElevatedButton.icon(
//           onPressed: () {
//             // Logique pour commenter l'annonce
//           },
//           icon: Icon(Icons.comment),
//           label: Text('Commenter'),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../models/annonce.dart';
import 'package:intl/intl.dart';

class AnnonceDetailPage extends StatelessWidget {
  final Annonce annonce;

  AnnonceDetailPage({required this.annonce});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(annonce.title ?? 'Détails de l\'Annonce'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImage(context), // Passer le contexte ici
              SizedBox(height: 16),
              _buildTitle(),
              SizedBox(height: 8),
              _buildDescription(),
              SizedBox(height: 8),
              _buildPublicationDate(),
              SizedBox(height: 16),
              // _buildActions(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Afficher l'image dans un dialog
        showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              child: Container(
                // Vous pouvez ajuster la taille ici
                height: 400,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    annonce.imageUrl != null && annonce.imageUrl!.isNotEmpty
                        ? annonce.imageUrl!
                        : 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            );
          },
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          annonce.imageUrl != null && annonce.imageUrl!.isNotEmpty
              ? annonce.imageUrl!
              : 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0', // Fallback image URL
          height: 300,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      annonce.title ?? 'No Title',
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.blueAccent,
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      annonce.description ?? 'No Description',
      style: TextStyle(fontSize: 16),
    );
  }

  Widget _buildPublicationDate() {
    return Text(
      'Publié le : ${annonce.datePublication != null ? DateFormat.yMMMd().format(annonce.datePublication!) : 'Date inconnue'}',
      style: TextStyle(fontSize: 12, color: Colors.grey),
    );
  }

  Widget _buildActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ElevatedButton.icon(
          onPressed: () {
            // Logique pour aimer l'annonce
          },
          icon: Icon(Icons.thumb_up),
          label: Text('J\'aime'),
        ),
        ElevatedButton.icon(
          onPressed: () {
            // Logique pour commenter l'annonce
          },
          icon: Icon(Icons.comment),
          label: Text('Commenter'),
        ),
      ],
    );
  }
}
