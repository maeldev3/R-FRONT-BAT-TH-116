// import 'package:automoto/models/annonce.dart';
// import 'package:automoto/screens/annonce/add_annonce.dart';
// import 'package:flutter/material.dart';
// import '../../repositories/annonce_repository.dart';
// import '../../api/api_annonce.dart';
// import '../../widgets/annonce/add_annonce.dart';
// import '../../widgets/annonce/list_annonce.dart';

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
//               : AnnonceList(
//                   annonces: _annonces,
//                   onEdit: _editAnnonce,
//                   onDelete: _deleteAnnonce),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () => _showAddAnnonceModal(context),
//         child: Icon(Icons.add),
//       ),
//     );
//   }

//   void _showAddAnnonceModal(BuildContext context) {
//     Navigator.push(
//       context,
//       PageRouteBuilder(
//         pageBuilder: (context, animation, secondaryAnimation) {
//           return AddAnnonceForme(); // Page qui contient le formulaire
//         },
//         transitionsBuilder: (context, animation, secondaryAnimation, child) {
//           // Animation de slide à partir de la droite
//           const begin = Offset(1.0, 0.0); // Début de la transition (à droite)
//           const end = Offset.zero; // Fin de la transition (position normale)
//           const curve = Curves.easeInOut; // Courbe de l'animation
//           var tween =
//               Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
//           var offsetAnimation = animation.drive(tween);

//           return SlideTransition(position: offsetAnimation, child: child);
//         },
//       ),
//     );
//   }

//   void _editAnnonce(Annonce annonce) {
//     // Navigate to edit screen or open an edit dialog
//   }

//   void _deleteAnnonce(Annonce annonce) {
//     // Show a confirmation dialog before deleting
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text('Delete Confirmation'),
//           content: Text('Are you sure you want to delete this annonce?'),
//           actions: [
//             TextButton(
//               child: Text('Cancel'),
//               onPressed: () => Navigator.of(context).pop(),
//             ),
//             TextButton(
//               child: Text('Delete'),
//               onPressed: () {
//                 // Perform delete operation here
//                 Navigator.of(context).pop();
//                 print("Deleted ${annonce.title}");
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// class AnnonceList extends StatelessWidget {
//   final List<Annonce> annonces;
//   final Function(Annonce) onEdit;
//   final Function(Annonce) onDelete;

//   AnnonceList({
//     required this.annonces,
//     required this.onEdit,
//     required this.onDelete,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: annonces.length,
//       itemBuilder: (context, index) {
//         final annonce = annonces[index];
//         return AnnonceCard(
//           annonce: annonce,
//           onEdit: onEdit,
//           onDelete: onDelete,
//         );
//       },
//     );
//   }
// }

import 'package:automoto/models/annonce.dart';
import 'package:automoto/screens/annonce/add_annonce.dart';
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
  List<Annonce> _filteredAnnonces = [];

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
        _filteredAnnonces = annonces; // Initialise la liste filtrée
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
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    margin:
                        EdgeInsets.only(top: 1, bottom: 1, right: 5, left: 13),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Recherche une annonce',
                        prefixIcon: Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 16,
                        ),
                      ),
                      style: TextStyle(fontSize: 14),
                      onChanged:
                          _onSearchChanged, // Lien avec la fonction de filtrage
                    ),
                  ),
                ),
                SizedBox(width: 10),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : _filteredAnnonces.isEmpty
                      ? Center(child: Text('Aucune annonce disponible.'))
                      : AnnonceList(
                          annonces: _filteredAnnonces,
                          onEdit: _editAnnonce,
                          onDelete: _deleteAnnonce,
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddAnnonceModal(context),
        child: Icon(Icons.add),
      ),
    );
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredAnnonces =
            _annonces; // Affiche toutes les annonces si la recherche est vide
      } else {
        _filteredAnnonces = _annonces
            .where((annonce) =>
                annonce.title!.toLowerCase().contains(query.toLowerCase()) ||
                (annonce.description != null &&
                    annonce.description!
                        .toLowerCase()
                        .contains(query.toLowerCase())))
            .toList();
      }
    });
  }

  void _showAddAnnonceModal(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return AddAnnonceForme(); // Page qui contient le formulaire
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Animation de slide à partir de la droite
          const begin = Offset(1.0, 0.0); // Début de la transition (à droite)
          const end = Offset.zero; // Fin de la transition (position normale)
          const curve = Curves.easeInOut; // Courbe de l'animation
          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(position: offsetAnimation, child: child);
        },
      ),
    );
  }

  void _editAnnonce(Annonce annonce) {
    // Navigate to edit screen or open an edit dialog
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
