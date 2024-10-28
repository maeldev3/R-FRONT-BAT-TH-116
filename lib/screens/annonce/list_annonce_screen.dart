// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart'; // Ensure this is imported
// import '../../providers/annonce_provider.dart'; // Correct import for the provider

// class AnnonceListScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Annonces')),
//       body: Consumer<AnnonceProvider>(
//         builder: (context, annonceProvider, child) {
//           if (annonceProvider.isLoading) {
//             return Center(child: CircularProgressIndicator());
//           }

//           if (annonceProvider.annonces.isEmpty) {
//             return Center(child: Text('No Annonces available.'));
//           }

//           return ListView.builder(
//             itemCount: annonceProvider.annonces.length,
//             itemBuilder: (context, index) {
//               final annonce = annonceProvider.annonces[index];
//               return ListTile(
//                 title: Text(annonce.title ?? 'No Title'),
//                 subtitle: Text(annonce.description ?? 'No Description'),
//               );
//             },
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           // Implement logic to add a new Annonce
//           // For example, navigate to a new form screen
//         },
//         child: Icon(Icons.add),
//       ),
//     );
//   }
// }

// import 'package:automoto/models/annonce.dart';
// import 'package:flutter/material.dart';
// import '../../repositories/annonce_repository.dart';
// import '../../api/api_annonce.dart'; // Assuming this file provides AnnonceApiService
// import '../../widgets/annonce/add_annonce.dart';

// class AnnonceListScreen extends StatefulWidget {
//   @override
//   _AnnonceListScreenState createState() => _AnnonceListScreenState();
// }

// class _AnnonceListScreenState extends State<AnnonceListScreen> {
//   bool _isLoading = true;
//   List<Annonce> _annonces = [];
//   late AnnonceRepository _annonceRepository;

//   @override
//   void initState() {
//     super.initState();
//     _annonceRepository = AnnonceRepository(apiService: AnnonceApiService());
//     _fetchAnnonces();
//   }

//   Future<void> _fetchAnnonces() async {
//     try {
//       final annonces = await _annonceRepository.getAllAnnonces();
//       print(annonces); // Debug: print to ensure data is being fetched
//       setState(() {
//         _annonces = annonces;
//         _isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         _isLoading = false;
//       });
//       print(error); // Debug: print error message
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Annonces')),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : _annonces.isEmpty
//               ? Center(child: Text('No Annonces available.'))
//               : ListView.builder(
//                   itemCount: _annonces.length,
//                   itemBuilder: (context, index) {
//                     final annonce = _annonces[index];
//                     return Card(
//                       margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//                       elevation: 4,
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Display image
//                             annonce.imageUrl != null
//                                 ? Image.network(
//                                     annonce.imageUrl!,
//                                     height: 150,
//                                     fit: BoxFit.cover,
//                                   )
//                                 : Container(
//                                     height: 150,
//                                     color: Colors.grey), // Placeholder
//                             SizedBox(height: 8),
//                             Text(
//                               annonce.title ?? 'No Title',
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.blueAccent,
//                               ),
//                             ),
//                             // Garage badge
//                             Chip(
//                               label: Text(
//                                   'Garage'), // Replace with dynamic garage name
//                               backgroundColor: Colors.blue[100],
//                             ),
//                             SizedBox(height: 8),
//                             Text(
//                               annonce.description ?? 'No Description',
//                               style: TextStyle(fontSize: 16),
//                             ),
//                             // Other fields...
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           _showAddAnnonceModal(context); // Show modal to add new annonce
//         },
//         child: Icon(Icons.add),
//       ),
//     );
//   }

// // Method to show modal
//   void _showAddAnnonceModal(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext context) {
//         return AddAnnonceForm(onAdd: (annonce) {
//           // Logic to add annonce (you might want to call the repository to save)
//           Navigator.pop(context); // Close modal after adding
//         });
//       },
//     );
//   }
// }

// import 'package:automoto/models/annonce.dart';
// import 'package:flutter/material.dart';
// import '../../repositories/annonce_repository.dart';
// import '../../api/api_annonce.dart'; // Assuming this file provides AnnonceApiService
// import '../../widgets/annonce/add_annonce.dart';
// import 'package:intl/intl.dart';

// class AnnonceListScreen extends StatefulWidget {
//   @override
//   _AnnonceListScreenState createState() => _AnnonceListScreenState();
// }

