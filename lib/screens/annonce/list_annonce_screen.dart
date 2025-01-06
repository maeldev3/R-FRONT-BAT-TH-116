// import 'package:automoto/models/annonce.dart';
// import 'package:automoto/screens/annonce/add_annonce.dart';
// import 'package:automoto/screens/annonce/filtre/filters_page.dart';
// import 'package:automoto/screens/annonce/search_annonce.dart';
// import 'package:automoto/screens/annonce/step_create_annonce.dart';
// import 'package:automoto/themes/code_couleur.dart';
// import 'package:flutter/material.dart';
// import '../../repositories/annonce_repository.dart';
// import '../../api/api_annonce.dart';
// import '../../widgets/annonce/add_annonce.dart';
// import '../../widgets/annonce/list_annonce.dart';

// class AnnonceListScreen extends StatefulWidget {
//   final List<Annonce> annonces;
//   final count;
//   final Map<String, String> filters; // Type spécifié pour les filtres

//   @override
//   const AnnonceListScreen(
//       {Key? key, required this.annonces, required this.count})
//       : super(key: key);

//   _AnnonceListScreenState createState() => _AnnonceListScreenState();
// }

import 'dart:convert';

import 'package:automoto/models/annonce.dart';
import 'package:automoto/models/filter_item.dart';
import 'package:automoto/screens/annonce/add_annonce.dart';
import 'package:automoto/screens/annonce/filtre/filters_page.dart';
import 'package:automoto/screens/annonce/search_annonce.dart';
import 'package:automoto/screens/annonce/step_create_annonce.dart';
import 'package:automoto/themes/code_couleur.dart';
import 'package:automoto/widgets/annonce/filtre/ma_recherche/ma_recherche.dart';
import 'package:automoto/widgets/annonce/filtre/request/filter_state.dart';
import 'package:automoto/widgets/annonce/filtre/request/filters.dart';
import 'package:flutter/material.dart';
import '../../repositories/annonce_repository.dart';
import '../../api/api_annonce.dart';
import '../../widgets/annonce/add_annonce.dart';
import '../../widgets/annonce/list_annonce.dart';

class AnnonceListScreen extends StatefulWidget {
  final List<Annonce> annonces;
  final int count; // Ajout d'un type explicite
  final Map<String, String> filters; // Type spécifié pour les filtres
  final List<FilterItem> items;
  final Function(dynamic item) onItemDeleted;

  const AnnonceListScreen({
    Key? key,
    required this.annonces,
    required this.count,
    required this.filters,
    this.items = const [], // Initialisation par défaut pour `items`
    required this.onItemDeleted, // Inclusion du callback
  }) : super(key: key);

  @override
  _AnnonceListScreenState createState() => _AnnonceListScreenState();
}

class _AnnonceListScreenState extends State<AnnonceListScreen> {
  bool _isLoading = true;
  List<Annonce> _annonces = [];
  late AnnonceRepository _annonceRepository;
  List<Annonce> _filteredAnnonces = [];
  final FilterState filterState = FilterState();
  List<FilterItem> _items = [];
  int _count = 0;
  Map<String, String> _filters = {};
  final AnnonceApiService _apiAnnonce = AnnonceApiService();

  @override
  void initState() {
    super.initState();

    // _annonces = widget.annonces;
    // _filteredAnnonces = _annonces;
    print('filtesrs ${widget.filters}');

    filterState.annonceRepository =
        AnnonceRepository(apiService: AnnonceApiService());
    _fetchAnnonces();

    _items = widget.items;
    _count = widget.count;
    _filters = widget.filters;
  }

  // void _handleItemDeletion(item) {
  //   setState(() {
  //     print('Item supprimé : $item');

  //     // Supprimer l'élément de la liste _items
  //     _items.remove(item);

