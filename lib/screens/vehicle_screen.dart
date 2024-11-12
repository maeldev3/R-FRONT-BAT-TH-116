import 'package:automoto/screens/brand/list_brand.dart';
import 'package:flutter/material.dart';
import '../repositories/vehicle_repository.dart';
import '../models/vehicle.dart';
import './vehicule/VehicleDetailScreen.dart';
import '../repositories/brand_repository.dart';
import '../models/brand.dart';
import '../widgets/vehucle/list/menu_floating.dart';
import '../../config.dart';
import '../screens/vehicule/list_vehicule.dart';
import '../../widgets/vehucle/list/vehicle_item.dart';
import '../widgets/vehucle/list/skeleton_loading.dart';
import '../widgets/vehucle/list/brand_skeleton.dart';
import '../screens/brand/model_vehicule.dart';

class VehicleScreen extends StatefulWidget {
  const VehicleScreen({Key? key}) : super(key: key);

  @override
  _VehicleScreenState createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
  final VehicleRepository vehicleRepository = VehicleRepository();
  List<Vehicle> vehicles = [];
  bool isLoading = true;
  bool isBrandLoading =
      true; // Nouvelle variable pour le chargement des marques

  final _brandRepository = BrandRepository();
  List<Brand> listbrands = [];

  @override
  void initState() {
    super.initState();
    fetchVehicles();
    fetchBrands();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void fetchVehicles() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Vehicle> fetchedVehicles = await vehicleRepository.fetchVehicles();
      setState(() {
        vehicles = fetchedVehicles;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des véhicules : $error'),
        ),
      );
    }
  }

  void fetchBrands() async {
    setState(() {
      isBrandLoading = true; // Commence le chargement des marques
    });
    try {
      List<Brand> fetchedBrand = await _brandRepository.fetchBrands();
      setState(() {
        listbrands = fetchedBrand;
        print(
            'Liste des marques: ${listbrands.map((brand) => brand.name).toList()}');
        isBrandLoading = false; // Fin du chargement des marques
      });
    } catch (error) {
      setState(() {
        isBrandLoading = false; // En cas d'erreur, arrêtez le chargement
      });
      print('Erreur lors du chargement des marques : $error');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des marques : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        // Utilisez Stack pour superposer le menu radial
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Brand Section
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Text(
                //       'Marques',
                //       style: TextStyle(
                //         fontSize: 18,
                //         fontWeight: FontWeight.bold,
                //       ),
                //     ),
                //   ],
                // ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Marques',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Naviguer vers la page BrandIconAll
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //       builder: (context) => BrandListScreen()),
                        // );
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder:
                                (context, animation, secondaryAnimation) =>
                                    BrandListScreen(),
                            transitionsBuilder: (context, animation,
                                secondaryAnimation, child) {
                              const begin =
                                  Offset(1.0, 0.0); // Commence à droite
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
                          fontSize: 14,
                          color: Colors.blue,
                        ),
                      ),
                    )
                  ],
                ),

                SizedBox(height: 10),

                if (isBrandLoading)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List.generate(5, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(
                              right: 16), // Espacement entre les BrandSkeleton
                          child: BrandSkeleton(),
                        );
                      }),
                    ),
                  )
                else
                  // Affiche les marques réelles si le chargement est terminé
                  _buildBrandFilter(),

                SizedBox(height: 20),

                // Top Rated Section
                _buildSectionTitle('Voiture', () {}),
                SizedBox(height: 10),

                if (isLoading)
                  // Affichage de l'état de chargement
                  Column(
                    children:
                        List.generate(3, (index) => const SkeletonLoading()),
                  )
                else if (vehicles.isEmpty)
                  Column(
                    children:
                        List.generate(3, (index) => const SkeletonLoading()),
                  )
                else
                  ...vehicles
                      .map((vehicle) => VehicleItem(vehicle: vehicle))
                      .toList(),

                SizedBox(height: 20),

                // Luxury Cars Section
                _buildSectionTitle('Auto Moto', () {}),
                _buildLuxuryVehicleList(),
              ],
            ),
          ),
          Positioned(
            bottom: 10,
            right: 10,
            child: MenuFloatingButton(),
          ),
        ],
      ),
    );
  }

  // Helper widget for section titles
  Widget _buildSectionTitle(String title, VoidCallback onSeeAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: () {
            // Utiliser PageRouteBuilder pour appliquer la transition
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    const ListVehicleScreen(),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                  const begin = Offset(0.0, 1.0); // Commence en bas
                  const end = Offset.zero; // Se termine à la position d'origine
                  const curve = Curves.ease;

                  final tween = Tween(begin: begin, end: end);
                  final curvedAnimation = CurvedAnimation(
                    parent: animation,
                    curve: curve,
                  );

                  return SlideTransition(
                    position: tween.animate(curvedAnimation),
                    child: child, // La nouvelle page
                  );
                },
              ),
            );
          },
          child: Text(
            'Voir Tout',
            style: TextStyle(
              color: Colors.blue,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  // Widget _buildBrandFilter() {
  //   return SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     child: Row(
  //       children: [
  //         // Ajoutez le bouton "All" ici
  //         _buildAllButton(),
  //         SizedBox(width: 16), // Espacement entre "All" et les marques
  //         ...listbrands.map<Widget>((brand) {
  //           return Row(
  //             children: [
  //               _buildBrandButton(brand.url ?? '', brand.name ?? ''),
  //               SizedBox(width: 16), // Espacement entre les marques
  //             ],
  //           );
  //         }).toList(),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildBrandFilter() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildAllButton(),
          SizedBox(width: 16),
          ...listbrands.map<Widget>((brand) {
            return Row(
              children: [
                Builder(
                  builder: (context) => InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  BrandModelVehiculScreen(
                                      brandId: int.parse(brand.id!)),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            const begin = 0.0;
                            const end = 1.0;
                            const curve = Curves.ease;

                            var tween = Tween(begin: begin, end: end)
                                .chain(CurveTween(curve: curve));
                            var scaleAnimation = animation.drive(tween);

                            return ScaleTransition(
                              scale: scaleAnimation,
                              child: child,
                            );
                          },
                        ),
                      );
                    },
                    child: _buildBrandButton(brand.url ?? '', brand.name ?? ''),
                  ),
                ),
                SizedBox(width: 16),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildAllButton() {
    return ElevatedButton(
      onPressed: () {
        // Action à réaliser lors du clic sur le bouton "All"
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue, // Couleur de fond bleu
        foregroundColor: Colors.white, // Couleur du texte
        elevation: 0, // Élévation
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // Arrondi des coins
        ),
      ),
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: 12), // Espacement horizontal
        child: Text(
          'Tous', // Texte du bouton
          style: TextStyle(
            fontSize: 16, // Taille du texte
            fontWeight: FontWeight.bold, // Gras
          ),
        ),
      ),
    );
  }

  Widget _buildBrandButton(String imageUrl, String name) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[200], // Couleur de fond
        foregroundColor: Colors.black, // Couleur du texte
        elevation: 0, // Élévation
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // Arrondi des coins
        ),
      ),
      child: Row(
        mainAxisSize:
            MainAxisSize.min, // Pour que le bouton prenne la taille du contenu
        children: [
          // Afficher l'image de la marque
          CircleAvatar(
            backgroundColor: Colors.grey[200], // Couleur de fond de l'avatar
            radius: 20, // Taille du cercle
            child: ClipOval(
              child: Image.network(
                imageUrl,
                height: 30, // Hauteur de l'image
                width: 30, // Largeur de l'image
                fit: BoxFit.cover, // Ajustement de l'image
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.error, size: 30);
                },
              ),
            ),
          ),
          SizedBox(width: 2), // Espacement entre l'image et le nom
          Text(
            name,
            style: TextStyle(
              fontSize: 16, // Taille du texte
              fontWeight: FontWeight.bold, // Gras
            ),
          ),
        ],
      ),
    );
  }

// Liste des véhicules de luxe
  Widget _buildLuxuryVehicleList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildVehicleItemLuxeCard(AppConfig.defaultvehicule, 'x'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.defaultmotos, 'q'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.defaultvehicule, 'q'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.defaultvehicule, 'q'),
          SizedBox(width: 10),
        ],
      ),
    );
  }

// Fonction pour construire l'élément de carte de véhicule de luxe
  Widget _buildVehicleItemLuxeCard(String imageUrl, vehicle) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image de la voiture
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              height: 120,
              width: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  AppConfig.defaultvehicule,
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          SizedBox(width: 10),
          // Icône de favoris
          Icon(Icons.favorite_border),
        ],
      ),
    );
  }
}
