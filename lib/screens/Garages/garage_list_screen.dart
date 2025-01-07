import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/screens/Garages/filtre_garages.dart';
import 'package:automoto/screens/Location/location.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/widgets/Garages/AllGarages/all_garages.dart';
import 'package:automoto/widgets/Garages/AllGarages/map_garage.dart';
import 'package:automoto/widgets/Garages/menu_floating_garage.dart';
import 'package:flutter/material.dart';
import 'package:automoto/screens/Garages/garage_detail_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/Garages/AllGarages/garage_skeleton.dart';

class GaragesListScreen extends StatefulWidget {
  const GaragesListScreen({super.key});

  @override
  State<GaragesListScreen> createState() => _GaragesListScreenState();
}

class _GaragesListScreenState extends State<GaragesListScreen> {
  late Future<List<Garage>> futureGarages;
  List<Garage> allGarages = [];
  List<Garage> filteredGarages = [];
  TextEditingController _searchController = TextEditingController();

  // late Future<List<Garage>> futureGarages;

  @override
  void initState() {
    super.initState();
    futureGarages = GaragesService().fetchAllGarages();
    futureGarages.then((garages) {
      setState(() {
        allGarages = garages;
        filteredGarages =
            allGarages; // Initialiser filteredGarages avec tous les garages
      });
    });

    // Ajouter l'écouteur sur le champ de recherche
    _searchController.addListener(_filterGarages);
  }

