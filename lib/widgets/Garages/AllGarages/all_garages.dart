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

  @override
  void initState() {
    super.initState();
    futureGarages = GaragesService().fetchAllGarages();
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
                                      child: Image.network(
                                        garage.images.isNotEmpty
                                            ? garage.images[0].url
                                            : AppConfig.defaultGarages,
                                        fit: BoxFit
                                            .cover, // Permet à l'image de s'adapter au conteneur tout en conservant ses proportions
                                      ),
                                    ),
                                    // Image.network(garage.images.isNotEmpty
                                    //     ? garage.images[0].url
                                    //     : AppConfig.defaultGarages),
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
}
