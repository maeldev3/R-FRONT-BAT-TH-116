// import 'package:flutter/material.dart';
// import '../../models/brand.dart';
// import '../../repositories/brand_repository.dart';

// class BrandListScreen extends StatefulWidget {
//   @override
//   _BrandListScreenState createState() => _BrandListScreenState();
// }

// class _BrandListScreenState extends State<BrandListScreen> {
//   List<Brand> listbrands = []; // Liste des marques
//   bool isLoading = true; // État de chargement
//   final _brandRepository = BrandRepository();

//   @override
//   void initState() {
//     super.initState();
//     fetchBrands();
//   }

//   void fetchBrands() async {
//     try {
//       List<Brand> fetchedBrands = await _brandRepository.fetchbrandAll();
//       setState(() {
//         listbrands = fetchedBrands; // Met à jour la liste des marques
//         isLoading = false; // Met à jour l'état de chargement
//       });
//     } catch (error) {
//       setState(() {
//         isLoading = false; // Met à jour l'état de chargement en cas d'erreur
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Erreur lors du chargement des marques : $error'),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Liste des Marques'),
//       ),
//       body: isLoading
//           ? Center(
//               child: CircularProgressIndicator()) // Indicateur de chargement
//           : GridView.builder(
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2, // Nombre de colonnes
//                 childAspectRatio: 1, // Aspect ratio pour chaque élément
//                 crossAxisSpacing: 8, // Espacement horizontal
//                 mainAxisSpacing: 8, // Espacement vertical
//               ),
//               itemCount: listbrands.length,
//               itemBuilder: (context, index) {
//                 Brand brand = listbrands[index];
//                 return Card(
//                   elevation: 4, // Élévation de la carte
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       CircleAvatar(
//                         backgroundColor: Colors.grey[200],
//                         radius: 30,
//                         child: brand.url != null
//                             ? ClipOval(
//                                 child: Image.network(
//                                   brand.url!,
//                                   height: 35,
//                                   width: 35,
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (context, error, stackTrace) {
//                                     return Icon(Icons.error,
//                                         size: 35); // Icône d'erreur
//                                   },
//                                 ),
//                               )
//                             : Icon(Icons.image,
//                                 size:
//                                     35), // Icône par défaut // Icône par défaut
//                       ),
//                       SizedBox(height: 8),
//                       Text(
//                         brand.name ?? 'Nom inconnu',
//                         textAlign: TextAlign.center,
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../models/brand.dart';
// import '../../repositories/brand_repository.dart';

// class BrandListScreen extends StatefulWidget {
//   @override
//   _BrandListScreenState createState() => _BrandListScreenState();
// }

// class _BrandListScreenState extends State<BrandListScreen> {
//   List<Brand> listbrands = []; // Liste des marques
//   bool isLoading = true; // État de chargement
//   final _brandRepository = BrandRepository();

//   @override
//   void initState() {
//     super.initState();
//     fetchBrands();
//   }

//   void fetchBrands() async {
//     try {
//       List<Brand> fetchedBrands = await _brandRepository.fetchbrandAll();
//       setState(() {
//         listbrands = fetchedBrands; // Met à jour la liste des marques
//         isLoading = false; // Met à jour l'état de chargement
//       });
//     } catch (error) {
//       setState(() {
//         isLoading = false; // Met à jour l'état de chargement en cas d'erreur
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Erreur lors du chargement des marques : $error'),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Liste des Marques'),
//       ),
//       body: isLoading
//           ? Center(
//               child: CircularProgressIndicator()) // Indicateur de chargement
//           : GridView.builder(
//               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2, // Nombre de colonnes
//                 childAspectRatio: 1, // Aspect ratio pour chaque élément
//                 crossAxisSpacing: 8, // Espacement horizontal
//                 mainAxisSpacing: 8, // Espacement vertical
//               ),
//               itemCount: listbrands.length,
//               itemBuilder: (context, index) {
//                 Brand brand = listbrands[index];
//                 return Center(
//                   // Centrer l'image dans le GridView
//                   child: ClipOval(
//                     child: brand.url != null
//                         ? Image.network(
//                             brand.url!,
//                             height: 100, // Hauteur de l'image
//                             width: 100, // Largeur de l'image
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) {
//                               return Icon(Icons.error,
//                                   size: 100); // Icône d'erreur
//                             },
//                           )
//                         : Icon(Icons.image, size: 100), // Icône par défaut
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../models/brand.dart';
import '../../repositories/brand_repository.dart';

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
                return Center(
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
                            : Icon(Icons.image, size: 100), // Icône par défaut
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
                );
              },
            ),
    );
  }
}
