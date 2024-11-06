// import 'package:flutter/material.dart';
// import '../../models/brand.dart';
// import '../../repositories/brand_repository.dart';
// import './model_vehicule.dart';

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
//                   child: GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         PageRouteBuilder(
//                           pageBuilder:
//                               (context, animation, secondaryAnimation) =>
//                                   BrandModelVehiculScreen(
//                                       brandId: int.parse(brand.id!)),
//                           transitionsBuilder:
//                               (context, animation, secondaryAnimation, child) {
//                             // Animation de zoom (scale)
//                             const begin = 0.0;
//                             const end = 1.0;
//                             const curve = Curves.ease;

//                             var tween = Tween(begin: begin, end: end)
//                                 .chain(CurveTween(curve: curve));
//                             var scaleAnimation = animation.drive(tween);

//                             return ScaleTransition(
//                               scale: scaleAnimation,
//                               child: child,
//                             );
//                           },
//                         ),
//                       );
//                     },
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         ClipOval(
//                           child: brand.url != null
//                               ? Image.network(
//                                   brand.url!,
//                                   height: 100, // Hauteur de l'image
//                                   width: 100, // Largeur de l'image
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (context, error, stackTrace) {
//                                     return Icon(Icons.error,
//                                         size: 100); // Icône d'erreur
//                                   },
//                                 )
//                               : Icon(Icons.image,
//                                   size: 100), // Icône par défaut
//                         ),
//                         SizedBox(
//                             height: 8), // Espacement entre l'image et le texte
//                         Text(
//                           brand.name ?? 'Nom inconnu',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 14, // Taille de la police
//                           ),
//                         ),
//                       ],
//                     ),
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
// import './model_vehicule.dart';

// class BrandListScreen extends StatefulWidget {
//   @override
//   _BrandListScreenState createState() => _BrandListScreenState();
// }

// class _BrandListScreenState extends State<BrandListScreen> {
//   TextEditingController searchController = TextEditingController();
//   List<Brand> listbrands = []; // Liste initiale de marques
//   List<Brand> filteredBrands = []; // Liste filtrée des marques
//   bool isLoading = true; // Indicateur de chargement
//   final _brandRepository = BrandRepository();
//   Map<String, bool> selectedBrands = {};

//   @override
//   void initState() {
//     super.initState();
//     fetchBrands();
//   }

//   void fetchBrands() async {
//     // Exemple : Charger la liste des marques depuis le service
//     List<Brand> fetchedBrands = await _brandRepository.fetchbrandAll();
//     setState(() {
//       listbrands =
//           fetchedBrands; // Mise à jour de la liste de toutes les marques
//       filteredBrands =
//           listbrands; // Initialisation de la liste filtrée avec toutes les marques
//       isLoading = false;
//     });
//   }

//   void filterBrands(String query) {
//     setState(() {
//       if (query.isEmpty) {
//         // Si le champ de recherche est vide, afficher toutes les marques
//         filteredBrands = listbrands;
//       } else {
//         // Filtrer les marques par nom
//         filteredBrands = listbrands
//             .where((brand) =>
//                 brand.name!.toLowerCase().contains(query.toLowerCase()))
//             .toList();
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Liste des Marques'),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: searchController,
//                     onChanged: filterBrands,
//                     decoration: InputDecoration(
//                       hintText: 'Recherche',
//                       prefixIcon: Icon(Icons.search),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       contentPadding:
//                           EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                     ),
//                     style: TextStyle(
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//                 SizedBox(width: 10),
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey[300],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: IconButton(
//                     icon: Icon(Icons.tune, color: Colors.blue),
//                     onPressed: openFilterDialog,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: isLoading
//                 ? Center(
//                     child: CircularProgressIndicator(),
//                   )
//                 : GridView.builder(
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       childAspectRatio: 1,
//                       crossAxisSpacing: 8,
//                       mainAxisSpacing: 8,
//                     ),
//                     itemCount: filteredBrands.length,
//                     itemBuilder: (context, index) {
//                       Brand brand = filteredBrands[index];
//                       return Center(
//                         child: GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               PageRouteBuilder(
//                                 pageBuilder:
//                                     (context, animation, secondaryAnimation) =>
//                                         BrandModelVehiculScreen(
//                                             brandId: int.parse(brand.id!)),
//                                 transitionsBuilder: (context, animation,
//                                     secondaryAnimation, child) {
//                                   const begin = 0.0;
//                                   const end = 1.0;
//                                   const curve = Curves.ease;

//                                   var tween = Tween(begin: begin, end: end)
//                                       .chain(CurveTween(curve: curve));
//                                   var scaleAnimation = animation.drive(tween);

//                                   return ScaleTransition(
//                                     scale: scaleAnimation,
//                                     child: child,
//                                   );
//                                 },
//                               ),
//                             );
//                           },
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               ClipOval(
//                                 child: brand.url != null
//                                     ? Image.network(
//                                         brand.url!,
//                                         height: 100,
//                                         width: 100,
//                                         fit: BoxFit.cover,
//                                         errorBuilder:
//                                             (context, error, stackTrace) {
//                                           return Icon(Icons.error, size: 100);
//                                         },
//                                       )
//                                     : Icon(Icons.image, size: 100),
//                               ),
//                               SizedBox(height: 8),
//                               Text(
//                                 brand.name ?? 'Nom inconnu',
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }

//   void openFilterDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return StatefulBuilder(builder: (context, setState) {
//           return Dialog(
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   TextField(
//                     controller: searchController,
//                     decoration: InputDecoration(
//                       hintText: 'Rechercher une marque',
//                       prefixIcon: Icon(Icons.search),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                     ),
//                   ),
//                   // SizedBox(height: 20),
//                   // Text("Marques Courantes",
//                   //     style: TextStyle(fontWeight: FontWeight.bold)),
//                   // ...fetchedBrands.map((brand) => CheckboxListTile(
//                   //       title: Text(brand),
//                   //       value: selectedBrands[brand],
//                   //       onChanged: (bool? value) {
//                   //         setState(() {
//                   //           selectedBrands[brand] = value ?? false;
//                   //           fetchBrands();
//                   //         });
//                   //       },
//                   //     )),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       TextButton(
//                         onPressed: () {
//                           setState(() {
//                             // selectedBrands.updateAll((key, value) => false);
//                             // _filterBrands();
//                           });
//                         },
//                         child: Text("Effacer"),
//                       ),
//                       // ElevatedButton(
//                       //   onPressed: () {
//                       //     Navigator.of(context).pop();
//                       //     // _filterBrands();
//                       //   },
//                       //   child: Text(
//                       //       "Valider (${selectedBrands.values.where((v) => v).length})"),
//                       //   style: ElevatedButton.styleFrom(
//                       //     backgroundColor: Colors.orange,
//                       //   ),
//                       // ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           );
//         });
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../models/brand.dart';
// import '../../repositories/brand_repository.dart';
// import './model_vehicule.dart';

// class BrandListScreen extends StatefulWidget {
//   @override
//   _BrandListScreenState createState() => _BrandListScreenState();
// }

// class _BrandListScreenState extends State<BrandListScreen> {
//   TextEditingController searchController = TextEditingController();
//   List<Brand> listbrands = []; // Liste initiale de marques
//   List<Brand> filteredBrands = []; // Liste filtrée des marques
//   bool isLoading = true; // Indicateur de chargement
//   final _brandRepository = BrandRepository();
//   Map<String, bool> selectedBrands =
//       {}; // Map pour suivre les marques sélectionnées

//   @override
//   void initState() {
//     super.initState();
//     fetchBrands();
//   }

//   void fetchBrands() async {
//     // Charger la liste des marques depuis le service
//     List<Brand> fetchedBrands = await _brandRepository.fetchbrandAll();
//     setState(() {
//       listbrands = fetchedBrands;
//       filteredBrands = listbrands;
//       selectedBrands = {for (var brand in fetchedBrands) brand.name!: false};
//       isLoading = false;
//     });
//   }

//   void filterBrands(String query) {
//     setState(() {
//       if (query.isEmpty) {
//         filteredBrands = listbrands.where((brand) {
//           return selectedBrands[brand.name!] ?? false;
//         }).toList();
//       } else {
//         filteredBrands = listbrands.where((brand) {
//           return brand.name!.toLowerCase().contains(query.toLowerCase()) &&
//               (selectedBrands[brand.name!] ?? false);
//         }).toList();
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Liste des Marques'),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: searchController,
//                     onChanged: filterBrands,
//                     decoration: InputDecoration(
//                       hintText: 'Recherche',
//                       prefixIcon: Icon(Icons.search),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       contentPadding:
//                           EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                     ),
//                     style: TextStyle(
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//                 SizedBox(width: 10),
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey[300],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: IconButton(
//                     icon: Icon(Icons.tune, color: Colors.blue),
//                     onPressed: openFilterDialog,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: isLoading
//                 ? Center(
//                     child: CircularProgressIndicator(),
//                   )
//                 : GridView.builder(
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       childAspectRatio: 1,
//                       crossAxisSpacing: 8,
//                       mainAxisSpacing: 8,
//                     ),
//                     itemCount: filteredBrands.length,
//                     itemBuilder: (context, index) {
//                       Brand brand = filteredBrands[index];
//                       return Center(
//                         child: GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               PageRouteBuilder(
//                                 pageBuilder:
//                                     (context, animation, secondaryAnimation) =>
//                                         BrandModelVehiculScreen(
//                                             brandId: int.parse(brand.id!)),
//                                 transitionsBuilder: (context, animation,
//                                     secondaryAnimation, child) {
//                                   const begin = 0.0;
//                                   const end = 1.0;
//                                   const curve = Curves.ease;

//                                   var tween = Tween(begin: begin, end: end)
//                                       .chain(CurveTween(curve: curve));
//                                   var scaleAnimation = animation.drive(tween);

//                                   return ScaleTransition(
//                                     scale: scaleAnimation,
//                                     child: child,
//                                   );
//                                 },
//                               ),
//                             );
//                           },
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               ClipOval(
//                                 child: brand.url != null
//                                     ? Image.network(
//                                         brand.url!,
//                                         height: 100,
//                                         width: 100,
//                                         fit: BoxFit.cover,
//                                         errorBuilder:
//                                             (context, error, stackTrace) {
//                                           return Icon(Icons.error, size: 100);
//                                         },
//                                       )
//                                     : Icon(Icons.image, size: 100),
//                               ),
//                               SizedBox(height: 8),
//                               Text(
//                                 brand.name ?? 'Nom inconnu',
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }

//   void openFilterDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return StatefulBuilder(builder: (context, setState) {
//           return Dialog(
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: SingleChildScrollView(
//                 // Ajout du défilement vertical
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     TextField(
//                       controller: searchController,
//                       decoration: InputDecoration(
//                         hintText: 'Rechercher une marque',
//                         prefixIcon: Icon(Icons.search),
//                         filled: true,
//                         fillColor: Colors.grey[200],
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                       onChanged: filterBrands,
//                     ),
//                     SizedBox(height: 20),
//                     Text("Marques",
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//                     ...listbrands.map((brand) => CheckboxListTile(
//                           title: Text(brand.name ?? 'Nom inconnu'),
//                           value: selectedBrands[brand.name],
//                           onChanged: (bool? value) {
//                             setState(() {
//                               selectedBrands[brand.name!] = value ?? false;
//                             });
//                             filterBrands(searchController.text);
//                           },
//                         )),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         TextButton(
//                           onPressed: () {
//                             setState(() {
//                               selectedBrands.updateAll((key, value) => false);
//                             });
//                             filterBrands(searchController.text);
//                           },
//                           child: Text("Effacer"),
//                         ),
//                         ElevatedButton(
//                           onPressed: () {
//                             Navigator.of(context).pop();
//                             filterBrands(searchController.text);
//                           },
//                           child: Text(
//                               "Valider (${selectedBrands.values.where((v) => v).length})"),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.orange,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         });
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../models/brand.dart';
// import '../../repositories/brand_repository.dart';
// import './model_vehicule.dart';

// class BrandListScreen extends StatefulWidget {
//   @override
//   _BrandListScreenState createState() => _BrandListScreenState();
// }

// class _BrandListScreenState extends State<BrandListScreen> {
//   TextEditingController searchController = TextEditingController();
//   List<Brand> listbrands = []; // Liste initiale de marques
//   List<Brand> filteredBrands = []; // Liste filtrée des marques
//   bool isLoading = true; // Indicateur de chargement
//   final _brandRepository = BrandRepository();
//   Map<String, bool> selectedBrands = {};

//   @override
//   void initState() {
//     super.initState();
//     fetchBrands();
//   }

//   void fetchBrands() async {
//     // Exemple : Charger la liste des marques depuis le service
//     List<Brand> fetchedBrands = await _brandRepository.fetchbrandAll();
//     setState(() {
//       listbrands =
//           fetchedBrands; // Mise à jour de la liste de toutes les marques
//       filteredBrands =
//           listbrands; // Initialisation de la liste filtrée avec toutes les marques
//       selectedBrands = {for (var brand in fetchedBrands) brand.name!: false};
//       isLoading = false;
//     });
//   }

// void filterBrands(String query) {
//   setState(() {
//     if (query.isEmpty) {
//       // Si le champ de recherche est vide, afficher toutes les marques
//       filteredBrands = listbrands;
//     } else {
//       // Filtrer les marques par nom
//       filteredBrands = listbrands
//           .where((brand) =>
//               brand.name!.toLowerCase().contains(query.toLowerCase()))
//           .toList();

//     }
//   });
// }

//   // void filterBrands(String query) {
//   //   setState(() {
//   //     if (query.isEmpty) {
//   //       filteredBrands = listbrands.where((brand) {
//   //         return selectedBrands[brand.name!] ?? false;
//   //       }).toList();
//   //     } else {
//   // filteredBrands = listbrands.where((brand) {
//   //   return brand.name!.toLowerCase().contains(query.toLowerCase()) &&
//   //       (selectedBrands[brand.name!] ?? false);
//   // }).toList();
//   //     }
//   //   });
//   // }

//   // void filterBrands(String query) {
//   //   setState(() {
//   //     // Filtrer les marques selon la recherche et la sélection
//   //     filteredBrands = listbrands.where((brand) {
//   //       // Filtrer par nom si une recherche est effectuée
//   //       bool matchesQuery = query.isEmpty ||
//   //           brand.name!.toLowerCase().contains(query.toLowerCase());
//   //       // Vérifier que la marque est sélectionnée
//   //       bool isSelected = selectedBrands[brand.name!] ?? false;

//   //       // Retourne vrai si les deux conditions sont satisfaites
//   //       return matchesQuery && isSelected;
//   //     }).toList();
//   //   });
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Liste des Marques'),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: searchController,
//                     onChanged: filterBrands,
//                     decoration: InputDecoration(
//                       hintText: 'Recherche',
//                       prefixIcon: Icon(Icons.search),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                         borderSide: BorderSide.none,
//                       ),
//                       contentPadding:
//                           EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                     ),
//                     style: TextStyle(
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),
//                 SizedBox(width: 10),
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.grey[300],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: IconButton(
//                     icon: Icon(Icons.tune, color: Colors.blue),
//                     onPressed: openFilterDialog,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: isLoading
//                 ? Center(
//                     child: CircularProgressIndicator(),
//                   )
//                 : GridView.builder(
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       childAspectRatio: 1,
//                       crossAxisSpacing: 8,
//                       mainAxisSpacing: 8,
//                     ),
//                     itemCount: filteredBrands.length,
//                     itemBuilder: (context, index) {
//                       Brand brand = filteredBrands[index];
//                       return Center(
//                         child: GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               PageRouteBuilder(
//                                 pageBuilder:
//                                     (context, animation, secondaryAnimation) =>
//                                         BrandModelVehiculScreen(
//                                             brandId: int.parse(brand.id!)),
//                                 transitionsBuilder: (context, animation,
//                                     secondaryAnimation, child) {
//                                   const begin = 0.0;
//                                   const end = 1.0;
//                                   const curve = Curves.ease;

//                                   var tween = Tween(begin: begin, end: end)
//                                       .chain(CurveTween(curve: curve));
//                                   var scaleAnimation = animation.drive(tween);

//                                   return ScaleTransition(
//                                     scale: scaleAnimation,
//                                     child: child,
//                                   );
//                                 },
//                               ),
//                             );
//                           },
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               ClipOval(
//                                 child: brand.url != null
//                                     ? Image.network(
//                                         brand.url!,
//                                         height: 100,
//                                         width: 100,
//                                         fit: BoxFit.cover,
//                                         errorBuilder:
//                                             (context, error, stackTrace) {
//                                           return Icon(Icons.error, size: 100);
//                                         },
//                                       )
//                                     : Icon(Icons.image, size: 100),
//                               ),
//                               SizedBox(height: 8),
//                               Text(
//                                 brand.name ?? 'Nom inconnu',
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }

//   void openFilterDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return StatefulBuilder(builder: (context, setState) {
//           return Dialog(
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: SingleChildScrollView(
//                 // Ajout du défilement vertical
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     TextField(
//                       controller: searchController,
//                       decoration: InputDecoration(
//                         hintText: 'Rechercher une marque',
//                         prefixIcon: Icon(Icons.search),
//                         filled: true,
//                         fillColor: Colors.grey[200],
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                       onChanged: filterBrands,
//                     ),
//                     SizedBox(height: 20),
//                     Text("Marques",
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//                     ...listbrands.map((brand) => CheckboxListTile(
//                           title: Text(brand.name ?? 'Nom inconnu'),
//                           value: selectedBrands[brand.name],
//                           onChanged: (bool? value) {
//                             setState(() {
//                               selectedBrands[brand.name!] = value ?? false;
//                             });
//                             filterBrands(searchController.text);
//                           },
//                         )),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         TextButton(
//                           onPressed: () {
//                             setState(() {
//                               selectedBrands.updateAll((key, value) => false);
//                             });
//                             filterBrands(searchController.text);
//                           },
//                           child: Text("Effacer"),
//                         ),
//                         ElevatedButton(
//                           onPressed: () {
//                             Navigator.of(context).pop();
//                             filterBrands(searchController.text);
//                           },
//                           child: Text(
//                               "Valider (${selectedBrands.values.where((v) => v).length})"),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.orange,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         });
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../models/brand.dart';
import '../../repositories/brand_repository.dart';
import './model_vehicule.dart';

class BrandListScreen extends StatefulWidget {
  @override
  _BrandListScreenState createState() => _BrandListScreenState();
}

class _BrandListScreenState extends State<BrandListScreen> {
  TextEditingController searchController = TextEditingController();
  TextEditingController searchControllerFiltre = TextEditingController();
  List<Brand> listbrands = []; // Liste initiale de marques
  List<Brand> filteredBrands = []; // Liste filtrée des marques
  // List<Brand> filteredBrands =
  //     List.from(listbrands); // Initialisation avec toutes les marques

  bool isLoading = true; // Indicateur de chargement
  final _brandRepository = BrandRepository();
  Map<String, bool> selectedBrands = {}; // Liste des marques sélectionnées

  @override
  void initState() {
    super.initState();
    fetchBrands();
  }

  void fetchBrands() async {
    // Exemple : Charger la liste des marques depuis le service
    List<Brand> fetchedBrands = await _brandRepository.fetchbrandAll();
    setState(() {
      listbrands =
          fetchedBrands; // Mise à jour de la liste de toutes les marques
      filteredBrands =
          listbrands; // Initialisation de la liste filtrée avec toutes les marques
      selectedBrands = {
        for (var brand in fetchedBrands) brand.name!: false
      }; // Initialiser les marques sélectionnées
      isLoading = false;
    });
  }

  // Fonction de filtrage combinée : recherche globale + filtre checkbox
  void filterBrands(String query) {
    setState(() {
      filteredBrands = listbrands.where((brand) {
        // 1. Filtrer par nom si une recherche est effectuée
        bool matchesQuery = query.isEmpty ||
            brand.name!.toLowerCase().contains(query.toLowerCase());

        // 2. Filtrer selon si la marque est sélectionnée
        bool isSelected = selectedBrands[brand.name!] ?? false;

        // Retourner vrai si les deux conditions sont satisfaites
        return matchesQuery;
      }).toList();
    });
  }

  void filterBrandsPop(String query) {
    setState(() {
      filteredBrands = listbrands.where((brand) {
        // 1. Filtrer par nom si une recherche est effectuée
        bool matchesQuery = query.isEmpty ||
            brand.name!.toLowerCase().contains(query.toLowerCase());

        // 2. Filtrer selon si la marque est sélectionnée
        bool isSelected = selectedBrands[brand.name!] ?? false;

        // Retourner vrai si les deux conditions sont satisfaites
        return isSelected;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Liste des Marques'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed:
                resetFilters, // Réinitialiser les filtres lorsque l'icône est cliquée
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    onChanged:
                        filterBrands, // Appliquer le filtrage à chaque changement
                    decoration: InputDecoration(
                      hintText: 'Recherche',
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                    ),
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.tune, color: Colors.blue),
                    onPressed: openFilterDialog, // Ouvrir la fenêtre de filtre
                  ),
                  // child: isLoading
                  //     ? _buildSkeletonFilter() // Affiche le skeleton pendant le chargement
                  //     : IconButton(
                  //         icon: Icon(Icons.tune, color: Colors.blue),
                  //         onPressed:
                  //             openFilterDialog, // Ouvrir la fenêtre de filtre
                  //       ),
                ),
              ],
            ),
          ),
          Expanded(
            child: isLoading
                ? Center(child: CircularProgressIndicator())
                : GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: filteredBrands.length,
                    itemBuilder: (context, index) {
                      Brand brand = filteredBrands[index];
                      return Center(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation, secondaryAnimation) =>
                                        BrandModelVehiculScreen(
                                            brandId: int.parse(brand.id!)),
                                transitionsBuilder: (context, animation,
                                    secondaryAnimation, child) {
                                  const begin = 0.0;
                                  const end = 1.0;
                                  const curve = Curves.ease;

                                  var tween = Tween(begin: begin, end: end)
                                      .chain(CurveTween(curve: curve));
                                  var scaleAnimation = animation.drive(tween);

                                  return ScaleTransition(
                                      scale: scaleAnimation, child: child);
                                },
                              ),
                            );
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ClipOval(
                                child: brand.url != null
                                    ? Image.network(brand.url!,
                                        height: 100,
                                        width: 100,
                                        fit: BoxFit.cover, errorBuilder:
                                            (context, error, stackTrace) {
                                        return Icon(Icons.error, size: 100);
                                      })
                                    : Icon(Icons.image, size: 100),
                              ),
                              SizedBox(height: 8),
                              Text(brand.name ?? 'Nom inconnu',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void resetFilters() {
    setState(() {
      searchController.clear(); // Réinitialiser la recherche
      filteredBrands = listbrands; // Réinitialiser les marques filtrées
      selectedBrands
          .updateAll((key, value) => false); // Réinitialiser les cases à cocher
    });
  }

  Widget _buildSkeletonFilter() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  void openFilterDialog() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, setState) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Champ de recherche
                  TextField(
                    controller: searchControllerFiltre,
                    // onChanged: filterBrands,
                    onChanged: (String value) {
                      // Applique le filtrage à chaque changement
                      filterBrandsPopSearch(value, setState);
                    },
                    decoration: InputDecoration(
                      hintText: 'Rechercher une marque',
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  // Titre "Marques"
                  Text("Marques",
                      style: TextStyle(fontWeight: FontWeight.bold)),

                  ...listbrands.map((brand) => CheckboxListTile(
                        title:
                            Text('${brand.name} (${brand.views_count ?? 0})'),
                        value: selectedBrands[brand.name],
                        onChanged: (bool? value) {
                          setState(() {
                            selectedBrands[brand.name!] = value ?? false;
                          });
                          filterBrandsPop(searchController
                              .text); // Appliquer le filtrage après modification
                        },
                      )),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Bouton "Effacer" pour réinitialiser les filtres
                      TextButton(
                        onPressed: () {
                          setState(() {
                            selectedBrands.updateAll((key, value) =>
                                false); // Réinitialiser les filtres
                          });
                          filterBrandsPop(searchController.text);
                        },
                        child: Text("Effacer"),
                      ),
                      // Bouton "Valider" pour appliquer les filtres
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Fermer le Bottom Sheet
                          filterBrandsPop(searchController
                              .text); // Appliquer le filtrage lors de la validation
                        },
                        child: Text(
                            "Valider (${selectedBrands.values.where((v) => v).length})"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
      },
    );
  }

  void filterBrandsPopSearch(String query, StateSetter setState) {
    setState(() {
      // Filtrer les marques en fonction du texte de recherche
      if (query.isEmpty) {
        // Si la recherche est vide, montrer toutes les marques
        filteredBrands = listbrands;
      } else {
        filteredBrands = listbrands.where((brand) {
          return brand.name != null &&
              brand.name!.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }
}

// Méthode pour générer un Skeleton Loader
Widget _buildSkeletonLoader() {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      children: [
        // Un cercle pour l'avatar
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 10),
        // Un rectangle pour le texte
        Container(
          width: 200,
          height: 12,
          color: Colors.grey[300],
        ),
      ],
    ),
  );
}