// class _AnnonceListScreenState extends State<AnnonceListScreen> {
//   bool _isLoading = true;
//   List<Annonce> _annonces = [];
//   late AnnonceRepository _annonceRepository;

//   @override
//   void initState() {
//     super.initState();
//     _annonceRepository = AnnonceRepository(apiService: AnnonceApiService());
//     _fetchAnnonces();
//   }

//   Future<void> _fetchAnnonces() async {
//     try {
//       final annonces = await _annonceRepository.getAllAnnonces();
//       setState(() {
//         _annonces = annonces;
//         _isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         _isLoading = false;
//       });
//       print(error); // Debug: print error message
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Annonces')),
//       body: _isLoading
//           ? Center(child: CircularProgressIndicator())
//           : _annonces.isEmpty
//               ? Center(child: Text('No Annonces available.'))
//               : ListView.builder(
//                   itemCount: _annonces.length,
//                   itemBuilder: (context, index) {
//                     final annonce = _annonces[index];
//                     return Card(
//                       margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//                       elevation: 4,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(15)),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Header with profile picture and name
//                             Row(
//                               children: [
//                                 CircleAvatar(
//                                   backgroundImage: NetworkImage(
//                                       'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0'), // Placeholder for profile image
//                                   radius: 24,
//                                 ),
//                                 SizedBox(width: 10),
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Gustav Purtlebasse', // Placeholder name
//                                       style: TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16,
//                                       ),
//                                     ),
//                                     Text(
//                                       '15 minutes ago', // Placeholder time
//                                       style: TextStyle(
//                                         color: Colors.grey,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 Spacer(),
//                                 PopupMenuButton<String>(
//                                   icon: Icon(Icons
//                                       .more_vert), // Display the "more" icon
//                                   onSelected: (value) {
//                                     if (value == 'edit') {
//                                       // Call your edit function or navigate to the edit screen
//                                       _editAnnonce(annonce);
//                                     } else if (value == 'delete') {
//                                       // Call your delete function
//                                       _deleteAnnonce(annonce);
//                                     }
//                                   },
//                                   itemBuilder: (BuildContext context) => [
//                                     PopupMenuItem<String>(
//                                       value: 'edit',
//                                       child: Row(
//                                         children: [
//                                           Icon(Icons.edit, color: Colors.blue),
//                                           SizedBox(width: 8),
//                                           Text('Edit'),
//                                         ],
//                                       ),
//                                     ),
//                                     PopupMenuItem<String>(
//                                       value: 'delete',
//                                       child: Row(
//                                         children: [
//                                           Icon(Icons.delete, color: Colors.red),
//                                           SizedBox(width: 8),
//                                           Text('Delete'),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             SizedBox(height: 16),

//                             // Main image
//                             ClipRRect(
//                               borderRadius: BorderRadius.circular(8),
//                               child: Image.network(
//                                 annonce.imageUrl != null &&
//                                         annonce.imageUrl!.isNotEmpty
//                                     ? annonce.imageUrl!
//                                     : 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0', // Fallback image URL
//                                 height: 200,
//                                 width: double.infinity,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),

//                             SizedBox(height: 12),

//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 // Title
//                                 Text(
//                                   annonce.title ?? 'No Title',
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.blueAccent,
//                                   ),
//                                 ),

//                                 // Icon badge
//                                 CircleAvatar(
//                                   radius:
//                                       12, // Adjust the size to fit your needs
//                                   backgroundColor: Colors.blueAccent,
//                                   child: Icon(
//                                     Icons.build,
//                                     color: Colors.white,
//                                     size:
//                                         16, // Adjust icon size for a better fit
//                                   ),
//                                 ),
//                               ],
//                             ),

//                             SizedBox(height: 8),

//                             // Description
//                             Text(
//                               annonce.description ?? 'No Description',
//                               style: TextStyle(fontSize: 16),
//                             ),

//                             // Publication date
//                             Text(
//                               'Publié le : ${annonce.datePublication != null ? DateFormat.yMMMd().format(annonce.datePublication!) : 'Date inconnue'}',
//                               style:
//                                   TextStyle(fontSize: 12, color: Colors.grey),
//                             ),

//                             SizedBox(height: 12),

