// import 'package:automoto/config.dart';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:automoto/screens/Garages/garage_detail_screen.dart';
// import 'package:automoto/services/Garages/garages_service.dart';
// import 'package:automoto/widgets/vehucle/list/menu_floating.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class AllGarageWidget extends StatefulWidget {
//   const AllGarageWidget({super.key});

//   @override
//   State<AllGarageWidget> createState() => _AllGarageListsState();
// }

// class _AllGarageListsState extends State<AllGarageWidget> {
//   late Future<List<Garage>> futureGarages;

//   @override
//   void initState() {
//     super.initState();
//     futureGarages = GaragesService().fetchAllGarages();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 2000,
//       child: FutureBuilder<List<Garage>>(
//         future: futureGarages,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(
//               child: Text("Erreur de chargement : ${snapshot.error}"),
//             );
//           } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
//             return ListView.builder(
//               itemCount: snapshot.data!.length,
//               itemBuilder: (context, index) {
//                 final garage = snapshot.data![index];

//                 return GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) =>
//                             GarageDetailScreen(garage: garage),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     margin: EdgeInsets.all(10),
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(
//                         Radius.circular(10),
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                             color: Colors.grey,
//                             spreadRadius: 4,
//                             blurRadius: 6,
//                             offset: Offset(0, 3))
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//                         Card(
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12)),
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Stack(
//                                   children: [
//                                     Container(
//                                       height: 200, // Hauteur fixe pour l'image
//                                       width: double
//                                           .infinity, // Largeur pour qu'elle occupe toute la largeur disponible
//                                       child: garage.images.isNotEmpty
//                                           ? Image.network(
//                                               garage.images[0].url,
//                                               fit: BoxFit
//                                                   .cover, // Permet à l'image de s'adapter au conteneur tout en conservant ses proportions
//                                               errorBuilder:
//                                                   (context, error, stackTrace) {
//                                                 return _buildGarageSkeleton(); // Affiche le skeleton si l'image échoue à charger
//                                               },
//                                             )
//                                           : _buildGarageSkeleton(), // Affiche le skeleton si aucune image n'est disponible
//                                     ),
//                                     Positioned(
//                                       top: 5,
//                                       right: -15,
//                                       child: MaterialButton(
//                                         color: Colors.white,
//                                         shape: CircleBorder(),
//                                         onPressed: () {
//                                           print((garage.name ?? "METY"));
//                                         },
//                                         child: Icon(
//                                           Icons.favorite_outline_rounded,
//                                           color: Colors.green,
//                                           size: 20,
//                                         ),
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: 15,
//                                 ),
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       (garage.name ?? "Aucun garage"),
//                                       style: GoogleFonts.nunito(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     Text(
//                                       (garage.speciality ?? 'Aucun Spécialité'),
//                                       style: GoogleFonts.nunito(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: 16,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: Text(
//                                         (garage.address ?? "Aucun Adresse"),
//                                         style: GoogleFonts.nunito(
//                                           fontSize: 14,
//                                           color: Colors.grey[700],
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: 10,
//                                     ),
//                                     Row(
//                                       children: [
//                                         Icon(
//                                           Icons.phone,
//                                           color: Colors.green,
//                                           size: 14,
//                                         ),
//                                         Text(
//                                           (garage.phone ?? "Aucun Téléphone"),
//                                           style: GoogleFonts.nunito(
//                                             fontSize: 14,
//                                             color: Colors.grey[500],
//                                             fontWeight: FontWeight.w400,
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                     SizedBox(
//                                       height: 10,
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: 10,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Icon(
//                                       Icons.star,
//                                       size: 15,
//                                       color: const Color.fromARGB(
//                                           255, 235, 133, 38),
//                                     ),
//                                     Icon(
//                                       Icons.star,
//                                       size: 15,
//                                       color: const Color.fromARGB(
//                                           255, 235, 133, 38),
//                                     ),
//                                     Icon(
//                                       Icons.star,
//                                       size: 15,
//                                       color: const Color.fromARGB(
//                                           255, 235, 133, 38),
//                                     ),
//                                     Icon(
//                                       Icons.star,
//                                       size: 15,
//                                       color: const Color.fromARGB(
//                                           255, 235, 133, 38),
//                                     ),
//                                     Icon(
//                                       Icons.star,
//                                       size: 15,
//                                       color: const Color.fromARGB(
//                                           255, 235, 133, 38),
//                                     ),
//                                     SizedBox(
//                                       width: 20,
//                                     ),
//                                     Text(
//                                       "Reviews",
//                                       style: GoogleFonts.nunito(
//                                         fontSize: 14,
//                                         color: Colors.grey[500],
//                                         fontWeight: FontWeight.w400,
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             );
//           } else {
//             return const Center(child: Text("Aucun garage disponible."));
//           }
//         },
//       ),
//     );
//   }

//   // Fonction pour créer le skeleton par défaut
//   Widget _buildGarageSkeleton() {
//     return Container(
//       height: 200,
//       width: double.infinity,
//       color: Colors.grey[300], // Couleur grise pour simuler le skeleton
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.store, // Icône de garage par défaut
//             color: Colors.grey[600],
//             size: 60,
//           ),
//           const SizedBox(height: 10),
//           Text(
//             'Aucune image disponible', // Texte par défaut
//             style: TextStyle(color: Colors.grey[600]),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:automoto/config.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/screens/Garages/garage_detail_screen.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/widgets/vehucle/list/menu_floating.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AllGarageWidget extends StatefulWidget {
  const AllGarageWidget({super.key});

  @override
  State<AllGarageWidget> createState() => _AllGarageListsState();
}

class _AllGarageListsState extends State<AllGarageWidget> {
  late Future<List<Garage>> futureGarages;
  List<Garage> _garages = [];
  List<Garage> _filteredGarages = [];
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    futureGarages = GaragesService().fetchAllGarages();
  }

  void _filterGarages(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredGarages = _garages;
      } else {
        _filteredGarages = _garages.where((garage) {
          return (garage.name?.toLowerCase().contains(query.toLowerCase()) ??
                  false) ||
              (garage.speciality?.toLowerCase().contains(query.toLowerCase()) ??
                  false);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2000,
      child: FutureBuilder<List<Garage>>(
        future: futureGarages,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text("Erreur de chargement : ${snapshot.error}"),
            );
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final garage = snapshot.data![index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            GarageDetailScreen(garage: garage),
                      ),
                    );
                  },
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      height: 200, // Hauteur fixe pour l'image
                                      width: double
                                          .infinity, // Largeur pour qu'elle occupe toute la largeur disponible
                                      child: garage.images.isNotEmpty
                                          ? Image.network(
                                              garage.images[0].url,
                                              fit: BoxFit
                                                  .cover, // Permet à l'image de s'adapter au conteneur tout en conservant ses proportions
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                return _buildGarageSkeleton(); // Affiche le skeleton si l'image échoue à charger
                                              },
                                            )
                                          : _buildGarageSkeleton(), // Affiche le skeleton si aucune image n'est disponible
                                    ),
                                    Positioned(
                                      top: 5,
                                      right: -15,
                                      child: MaterialButton(
                                        color: Colors.white,
                                        shape: CircleBorder(),
                                        onPressed: () {
                                          print((garage.name ?? "METY"));
                                        },
                                        child: Icon(
                                          Icons.favorite_outline_rounded,
                                          color: Colors.green,
                                          size: 20,
                                        ),
                                      ),
                                    )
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
                                      (garage.name ?? "Aucun garage"),
                                      style: GoogleFonts.nunito(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      (garage.speciality ?? 'Aucun Spécialité'),
                                      style: GoogleFonts.nunito(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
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
                                        (garage.address ?? "Aucun Adresse"),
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
                                          (garage.phone ?? "Aucun Téléphone"),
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
    );
  }

  // Fonction pour créer le skeleton par défaut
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
}














