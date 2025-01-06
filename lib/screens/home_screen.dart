import 'package:automoto/models/annonce.dart';
import 'package:automoto/repositories/recentview_repository.dart';
import 'package:automoto/screens/annonce/search_annonce.dart';
import 'package:automoto/themes/code_couleur.dart';
import 'package:automoto/widgets/MotifServices/allMotifWidget.dart';
import 'package:automoto/widgets/SpecialOffertCar/special_offert_car.dart';
import 'package:flutter/material.dart';
import '../models/brand.dart';
import '../repositories/brand_repository.dart';
import '../widgets/home/brand_icon.dart';
import '../widgets/home/car_card.dart';
import '../widgets/home/garage_action_card.dart';
import '../widgets/home/brand_skeleton.dart';
import '../screens/brand/list_brand.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _brandRepository = BrandRepository();
  final _recentVeiwRepository = RecentviewRepository();
  List<Brand> listbrands = [];
  List<Annonce> annonces = [];
  bool isLoading = true;

  bool isLoadingViewRecent = true;

  @override
  void initState() {
    super.initState();
    fetchBrands();
    fetchRecentView();
  }

  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });

    try {
      List<Brand> fetchedBrand = await _brandRepository.fetchBrands();

      // Check if the widget is still mounted before calling setState
      if (mounted) {
        setState(() {
          listbrands = fetchedBrand;
          isLoading = false;
        });
      }
    } catch (error) {
      // Check if the widget is still mounted before calling setState
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des marques : $error'),
        ),
      );
    }
  }

  void fetchRecentView() async {
    setState(() {
      isLoadingViewRecent = true;
    });

    try {
      List<Annonce> fetchedRecent =
          await _recentVeiwRepository.fetchRecentView();

      // Check if the widget is still mounted before calling setState
      if (mounted) {
        setState(() {
          annonces = fetchedRecent;
          isLoadingViewRecent = false;
        });
      }
    } catch (error) {
      // Check if the widget is still mounted before calling setState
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

  @override
  void dispose() {
    // Cleanup resources if needed (e.g., canceling timers, stream subscriptions)
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          // padding: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.only(top: 20, left: 16, right: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: double.infinity, // Prend toute la largeur de l'écran
                  margin: const EdgeInsets.symmetric(
                      horizontal: 5.0), // Marges latérales
                  decoration: BoxDecoration(
                    color: CodeCouleur
                        .lightTheme.primaryColor, // Couleur d'arrière-plan
                    borderRadius: BorderRadius.circular(5.0), // Coins arrondis
                  ),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CodeCouleur.lightTheme
                          .primaryColor, // Correspond à la couleur du container
                      elevation: 0, // Retirer l'ombre
                      padding: const EdgeInsets.symmetric(
                          vertical: 10.0), // Ajustement de la hauteur
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(8.0), // Coins arrondis
                      ),
                    ),
                    // onPressed: () {
                    //   Navigator.push(
                    //     context,
                    //     PageRouteBuilder(
                    //       pageBuilder:
                    //           (context, animation, secondaryAnimation) =>
                    //               SearchAnnonce(),
                    //       transitionsBuilder:
                    //           (context, animation, secondaryAnimation, child) {
                    //         const begin =
                    //             Offset(1.0, 0.0); // Transition depuis la droite
                    //         const end = Offset
                    //             .zero; // Terminaison à la position normale
                    //         const curve =
                    //             Curves.easeInOut; // Courbe d'animation fluide

                    //         var tween = Tween(begin: begin, end: end)
                    //             .chain(CurveTween(curve: curve));
                    //         var offsetAnimation = animation.drive(tween);

                    //         return SlideTransition(
                    //           position: offsetAnimation,
                    //           child: child,
                    //         );
                    //       },
                    //       transitionDuration: const Duration(
                    //           milliseconds: 100), // Durée rapide de transition
                    //     ),
                    //   );
                    // },
                    onPressed: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  SearchAnnonce(),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            const begin =
                                Offset(1.0, 0.0); // Transition depuis la droite
                            const end = Offset
                                .zero; // Terminaison à la position normale
                            const curve =
                                Curves.easeInOut; // Courbe d'animation fluide

                            // Tween pour la translation
                            var tween = Tween(begin: begin, end: end)
                                .chain(CurveTween(curve: curve));
                            var offsetAnimation = animation.drive(tween);

                            // Animation de l'opacité et de l'échelle pour rendre la transition plus fluide
                            var opacityAnimation =
                                Tween(begin: 0.0, end: 1.0).animate(animation);
                            var scaleAnimation =
                                Tween(begin: 0.95, end: 1.0).animate(animation);

                            return SlideTransition(
                              position: offsetAnimation,
                              child: FadeTransition(
                                opacity: opacityAnimation,
                                child: ScaleTransition(
                                  scale: scaleAnimation,
                                  child: child, // La nouvelle page
                                ),
                              ),
                            );
                          },
                          transitionDuration: const Duration(
                              milliseconds: 100), // Durée fluide de transition
                        ),
                      );
                    },

                    icon: const Icon(
                      Icons.search,
                      color: Colors.white, // Couleur de l'icône
                    ),
                    label: const Text(
                      'Lancer la recherche',
                      style: TextStyle(
                        color: Colors.white, // Couleur du texte
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 24),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       'Les services du garages',
              //       style: TextStyle(
              //         fontSize: 16,
              //         fontWeight: FontWeight.bold,
              //         color: Colors.blueGrey[800],
              //       ),
              //     ),
              //   ],
              // ),
              // SizedBox(height: 10),

              // const AllMotifWidget(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Consultés récemment',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey[800],
                    ),
                  ),
                  // TextButton(
                  //     onPressed: () {},
                  //     child: Text('Voir Tout',
                  //         style: TextStyle(color: Colors.blue))),
                ],
              ),
              SizedBox(height: 10),
              // Section Voiture Populaire
              // SizedBox(
              //   height: 250,
              //   child: ListView(
              //     scrollDirection: Axis.horizontal,
              //     children: [
              //       SpecialOfferCard(),
              //     ],
              //   ),
              // ),

              SizedBox(
                height: 250,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: annonces.map((annonce) {
                    // Sécuriser l'accès aux propriétés en utilisant des opérateurs null-aware (?. et ??)
                    return SpecialOfferCard(
                      title: annonce.title ??
                          'Titre indisponible', // Titre par défaut si null
                      description: annonce.description ??
                          'Description non fournie', // Description par défaut si null
                      indicateurDePrix: annonce.indicateur_de_prix ??
                          'Offre équitable', // Offre équitable par défaut si null
                      imageUrl:
                          _getImageUrl(annonce), // Gestion de l'URL d'image
                    );
                  }).toList(),
                ),
              ),

              SizedBox(height: 15),

              // Section Marque
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Marques',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  BrandListScreen(),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            const begin = Offset(1.0, 0.0); // Commence à droite
                            const end = Offset
                                .zero; // Se termine à la position d'origine
                            final tween = Tween(begin: begin, end: end);
                            final offsetAnimation = animation.drive(tween);

                            return SlideTransition(
                              position: offsetAnimation,
                              child: child, // La nouvelle page
                            );
                          },
                        ),
                      );
                    },
                    child: Text(
                      'Voir Tout',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: 10),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: isLoading
                      ? List.generate(
                          5, (index) => BrandSkeleton()) // Affiche 5 skeletons
                      : listbrands
                          .map<Widget>((brand) => BrandIcon(
                                imageUrl: brand.url ?? '',
                                brandName: brand.name ?? '',
                                brandId: brand.id ?? '',
                              ))
                          .toList(),
                ),
              ),
              SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Annonces',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Voir Tout',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              CarCard(), // Utilisation du widget CarCard

              SizedBox(height: 10),

              GarageActionCard(),
            ],
          ),
        ),
      ),
    );
  }

  // Fonction pour gérer l'URL d'image de façon sûre
  String _getImageUrl(Annonce annonce) {
    // Vérifier si l'annonce a un véhicule et si le véhicule a une image URL
    if (annonce.vehicule?.imageUrl?.isNotEmpty ?? false) {
      return annonce
          .vehicule!.imageUrl!; // Retourne l'URL de l'image du véhicule
    } else {
      return 'http://192.168.88.23:8000/storage/images/vehicles/default/default.jpg'; // URL d'image par défaut
    }
  }

  Widget serviceCard(String title, String mechanic, double price, double rating,
      String tag, String imageUrl) {
    return Container(
      width: 200,
      margin: EdgeInsets.symmetric(horizontal: 8),
      child: Card(
        elevation: 4, // Adding elevation for shadow effect
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Service Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 8),

              // Service Information
              Text(
                title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4),
              Text(
                mechanic,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              SizedBox(height: 8),

              // Rating and Price
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 18),
                      SizedBox(width: 2),
                      Text('$rating', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '\$$price',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4),

              // Tag
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.yellow.shade700,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  tag,
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