  void _filterGarages() {
    setState(() {
      filteredGarages = allGarages
          .where((garage) =>
              garage.name != null &&
              garage.name!
                  .toLowerCase()
                  .contains(_searchController.text.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterGarages);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2000,
      child: Column(
        children: [
          // Padding(
          //   padding:
          //       EdgeInsets.only(left: 15, top: 15, right: 15, bottom: 10),
          //   child: TextField(
          //     controller: _searchController,
          //     decoration: InputDecoration(
          //       labelText: 'Rechercher un garage',
          //       prefixIcon: Icon(Icons.search),
          //       filled: true,
          //       fillColor: Colors.white,
          //       border: OutlineInputBorder(
          //         borderRadius: BorderRadius.circular(12),
          //         borderSide: BorderSide.none,
          //       ),
          //     ),
          //   ),
          // ),

          Row(
            children: [
              Expanded(
                child: Padding(
                  padding:
                      EdgeInsets.only(left: 15, top: 15, right: 10, bottom: 10),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      labelText: 'Rechercher un garage',
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 15, top: 15),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            GaragefiltreListScreen(),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          var fadeAnimation =
                              Tween(begin: 0.0, end: 1.0).animate(animation);
                          var slideAnimation =
                              Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
                                  .chain(CurveTween(curve: Curves.easeInOut))
                                  .animate(animation);

                          return FadeTransition(
                            opacity: fadeAnimation,
                            child: SlideTransition(
                                position: slideAnimation, child: child),
                          );
                        },
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 3), // Décalage de l'ombre
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.filter_list,
                      color:
                          Colors.green, // Personnalisez la couleur de l'icône
                    ),
                  ),
                ),
              ),
            ],
          ),

          Expanded(
            child: FutureBuilder<List<Garage>>(
              future: futureGarages,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.0),
                      child: SingleChildScrollView(
                        child: Column(
                          children: List.generate(
                              2, (index) => const GarageSkeleton()),
                        ),
                      ),
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text("Erreur de chargement : ${snapshot.error}"),
                  );
                } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                  return ListView.builder(
                    itemCount: filteredGarages!.length,
                    itemBuilder: (context, index) {
                      final garage = filteredGarages[index];

                      return GestureDetector(
                        onTap: () {},
                        child: Container(
                          margin: EdgeInsets.all(10),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(
                              Radius.circular(10),
                            ),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.grey,
                                  spreadRadius: 4,
                                  blurRadius: 6,
                                  offset: Offset(0, 3))
                            ],
                          ),
                          child: Column(
                            children: [
                              Card(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Stack(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                PageRouteBuilder(
                                                  pageBuilder: (context,
                                                          animation,
                                                          secondaryAnimation) =>
                                                      GarageDetailScreen(
                                                          garage: garage),
                                                  transitionsBuilder: (context,
                                                      animation,
                                                      secondaryAnimation,
                                                      child) {
                                                    var fadeAnimation = Tween(
                                                            begin: 0.0,
                                                            end: 1.0)
                                                        .animate(animation);
                                                    var slideAnimation = Tween(
                                                            begin: Offset(
                                                                1.0, 0.0),
                                                            end: Offset.zero)
                                                        .chain(CurveTween(
                                                            curve: Curves
                                                                .easeInOut))
                                                        .animate(animation);

                                                    return FadeTransition(
                                                      opacity: fadeAnimation,
                                                      child: SlideTransition(
                                                          position:
                                                              slideAnimation,
                                                          child: child),
                                                    );
                                                  },
                                                ),
                                              );
                                            },
                                            child: Stack(
                                              children: [
                                                // Image du garage ou squelette
                                                Container(
                                                  height: 200,
                                                  width: double.infinity,
                                                  child: garage
                                                          .images.isNotEmpty
                                                      ? Image.network(
                                                          garage.images[0].url,
                                                          fit: BoxFit.cover,
                                                          errorBuilder:
                                                              (context, error,
                                                                  stackTrace) {
                                                            return _buildGarageSkeleton(); // Widget de fallback
                                                          },
                                                        )
                                                      : _buildGarageSkeleton(),
                                                ),

                                                // Bouton favori
                                                Positioned(
                                                  top: 5,
                                                  right: -15,
                                                  child: MaterialButton(
                                                    color: Colors.white,
                                                    shape: const CircleBorder(),
                                                    onPressed: () {
                                                      // Ajoutez votre logique pour le bouton favori ici
                                                    },
                                                    child: const Icon(
                                                      Icons
                                                          .favorite_outline_rounded,
                                                      color: Colors.green,
                                                      size: 20,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 15,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            (garage.name ?? ""),
                                            style: GoogleFonts.nunito(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          // Text(
                                          //   (garage.speciality ?? 'Aucun Spécialité'),
                                          //   style: GoogleFonts.nunito(
                                          //       fontSize: 16,
                                          //       fontWeight: FontWeight.bold),
                                          // ),
                                          // Icon(
                                          //   Icons
                                          //       .place, // Remplacez cette ligne avec l'icône que vous voulez
                                          //   size: 24.0,
                                          //   color: Colors
                                          //       .blue, // Vous pouvez changer la couleur ici
                                          // ),

                                          if (garage.latitude != null &&
                                              garage.longitude != null &&
                                              garage.latitude != 0.0 &&
                                              garage.longitude != 0.0)
                                            GestureDetector(
                                              onTap: () {
                                                showDialog(
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) {
                                                    return StaticMapDialog(
                                                      title: 'Localisation',
                                                      message:
                                                          'Voici une carte statique de l\'emplacement.',
                                                      latitude:
                                                          garage.latitude!,
                                                      longitude: garage
                                                          .longitude!, // Longitude de Paris
                                                    );
                                                  },
                                                );
                                              },
                                              child: Icon(
                                                Icons.place,
                                                size: 24.0,
                                                color: Colors.red,
                                              ),
                                            ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 16,
                                      ),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              (garage.address ?? ""),
                                              style: GoogleFonts.nunito(
                                                fontSize: 14,
                                                color: Colors.grey[700],
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.phone,
                                                color: Colors.green,
                                                size: 14,
                                              ),
                                              Text(
                                                (garage.phone ??
                                                    "Aucun Téléphone"),
                                                style: GoogleFonts.nunito(
                                                  fontSize: 14,
                                                  color: Colors.grey[500],
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              )
                                            ],
                                          ),
                                          SizedBox(
                                            height: 10,
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.star,
                                            size: 15,
                                            color: const Color.fromARGB(
                                                255, 235, 133, 38),
                                          ),
                                          Icon(
                                            Icons.star,
                                            size: 15,
                                            color: const Color.fromARGB(
                                                255, 235, 133, 38),
                                          ),
                                          Icon(
                                            Icons.star,
                                            size: 15,
                                            color: const Color.fromARGB(
                                                255, 235, 133, 38),
                                          ),
                                          Icon(
                                            Icons.star,
                                            size: 15,
                                            color: const Color.fromARGB(
                                                255, 235, 133, 38),
                                          ),
                                          Icon(
                                            Icons.star,
                                            size: 15,
                                            color: const Color.fromARGB(
                                                255, 235, 133, 38),
                                          ),
                                          SizedBox(
                                            width: 20,
                                          ),
                                          Text(
                                            "Reviews",
                                            style: GoogleFonts.nunito(
                                              fontSize: 14,
                                              color: Colors.grey[500],
                                              fontWeight: FontWeight.w400,
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  );
                } else {
                  return const Center(child: Text("Aucun garage disponible."));
                }
              },
            ),
          ),
          Positioned(
            bottom: 40,
            right: 40,
            child: MenuFloatingButton(),
          ),
        ],
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return SafeArea(
  //     child: Container(
  //       height: MediaQuery.of(context).size.height,
  //       child: Column(
  //         children: [
  //           // Barre de recherche
  //           Padding(
  //             padding:
  //                 EdgeInsets.only(left: 15, top: 15, right: 15, bottom: 10),
  //             child: TextField(
  //               controller: _searchController,
  //               decoration: InputDecoration(
  //                 labelText: 'Rechercher un garage',
  //                 prefixIcon: Icon(Icons.search),
  //                 filled: true,
  //                 fillColor: Colors.white,
  //                 border: OutlineInputBorder(
  //                   borderRadius: BorderRadius.circular(12),
  //                   borderSide: BorderSide.none,
  //                 ),
  //               ),
  //             ),
  //           ),

  //           // Contenu principal
  //           Expanded(
  //             child: FutureBuilder<List<Garage>>(
  //               future: futureGarages,
  //               builder: (context, snapshot) {
  //                 if (snapshot.connectionState == ConnectionState.waiting) {
  //                   return const Center(
  //                     child: CircularProgressIndicator(),
  //                   );
  //                 } else if (snapshot.hasError) {
  //                   return Center(
  //                     child: Text("Erreur de chargement : ${snapshot.error}"),
  //                   );
  //                 } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
  //                   // Liste des garages
  //                   final garages = snapshot.data!;
  //                   return ListView.builder(
  //                     itemCount: garages.length,
  //                     itemBuilder: (context, index) {
  //                       final garage = garages[index];

  //                       return GestureDetector(
  //                         onTap: () {
  //                           Navigator.push(
  //                             context,
  //                             PageRouteBuilder(
  //                               pageBuilder:
  //                                   (context, animation, secondaryAnimation) =>
  //                                       GarageDetailScreen(garage: garage),
  //                               transitionsBuilder: (context, animation,
  //                                   secondaryAnimation, child) {
  //                                 var fadeAnimation =
  //                                     Tween(begin: 0.0, end: 1.0)
  //                                         .animate(animation);
  //                                 var slideAnimation = Tween(
  //                                         begin: const Offset(1.0, 0.0),
  //                                         end: Offset.zero)
  //                                     .chain(
  //                                         CurveTween(curve: Curves.easeInOut))
  //                                     .animate(animation);

  //                                 return FadeTransition(
  //                                   opacity: fadeAnimation,
  //                                   child: SlideTransition(
  //                                       position: slideAnimation, child: child),
  //                                 );
  //                               },
  //                             ),
  //                           );
  //                         },
  //                         child: Container(
  //                           margin: const EdgeInsets.all(10),
  //                           decoration: BoxDecoration(
  //                             borderRadius: BorderRadius.circular(10),
  //                             boxShadow: const [
  //                               BoxShadow(
  //                                 color: Colors.grey,
  //                                 spreadRadius: 4,
  //                                 blurRadius: 6,
  //                                 offset: Offset(0, 3),
  //                               ),
  //                             ],
  //                           ),
  //                           child: Card(
  //                             shape: RoundedRectangleBorder(
  //                               borderRadius: BorderRadius.circular(12),
  //                             ),
  //                             child: Padding(
  //                               padding: const EdgeInsets.all(16.0),
  //                               child: Column(
  //                                 crossAxisAlignment: CrossAxisAlignment.start,
  //                                 children: [
  //                                   // Image du garage
  //                                   Stack(
  //                                     children: [
  //                                       Container(
  //                                         height: 200,
  //                                         width: double.infinity,
  //                                         child: garage.images.isNotEmpty
  //                                             ? Image.network(
  //                                                 garage.images[0].url,
  //                                                 fit: BoxFit.cover,
  //                                                 errorBuilder: (context, error,
  //                                                     stackTrace) {
  //                                                   return _buildGarageSkeleton();
  //                                                 },
  //                                               )
  //                                             : _buildGarageSkeleton(),
  //                                       ),
  //                                       // Bouton favori
  //                                       Positioned(
  //                                         top: 5,
  //                                         right: -15,
  //                                         child: MaterialButton(
  //                                           color: Colors.white,
  //                                           shape: const CircleBorder(),
  //                                           onPressed: () {
  //                                             // Ajoutez votre logique pour le bouton favori ici
  //                                           },
  //                                           child: const Icon(
  //                                             Icons.favorite_outline_rounded,
  //                                             color: Colors.green,
  //                                             size: 20,
  //                                           ),
  //                                         ),
  //                                       ),
  //                                     ],
  //                                   ),
  //                                   const SizedBox(height: 15),

  //                                   // Nom et icône de localisation
  //                                   Row(
  //                                     mainAxisAlignment:
  //                                         MainAxisAlignment.spaceBetween,
  //                                     children: [
  //                                       Text(
  //                                         garage.name ?? "",
  //                                         style: GoogleFonts.nunito(
  //                                           fontSize: 16,
  //                                           fontWeight: FontWeight.bold,
  //                                         ),
  //                                       ),
  //                                       if (garage.latitude != null &&
  //                                           garage.longitude != null &&
  //                                           garage.latitude != 0.0 &&
  //                                           garage.longitude != 0.0)
  //                                         GestureDetector(
  //                                           onTap: () {
  //                                             showDialog(
  //                                               context: context,
  //                                               builder:
  //                                                   (BuildContext context) {
  //                                                 return StaticMapDialog(
  //                                                   title: 'Localisation',
  //                                                   message:
  //                                                       'Voici une carte statique de l\'emplacement.',
  //                                                   latitude: garage.latitude!,
  //                                                   longitude:
  //                                                       garage.longitude!,
  //                                                 );
  //                                               },
  //                                             );
  //                                           },
  //                                           child: const Icon(
  //                                             Icons.place,
  //                                             size: 24.0,
  //                                             color: Colors.red,
  //                                           ),
  //                                         ),
  //                                     ],
  //                                   ),
  //                                   const SizedBox(height: 16),

  //                                   // Adresse et téléphone
  //                                   Row(
  //                                     children: [
  //                                       Expanded(
  //                                         child: Text(
  //                                           garage.address ?? "",
  //                                           style: GoogleFonts.nunito(
  //                                             fontSize: 14,
  //                                             color: Colors.grey[700],
  //                                           ),
  //                                         ),
  //                                       ),
  //                                       const SizedBox(width: 10),
  //                                       Row(
  //                                         children: [
  //                                           const Icon(Icons.phone,
  //                                               color: Colors.green, size: 14),
  //                                           Text(
  //                                             garage.phone ?? "Aucun Téléphone",
  //                                             style: GoogleFonts.nunito(
  //                                               fontSize: 14,
  //                                               color: Colors.grey[500],
  //                                               fontWeight: FontWeight.w400,
  //                                             ),
  //                                           ),
  //                                         ],
  //                                       ),
  //                                     ],
  //                                   ),
  //                                   const SizedBox(height: 10),

  //                                   // Évaluation
  //                                   Row(
  //                                     children: List.generate(
  //                                       5,
  //                                       (index) => const Icon(
  //                                         Icons.star,
  //                                         size: 15,
  //                                         color:
  //                                             Color.fromARGB(255, 235, 133, 38),
  //                                       ),
  //                                     )..add(
  //                                         const SizedBox(width: 20),
  //                                       ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       );
  //                     },
  //                   );
  //                 } else {
  //                   return const Center(
  //                     child: Text("Aucun garage disponible."),
  //                   );
  //                 }
  //               },
  //             ),
  //           ),

  //           // Bouton flottant
  //           // const Positioned(
  //           //   bottom: 0,
  //           //   right: 0,
  //           // child: MenuFloatingButton(),
  //           // ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
}

Widget _buildGarageSkeleton() {
  return Container(
    height: 200,
    width: double.infinity,
    color: Colors.grey[300], // Couleur grise pour simuler le skeleton
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.store, // Icône de garage par défaut
          color: Colors.grey[600],
          size: 60,
        ),
        const SizedBox(height: 10),
        Text(
          'Aucune image disponible', // Texte par défaut
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    ),
  );
}
  
// class SearchSection extends StatelessWidget {
//   const SearchSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.grey[200],
//       padding: EdgeInsets.fromLTRB(10, 25, 10, 10),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: 'Recherche',
//                     prefixIcon: Icon(Icons.search),
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     contentPadding:
//                         EdgeInsets.symmetric(vertical: 10, horizontal: 15),
//                   ),
//                 ),
//               ),
//               SizedBox(width: 10),
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: IconButton(
//                   icon: Icon(Icons.tune, color: Colors.blue),
//                   onPressed: () {},
//                 ),
//               ),
//               SizedBox(width: 10),
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: IconButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => Location(),
//                       ),
//                     );
//                   },
//                   icon: Icon(
//                     Icons.place,
//                     color: Colors.black,
//                     size: 20,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 15),
//         ],
//       ),
//     );
//   }
// }
