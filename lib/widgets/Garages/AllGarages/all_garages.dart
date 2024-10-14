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
                    height: 420,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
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
                        Container(
                          height: 300,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                            image: DecorationImage(
                              image: NetworkImage(
                                garage.images.isNotEmpty
                                    ? garage.images[0].url
                                    : AppConfig
                                        .defaultGarages, // URL par défaut
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Stack(
                            children: [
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
                        ),
                        Container(
                          margin: EdgeInsets.fromLTRB(10, 10, 10, 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                (garage.name ?? "Aucun garage"),
                                style: GoogleFonts.nunito(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                (garage.speciality ?? 'Aucun Spécialité'),
                                style: GoogleFonts.nunito(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              // Text(
                              //   garage.address,
                              //   style: GoogleFonts.nunito(
                              //     fontSize: 14,
                              //     color: Colors.grey[500],
                              //     fontWeight: FontWeight.w400,
                              //   ),
                              // ),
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
                            ],
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.fromLTRB(10, 6, 10, 5),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star,
                                size: 15,
                                color: Colors.yellow,
                              ),
                              Icon(
                                Icons.star,
                                size: 15,
                                color: Colors.yellow,
                              ),
                              Icon(
                                Icons.star,
                                size: 15,
                                color: Colors.yellow,
                              ),
                              Icon(
                                Icons.star,
                                size: 15,
                                color: Colors.yellow,
                              ),
                              Icon(
                                Icons.star,
                                size: 15,
                                color: Colors.yellow,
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
                        ),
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
