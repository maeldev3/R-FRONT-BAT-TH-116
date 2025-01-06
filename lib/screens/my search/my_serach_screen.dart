import 'package:automoto/models/annonce_search_response.dart';
import 'package:automoto/models/filter_item.dart';
import 'package:automoto/screens/annonce/list_annonce_screen.dart';
import 'package:automoto/widgets/annonce/filtre/request/update_switch.dart';
import 'package:flutter/material.dart';
import 'package:automoto/models/annonce.dart';
import 'package:automoto/repositories/myserach_repository.dart';

class MySerachScreen extends StatefulWidget {
  const MySerachScreen({Key? key}) : super(key: key);

  @override
  _SearchPageState createState() => _SearchPageState();
}

final _mysearchRepository = MyserachRepository();

class _SearchPageState extends State<MySerachScreen> {
  bool isLoadingViewRecent = false;
  List<AnnonceSearchResponse> data = [];
  List<FilterItem> _items = [];

  FilterupdateSwitch filterUpdateSwtich = FilterupdateSwitch();

  List<Annonce> annonces = [];
  List<dynamic> listsearchAnnone = [];

  // Fetch recent searches
  void fetchRecentView() async {
    setState(() {
      isLoadingViewRecent = true;
    });

    try {
      List<Annonce> fetchedRecent = await _mysearchRepository.fetchMysearch();

      if (mounted) {
        setState(() {
          annonces = fetchedRecent;
          isLoadingViewRecent = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          isLoadingViewRecent = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des marques : $error'),
        ),
      );
    }
  }

  void fetchMysearchAll() async {
    setState(() {
      isLoadingViewRecent = true;
    });

    try {
      final fetchedRecent = await _mysearchRepository.fetchMysearchAll();
      // print('fetchedRecent $fetchedRecent');

      print('annonces $annonces');

      if (mounted) {
        setState(() {
          listsearchAnnone = fetchedRecent;

          isLoadingViewRecent = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          isLoadingViewRecent = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des annonce : $error'),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    // fetchRecentView(); // Call the function on widget initialization
    fetchMysearchAll();
  }

  void _handleItemDeletion(item) {}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mes recherches'),
      ),
      body: isLoadingViewRecent
          ? Center(
              child: CircularProgressIndicator()) // Show loader while fetching
          : ListView.builder(
              padding: EdgeInsets.all(8.0),
              itemCount: listsearchAnnone.length,
              itemBuilder: (context, index) {
                // final annonce = listsearchAnnone[index]['annonce'];
                final search = listsearchAnnone[index]['search'];
                print('search $search');

                final dataItems = filterUpdateSwtich.processCriteria(search);

                final dynamic annonce = listsearchAnnone[index]['annonce'];

                final vehicule = annonce['vehicule'];

                final List<Annonce> items = (annonce is List<dynamic>)
                    ? annonce.map((item) {
                        return Annonce.fromJson(item as Map<String, dynamic>);
                      }).toList()
                    : [Annonce.fromJson(annonce as Map<String, dynamic>)];

                return SavedSearchCard(
                  title: 'Recherche sauvegardée',
                  details:
                      "Véhicule: ${vehicule['marque']} ${vehicule['modele']} - ${vehicule['annee']}  - ${vehicule['boite_de_vitesse']} - ${vehicule['annee']} - Nombre de porte ${vehicule['nombre_de_porte']} - Nombre de sièges ${vehicule['nombreDePlace']}",
                  price: annonce['price'] != null ? annonce['price'] : "",
                  onDelete: () => _confirmDelete(annonce),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AnnonceListScreen(
                          annonces: [
                            Annonce.fromJson(annonce as Map<String, dynamic>)
                          ],
                          count: 1, // Nombre d'annonces à afficher
                          filters: Map<String, String>.from(search),
                          items: dataItems,
                          onItemDeleted: (deletedAnnonce) {
                            // Supprimer l'annonce de la liste locale
                            setState(() {
                              listsearchAnnone.removeWhere(
                                (element) =>
                                    element['annonce'] == deletedAnnonce,
                              );
                            });
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.explore), label: 'Découvrir'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Chercher'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: 'Mes favoris'),
          BottomNavigationBarItem(
              icon: Icon(Icons.star), label: 'Mes recherches'),
          BottomNavigationBarItem(icon: Icon(Icons.edit), label: 'Vendre'),
        ],
        currentIndex: 3,
        onTap: (index) {},
      ),
    );
  }

  // Fonction pour confirmer la suppression
  void _confirmDelete(Annonce annonce) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Confirmer la suppression'),
          content: Text('Êtes-vous sûr de vouloir supprimer cette recherche ?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(
                    context); // Ferme la boîte de dialogue sans rien faire
              },
              child: Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                _deleteSearch(annonce); // Supprimer l'annonce
                Navigator.pop(
                    context); // Ferme la boîte de dialogue après suppression
              },
              child: Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }

  // Fonction pour supprimer une recherche
  void _deleteSearch(Annonce annonce) {
    setState(() {
      annonces.remove(annonce);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Recherche supprimée'),
      ),
    );
  }
}

class SavedSearchCard extends StatelessWidget {
  final String title;
  final String details;
  final String? price;
  final VoidCallback onDelete;
  final VoidCallback onTap; // Ajouter une fonction pour gérer les tap

  SavedSearchCard({
    required this.title,
    required this.details,
    required this.price,
    required this.onDelete,
    required this.onTap, // Passer la fonction dans le constructeur
  });

  // @override
  // Widget build(BuildContext context) {
  //   return Card(
  //     margin: EdgeInsets.symmetric(vertical: 8.0),
  //     elevation: 5, // Ajouter une ombre pour plus de profondeur
  //     child: Padding(
  //       padding: EdgeInsets.all(16.0),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Text(
  //             title,
  //             style: TextStyle(
  //               fontSize: 13.0,
  //               fontWeight: FontWeight.bold,
  //               color: Colors.black, // Changer la couleur du titre
  //             ),
  //           ),
  //           SizedBox(height: 8.0),
  //           Text(
  //             details,
  //             style: TextStyle(
  //               fontSize: 12.0,
  //               color: Colors.grey[700],
  //             ),
  //           ),
  //           SizedBox(height: 16.0),
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               Text(
  //                 'Prix: \$${price}',
  //                 style: TextStyle(
  //                   fontSize: 11.0,
  //                   fontWeight: FontWeight.bold,
  //                   color: Colors.grey, // Couleur du prix
  //                 ),
  //               ),
  //               IconButton(
  //                 icon: Icon(Icons.delete, color: Colors.black),
  //                 onPressed: onDelete, // Appel de la fonction de suppression
  //               ),
  //             ],
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // Appeler la fonction onTap
      child: Card(
        margin: EdgeInsets.symmetric(vertical: 8.0),
        elevation: 5, // Ajouter une ombre pour plus de profondeur
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // Changer la couleur du titre
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                details,
                style: TextStyle(
                  fontSize: 12.0,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Prix: \$${price ?? ""}',
                    style: TextStyle(
                      fontSize: 11.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey, // Couleur du prix
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.black),
                    onPressed: onDelete, // Appel de la fonction de suppression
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