  //     // Supprimer l'élément dans chaque catégorie du filterState
  //     _removeItemFromFilter(filterState.selectedExteriorColors, item.key);
  //     _removeItemFromFilter(filterState.selectedInteriorColors, item.key);
  //     _removeItemFromFilter(filterState.selectedGarniture, item.key);
  //     _removeItemFromFilter(filterState.selectedEmissionc02, item.key);
  //     _removeItemFromFilter(filterState.selectedCritairs, item.key);
  //     _removeItemFromFilter(filterState.selectedType_vehicule, item.key);
  //     _removeItemFromFilter(filterState.selectedBoitedeVitesse, item.key);
  //     _removeItemFromFilter(filterState.selectedAnnee, item.key);
  //     _removeItemFromFilter(filterState.selectedtypecarburant, item.key);
  //     _removeItemFromFilter(filterState.selectedKilometrage, item.key);
  //     _removeItemFromFilter(filterState.selectedNombreDePorte, item.key);
  //     _removeItemFromFilter(filterState.selectedNombreDePlace, item.key);
  //     _removeItemFromFilter(filterState.selectedPuissanceDin, item.key);
  //     _removeItemFromFilter(filterState.selectedPuissanceFiscal, item.key);
  //     _removeItemFromFilter(filterState.selectedEtatVehicule, item.key);
  //     _removeItemFromFilter(filterState.selectedVender, item.key);
  //   });

  //   _fetchAnnonces();
  //   filterState.scrollController.animateTo(
  //     filterState.scrollController.position.maxScrollExtent,
  //     duration: const Duration(milliseconds: 300),
  //     curve: Curves.easeOut,
  //   );
  // }

// Fonction utilitaire pour supprimer un élément d'une liste
  void _removeItemFromFilter(List<String>? filterList, String? key) {
    if (filterList != null && key != null) {
      filterList.remove(key);
    }
  }

  // Méthode pour récupérer les annonces
  Future<void> _fetchAnnonces() async {
    try {
      final response =
          await filterState.annonceRepository.filterAnnonce(_filters);
      setState(() {
        filterState.count_annonce = response.count;
        filterState.annonces = response.annonces;
        _filteredAnnonces = widget.annonces;
      });
      print('count ${filterState.count_annonce}');
      print('response $response');
      //  print('count ${filterState.annonces}');
      // print('annonces $_annonces');
    } catch (e) {
      // Gérer l'erreur si nécessaire
      print('Erreur lors de la récupération des annonces: $e');
    }
  }

  // Fonction pour gérer la suppression d'un élément
  void _handleItemDeleted(FilterItem item) {
    setState(() {
      print(item);
      _items.remove(item);
      // List<String> valuesList = _filters.values.toList();
      // print(valuesList); // ['Noir', 'Gris', 'Manuelle']
    });
    widget.onItemDeleted(item);
    _fetchAnnonces();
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
            // MaRecherche(
            //   title: 'Ma recherche',
            //   items: widget.items,
            //   scrollController: filterState.scrollController,
            //   onItemDeleted: (item) => widget.onItemDeleted(item),
            // ),

            MaRecherche(
              title: 'Ma recherche',
              items: _items, // Passez les items mis à jour ici
              scrollController: filterState.scrollController,
              onItemDeleted: (item) => _handleItemDeleted(item),
            ),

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
                  onPressed: () async {
                    // Action pour "Sauvegarder la recherche"
                    print("Recherche sauvegardée");
                    final Map<String, dynamic> data = {
                      'name': 'search',
                      'criteria': _filters,
                    };

                    // await _apiAnnonce.saveSearche(data);
                    try {
                      // Appeler la méthode pour sauvegarder la recherche
                      await _apiAnnonce.saveSearche(data);

                      // Afficher un Snackbar si la sauvegarde est réussie
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Recherche sauvegardée avec succès !",
                            style: TextStyle(fontSize: 16),
                          ),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 3),
                        ),
                      );
                    } catch (e) {
                      // Afficher un message d'erreur si la sauvegarde échoue
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Échec de la sauvegarde. Veuillez réessayer.",
                            style: TextStyle(fontSize: 16),
                          ),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 3),
                        ),
                      );
                    }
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
