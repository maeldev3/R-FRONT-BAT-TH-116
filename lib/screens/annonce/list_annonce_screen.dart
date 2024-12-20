import 'package:automoto/models/annonce.dart';
import 'package:automoto/screens/annonce/add_annonce.dart';
import 'package:automoto/screens/annonce/filtre/filters_page.dart';
import 'package:automoto/screens/annonce/search_annonce.dart';
import 'package:automoto/screens/annonce/step_create_annonce.dart';
import 'package:automoto/themes/code_couleur.dart';
import 'package:flutter/material.dart';
import '../../repositories/annonce_repository.dart';
import '../../api/api_annonce.dart';
import '../../widgets/annonce/add_annonce.dart';
import '../../widgets/annonce/list_annonce.dart';

class AnnonceListScreen extends StatefulWidget {
  final List<Annonce> annonces;
  final count;

  @override
  const AnnonceListScreen(
      {Key? key, required this.annonces, required this.count})
      : super(key: key);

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

    _annonces = widget.annonces;
    _filteredAnnonces = _annonces;

    // _annonceRepository = AnnonceRepository(apiService: AnnonceApiService());
    // _fetchAnnonces();
  }

  // Future<void> _fetchAnnonces() async {
  //   try {
  //     final annonces = await _annonceRepository.getAllAnnonces();
  //     setState(() {
  //       _annonces = annonces;
  //       _filteredAnnonces = annonces; // Initialise la liste filtrée
  //       _isLoading = false;
  //     });
  //   } catch (error) {
  //     setState(() {
  //       _isLoading = false;
  //     });
  //     print(error); // Debug: print error message
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.count} Résultats',
          style: TextStyle(
            fontSize: 18, // Ajustez la taille de la police
            fontWeight:
                FontWeight.bold, // Mettre en gras pour plus de visibilité
            color: Colors.black, // Changez la couleur si nécessaire
          ),
        ),
        // actions: <Widget>[
        //   IconButton(
        //     icon: Icon(Icons.arrow_upward), // Icône de flèche vers le haut
        //     onPressed: () {
        //       // Action à exécuter lorsque l'icône est pressée
        //     },
        //   ),
        //   IconButton(
        //     icon: Icon(Icons.arrow_downward), // Icône de flèche vers le bas
        //     onPressed: () {
        //       // Action à exécuter lorsque l'icône est pressée
        //     },
        //   ),
        // ],

        actions: <Widget>[
          PopupMenuButton<String>(
            icon: Icon(Icons.sort), // Icône principale
            onSelected: (value) {
              if (value == 'up') {
                // Action pour "Haut"
                print("Flèche vers le haut sélectionnée");
              } else if (value == 'down') {
                // Action pour "Bas"
                print("Flèche vers le bas sélectionnée");
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'up',
                child: Row(
                  children: [
                    Icon(Icons.arrow_upward),
                    SizedBox(width: 8),
                    Text('Trier par haut'),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'down',
                child: Row(
                  children: [
                    Icon(Icons.arrow_downward),
                    SizedBox(width: 8),
                    Text('Trier par bas'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                // Champ de recherche
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(
                        top: 1, bottom: 1, right: 5, left: 13),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Recherche une annonce',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 16,
                        ),
                      ),
                      style: const TextStyle(fontSize: 14),
                      onChanged:
                          _onSearchChanged, // Lien avec la fonction de filtrage
                    ),
                  ),
                ),
                // Icône de filtre
                // TextButton.icon(
                //   style: TextButton.styleFrom(
                //     backgroundColor: Colors.black, // Arrière-plan noir
                //     padding: const EdgeInsets.symmetric(
                //         horizontal: 20,
                //         vertical: 12), // Ajustez la taille du bouton
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(
                //           30), // Coins très arrondis pour un effet ovale
                //     ),
                //   ),
                //   onPressed: () {
                //     // Action lorsque l'utilisateur clique sur le bouton filtre
                //     _onFilterPressed();
                //   },
                //   icon: const Icon(
                //     Icons.filter_list,
                //     color: Colors.white, // Icône blanche
                //     size: 20, // Taille de l'icône
                //   ),
                //   label: const Text(
                //     "Filtre",
                //     style: TextStyle(
                //       color: Colors.white, // Couleur du texte en blanc
                //       fontSize: 14,
                //       fontWeight: FontWeight.bold,
                //     ),
                //   ),
                // ),
              ],
            ),
            SizedBox(height: 16),
            // Expanded(
            //   child: _isLoading
            //       ? Center(child: CircularProgressIndicator())
            //       : _filteredAnnonces.isEmpty
            //           ? Center(child: Text('Aucune annonce disponible.'))
            //           : AnnonceList(
            //               annonces: _filteredAnnonces,
            //               onEdit: _editAnnonce,
            //               onDelete: _deleteAnnonce,
            //             ),
            // ),
            Expanded(
              child: _filteredAnnonces.isEmpty
                  ? Center(
                      child:
                          CircularProgressIndicator()) // Affiche un indicateur de chargement si la liste est vide
                  : _filteredAnnonces.isEmpty
                      ? Center(
                          child: Text(
                              'Aucune annonce disponible.')) // Affiche un message si aucune annonce n'est disponible
                      : AnnonceList(
                          annonces: _filteredAnnonces,
                          onEdit: _editAnnonce,
                          onDelete: _deleteAnnonce,
                        ),
            ),
          ],
        ),
      ),

      // floatingActionButton: FloatingActionButton(
      //   onPressed: () => _showAddAnnonceModal(context),
      //   child: Icon(Icons.add),
      // ),

      floatingActionButton: Stack(
        children: [
          Align(
            alignment:
                Alignment.bottomCenter, // Centre l'élément horizontalement
            child: Padding(
              padding: const EdgeInsets.only(
                bottom: 80.0,
                left: 20.0, // Espace à droite
              ), // Espace au-dessus du bouton "Ajouter une annonce"
              child: SizedBox(
                height: 50.0, // Hauteur souhaitée
                width: 300.0, // Largeur souhaitée
                child: FloatingActionButton.extended(
                  onPressed: () {
                    // Action pour "Sauvegarder la recherche"
                    print("Recherche sauvegardée");
                  },
                  label: Text(
                    "Sauvegarder la recherche",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  icon: const Icon(Icons.search, size: 24),
                  backgroundColor: CodeCouleur.lightTheme.primaryColor,
                  foregroundColor: Colors.white,
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight, // Place le bouton en bas à droite
            child: Padding(
              padding: const EdgeInsets.only(
                  right: 16.0, bottom: 16.0), // Espacement du bord
              child: FloatingActionButton(
                onPressed: () => _showAddAnnonceModal(context),
                child: Icon(Icons.add),
                backgroundColor: Theme.of(context)
                    .primaryColor, // Couleur principale du thème
                foregroundColor: Colors.white, // Contraste pour l'icône
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onFilterPressed() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FiltersPage()),
    );

    if (result != null) {
      // Utilisez les données des filtres appliqués ici
      print('Filtres appliqués : $result');
    }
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
          return CreateAnnonceScreen(); // Page qui contient le formulaire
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
        return Column(
          children: [
            AnnonceCard(
              annonce: annonces[index],
              onEdit: onEdit,
              onDelete: onDelete,
            ),
            const SizedBox(height: 16), // Espace entre les annonces
          ],
        );
      },
    );
  }
}
