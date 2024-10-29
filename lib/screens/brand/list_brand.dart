import 'package:flutter/material.dart';
import '../../models/brand.dart';
import '../../repositories/brand_repository.dart';
import './model_vehicule.dart';

class BrandListScreen extends StatefulWidget {
  @override
  _BrandListScreenState createState() => _BrandListScreenState();
}

class _BrandListScreenState extends State<BrandListScreen> {
  List<Brand> listbrands = []; // Liste des marques
  bool isLoading = true; // État de chargement
  final _brandRepository = BrandRepository();

  @override
  void initState() {
    super.initState();
    fetchBrands();
  }

  void fetchBrands() async {
    try {
      List<Brand> fetchedBrands = await _brandRepository.fetchbrandAll();
      setState(() {
        listbrands = fetchedBrands; // Met à jour la liste des marques
        isLoading = false; // Met à jour l'état de chargement
      });
    } catch (error) {
      setState(() {
        isLoading = false; // Met à jour l'état de chargement en cas d'erreur
      });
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
      appBar: AppBar(
        title: Text('Liste des Marques'),
      ),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator()) // Indicateur de chargement
          : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Nombre de colonnes
                childAspectRatio: 1, // Aspect ratio pour chaque élément
                crossAxisSpacing: 8, // Espacement horizontal
                mainAxisSpacing: 8, // Espacement vertical
              ),
              itemCount: listbrands.length,
              itemBuilder: (context, index) {
                Brand brand = listbrands[index];
                // return Center(
                //   child: Column(
                //     mainAxisAlignment: MainAxisAlignment.center,
                //     children: [
                //       ClipOval(
                //         child: brand.url != null
                //             ? Image.network(
                //                 brand.url!,
                //                 height: 100, // Hauteur de l'image
                //                 width: 100, // Largeur de l'image
                //                 fit: BoxFit.cover,
                //                 errorBuilder: (context, error, stackTrace) {
                //                   return Icon(Icons.error,
                //                       size: 100); // Icône d'erreur
                //                 },
                //               )
                //             : Icon(Icons.image, size: 100), // Icône par défaut
                //       ),
                //       SizedBox(
                //           height: 8), // Espacement entre l'image et le texte
                //       Text(
                //         brand.name ?? 'Nom inconnu',
                //         textAlign: TextAlign.center,
                //         style: TextStyle(
                //           fontWeight: FontWeight.bold,
                //           fontSize: 14, // Taille de la police
                //         ),
                //       ),
                //     ],
                //   ),
                // );
                return Center(
                  child: GestureDetector(
                    onTap: () {
                      // Navigator.push(
                      //   context,
                      //   PageRouteBuilder(
                      //     pageBuilder:
                      //         (context, animation, secondaryAnimation) =>
                      //             BrandModelVehiculScreen(),
                      //     transitionsBuilder:
                      //         (context, animation, secondaryAnimation, child) {
                      //       const begin = Offset(1.0, 0.0); // Commence à droite
                      //       const end = Offset
                      //           .zero; // Se termine à la position d'origine
                      //       final tween = Tween(begin: begin, end: end);
                      //       final offsetAnimation = animation.drive(tween);

                      //       return SlideTransition(
                      //         position: offsetAnimation,
                      //         child: child, // La nouvelle page
                      //       );
                      //     },
                      //   ),
                      // );

                      // Navigator.push(
                      //   context,
                      //   PageRouteBuilder(
                      //     pageBuilder:
                      //         (context, animation, secondaryAnimation) =>
                      //             BrandModelVehiculScreen(),
                      //     transitionsBuilder:
                      //         (context, animation, secondaryAnimation, child) {
                      //       // Animation de fondu
                      //       return FadeTransition(
                      //         opacity: animation,
                      //         child: child,
                      //       );
                      //     },
                      //   ),
                      // );

                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  BrandModelVehiculScreen(),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            // Animation de zoom (scale)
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
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipOval(
                          child: brand.url != null
                              ? Image.network(
                                  brand.url!,
                                  height: 100, // Hauteur de l'image
                                  width: 100, // Largeur de l'image
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(Icons.error,
                                        size: 100); // Icône d'erreur
                                  },
                                )
                              : Icon(Icons.image,
                                  size: 100), // Icône par défaut
                        ),
                        SizedBox(
                            height: 8), // Espacement entre l'image et le texte
                        Text(
                          brand.name ?? 'Nom inconnu',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14, // Taille de la police
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