// import 'package:automoto/config.dart';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:automoto/screens/Garages/garage_detail_screen.dart';
// import 'package:automoto/services/Garages/garages_service.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class AllGarageWidget extends StatefulWidget {
//   const AllGarageWidget({super.key});

//   @override
//   State<AllGarageWidget> createState() => _AllGarageListsState();
// }

// class _AllGarageListsState extends State<AllGarageWidget> {
//   late Future<List<Garage>> futureGarages;
  // List<Garage> _garages = [];
  // List<Garage> _filteredGarages = [];
  // String _searchQuery = "";

  // @override
  // void initState() {
  //   super.initState();
  //   futureGarages = GaragesService().fetchAllGarages();
  // }

  // // Filtrer les garages en fonction de la recherche
  // void _filterGarages(String query) {
  //   setState(() {
  //     _searchQuery = query;
  //     if (query.isEmpty) {
  //       _filteredGarages = _garages;
  //     } else {
  //       _filteredGarages = _garages.where((garage) {
  //         return (garage.name?.toLowerCase().contains(query.toLowerCase()) ??
  //                 false) ||
  //             (garage.speciality?.toLowerCase().contains(query.toLowerCase()) ??
  //                 false);
  //       }).toList();
  //     }
  //   });
  // }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: double.infinity,
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: TextField(
//               onChanged: _filterGarages,
//               decoration: InputDecoration(
//                 labelText: 'Rechercher un garage',
//                 border: OutlineInputBorder(),
//                 prefixIcon: Icon(Icons.search),
//               ),
//             ),
//           ),
//           Expanded(
//             child: FutureBuilder<List<Garage>>(
//               future: futureGarages,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Center(child: CircularProgressIndicator());
//                 } else if (snapshot.hasError) {
//                   return Center(
//                     child: Text("Erreur de chargement : ${snapshot.error}"),
//                   );
//                 } else if (snapshot.hasData) {
//                   // Mettre à jour _garages et _filteredGarages dès que les données sont récupérées
//                   if (_garages.isEmpty) {
//                     _garages = snapshot.data!;
//                     _filteredGarages = _garages;
//                   }

//                   if (_filteredGarages.isNotEmpty) {
//                     return ListView.builder(
//                       itemCount: _filteredGarages.length,
//                       itemBuilder: (context, index) {
//                         final garage = _filteredGarages[index];

//                         return GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) =>
//                                     GarageDetailScreen(garage: garage),
//                               ),
//                             );
//                           },
//                           child: Container(
//                             margin: EdgeInsets.all(10),
//                             width: double.infinity,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.all(
//                                 Radius.circular(10),
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                     color: Colors.grey,
//                                     spreadRadius: 4,
//                                     blurRadius: 6,
//                                     offset: Offset(0, 3))
//                               ],
//                             ),
//                             child: Column(
//                               children: [
//                                 Card(
//                                   shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(12)),
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(16.0),
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Stack(
//                                           children: [
//                                             Container(
//                                               margin: EdgeInsets.all(10),
//                                               width: double.infinity,
//                                               height:
//                                                   250, // Ensure the container has a height
//                                               child: garage.images.isNotEmpty
//                                                   ? Image.network(
//                                                       garage.images[0].url,
//                                                       fit: BoxFit.cover,
//                                                       errorBuilder: (context,
//                                                           error, stackTrace) {
//                                                         return _buildGarageSkeleton();
//                                                       },
//                                                     )
//                                                   : _buildGarageSkeleton(),
//                                             ),
//                                             Positioned(
//                                               top: 5,
//                                               right: -15,
//                                               child: MaterialButton(
//                                                 color: Colors.white,
//                                                 shape: CircleBorder(),
//                                                 onPressed: () {
//                                                   print(
//                                                       (garage.name ?? "METY"));
//                                                 },
//                                                 child: Icon(
//                                                   Icons
//                                                       .favorite_outline_rounded,
//                                                   color: Colors.green,
//                                                   size: 20,
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                         SizedBox(height: 15),
//                                         Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.spaceBetween,
//                                           children: [
//                                             Text(
//                                               (garage.name ?? "Aucun garage"),
//                                               style: GoogleFonts.nunito(
//                                                   fontSize: 16,
//                                                   fontWeight: FontWeight.bold),
//                                             ),
//                                             Text(
//                                               (garage.speciality ??
//                                                   'Aucun Spécialité'),
//                                               style: GoogleFonts.nunito(
//                                                   fontSize: 16,
//                                                   fontWeight: FontWeight.bold),
//                                             ),
//                                           ],
//                                         ),
//                                         SizedBox(height: 16),
//                                         Row(
//                                           children: [
//                                             Expanded(
//                                               child: Text(
//                                                 (garage.address ??
//                                                     "Aucun Adresse"),
//                                                 style: GoogleFonts.nunito(
//                                                   fontSize: 14,
//                                                   color: Colors.grey[700],
//                                                 ),
//                                               ),
//                                             ),
//                                             SizedBox(width: 10),
//                                             Row(
//                                               children: [
//                                                 Icon(
//                                                   Icons.phone,
//                                                   color: Colors.green,
//                                                   size: 14,
//                                                 ),
//                                                 Text(
//                                                   (garage.phone ??
//                                                       "Aucun Téléphone"),
//                                                   style: GoogleFonts.nunito(
//                                                     fontSize: 14,
//                                                     color: Colors.grey[500],
//                                                     fontWeight: FontWeight.w400,
//                                                   ),
//                                                 )
//                                               ],
//                                             ),
//                                             SizedBox(height: 10),
//                                           ],
//                                         ),
//                                         SizedBox(height: 10),
//                                         Row(
//                                           children: [
//                                             Icon(
//                                               Icons.star,
//                                               size: 15,
//                                               color: const Color.fromARGB(
//                                                   255, 235, 133, 38),
//                                             ),
//                                             Icon(
//                                               Icons.star,
//                                               size: 15,
//                                               color: const Color.fromARGB(
//                                                   255, 235, 133, 38),
//                                             ),
//                                             Icon(
//                                               Icons.star,
//                                               size: 15,
//                                               color: const Color.fromARGB(
//                                                   255, 235, 133, 38),
//                                             ),
//                                             Icon(
//                                               Icons.star,
//                                               size: 15,
//                                               color: const Color.fromARGB(
//                                                   255, 235, 133, 38),
//                                             ),
//                                             Icon(
//                                               Icons.star,
//                                               size: 15,
//                                               color: const Color.fromARGB(
//                                                   255, 235, 133, 38),
//                                             ),
//                                             SizedBox(width: 20),
//                                             Text(
//                                               "Reviews",
//                                               style: GoogleFonts.nunito(
//                                                 fontSize: 14,
//                                                 color: Colors.grey[500],
//                                                 fontWeight: FontWeight.w400,
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     );
//                   } else {
//                     return const Center(
//                         child: Text("Aucun garage disponible."));
//                   }
//                 } else {
//                   return const Center(child: Text("Aucun garage disponible."));
//                 }
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildGarageSkeleton() {
//     return Container(
//       height: 200,
//       width: double.infinity,
//       color: Colors.grey[300],
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.store,
//             color: Colors.grey[600],
//             size: 60,
//           ),
//           const SizedBox(height: 10),
//           Text(
//             'Aucune image disponible',
//             style: TextStyle(color: Colors.grey[600]),
//           ),
//         ],
//       ),
//     );
//   }
// }