//                             // Like and Comment Row
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Icon(Icons.thumb_up_alt_outlined,
//                                         color: Colors.grey),
//                                     SizedBox(width: 4),
//                                     Text('25',
//                                         style: TextStyle(
//                                             color: Colors
//                                                 .grey)), // Placeholder count
//                                   ],
//                                 ),
//                                 Row(
//                                   children: [
//                                     Icon(Icons.comment_outlined,
//                                         color: Colors.grey),
//                                     SizedBox(width: 4),
//                                     Text('10',
//                                         style: TextStyle(
//                                             color: Colors
//                                                 .grey)), // Placeholder count
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           _showAddAnnonceModal(context); // Show modal to add new annonce
//         },
//         child: Icon(Icons.add),
//       ),
//     );
//   }

//   // Method to show all images
//   void _showAllImages(List<String> imageUrls) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return Dialog(
//           child: Container(
//             height: 300,
//             child: PageView.builder(
//               itemCount: imageUrls.length,
//               itemBuilder: (context, index) {
//                 return Image.network(
//                   imageUrls[index],
//                   fit: BoxFit.cover,
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _showAddAnnonceModal(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext context) {
//         return AddAnnonceForm(onAdd: (annonce) {
//           // Logic to add annonce (you might want to call the repository to save)
//           Navigator.pop(context); // Close modal after adding
//         });
//       },
//     );
//   }
// }

// void _editAnnonce(Annonce annonce) {
//   // Navigate to edit screen or open an edit dialog
//   print("Editing ${annonce.title}");
// }

// void _deleteAnnonce(Annonce annonce) {
//   // Show a confirmation dialog before deleting
//   var context;
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         title: Text('Delete Confirmation'),
//         content: Text('Are you sure you want to delete this annonce?'),
//         actions: [
//           TextButton(
//             child: Text('Cancel'),
//             onPressed: () => Navigator.of(context).pop(),
//           ),
//           TextButton(
//             child: Text('Delete'),
//             onPressed: () {
//               // Perform delete operation here
//               Navigator.of(context).pop();
//               print("Deleted ${annonce.title}");
//             },
//           ),
//         ],
//       );
//     },
//   );
// }

import 'package:automoto/models/annonce.dart';
import 'package:flutter/material.dart';
import '../../repositories/annonce_repository.dart';
import '../../api/api_annonce.dart';
import '../../widgets/annonce/add_annonce.dart';
import '../../widgets/annonce/list_annonce.dart';

class AnnonceListScreen extends StatefulWidget {
  @override
  _AnnonceListScreenState createState() => _AnnonceListScreenState();
}

class _AnnonceListScreenState extends State<AnnonceListScreen> {
  bool _isLoading = true;
  List<Annonce> _annonces = [];
  late AnnonceRepository _annonceRepository;

  @override
  void initState() {
    super.initState();
    _annonceRepository = AnnonceRepository(apiService: AnnonceApiService());
    _fetchAnnonces();
  }

  Future<void> _fetchAnnonces() async {
    try {
      final annonces = await _annonceRepository.getAllAnnonces();
      setState(() {
        _annonces = annonces;
        _isLoading = false;
      });
    } catch (error) {
      setState(() {
        _isLoading = false;
      });
      print(error); // Debug: print error message
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Annonces')),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _annonces.isEmpty
              ? Center(child: Text('No Annonces available.'))
              : AnnonceList(
                  annonces: _annonces,
                  onEdit: _editAnnonce,
                  onDelete: _deleteAnnonce),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddAnnonceModal(context),
        child: Icon(Icons.add),
      ),
    );
  }

  void _showAddAnnonceModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return AddAnnonceForm(onAdd: (annonce) {
          // Logic to add annonce
          Navigator.pop(context); // Close modal after adding
        });
      },
    );
  }

  void _editAnnonce(Annonce annonce) {
    // Navigate to edit screen or open an edit dialog
    print("Editing ${annonce.title}");
  }

  void _deleteAnnonce(Annonce annonce) {
    // Show a confirmation dialog before deleting
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete Confirmation'),
          content: Text('Are you sure you want to delete this annonce?'),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text('Delete'),
              onPressed: () {
                // Perform delete operation here
                Navigator.of(context).pop();
                print("Deleted ${annonce.title}");
              },
            ),
          ],
        );
      },
    );
  }
}

class AnnonceList extends StatelessWidget {
  final List<Annonce> annonces;
  final Function(Annonce) onEdit;
  final Function(Annonce) onDelete;

  AnnonceList({
    required this.annonces,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: annonces.length,
      itemBuilder: (context, index) {
        final annonce = annonces[index];
        return AnnonceCard(
          annonce: annonce,
          onEdit: onEdit,
          onDelete: onDelete,
        );
      },
    );
  }
}
