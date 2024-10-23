import 'package:automoto/models/inspections/inspection.dart';
import 'package:automoto/screens/inspections/inspection_detail_screen.dart';
import 'package:automoto/screens/motifsServices/motifService_detail_screen.dart';
import 'package:automoto/services/Inspections/inspection_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AllInspections extends StatefulWidget {
  const AllInspections({super.key});

  @override
  State<AllInspections> createState() => _AllInspectionsState();
}

class _AllInspectionsState extends State<AllInspections> {
  late Future<List<Inspections>> futureInspections;

  final InspectionService _inspectionService = InspectionService();

  @override
  void initState() {
    super.initState();
    futureInspections = _inspectionService.fetchAllInspections();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2000,
      child: FutureBuilder<List<Inspections>>(
          future: futureInspections,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              print("ATOOO");
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text("Erreur de chargement:${snapshot.error}"),
              );
            } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
              print("object");
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  final inspections = snapshot.data![index];

                  return GestureDetector(
                    // onTap: () {
                    //   Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //           builder: (context) => InspectionDetailScreen(
                    //               inspections: inspections)));
                    // },
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(10),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color.fromARGB(255, 211, 211, 211),
                              spreadRadius: 4,
                              blurRadius: 6,
                              offset: Offset(1, 3),
                            ),
                          ]),
                      child: ClipPath(
                        clipper: BottomRightCurveClipper(),
                        child: Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        inspections.type ?? "Pas de type",
                                        style: GoogleFonts.nunito(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                          "Nom du Client: ${inspections.client?.name ?? "Aucun Client"}",
                                          style: GoogleFonts.nunito(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey[600])),
                                      SizedBox(height: 4),
                                      Text(
                                          "Nom du Garage: ${inspections.garage?.name ?? "Aucun Garage"}",
                                          style: GoogleFonts.nunito(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey[600])),
                                      SizedBox(height: 4),
                                      Text(
                                          "Marque du Vehicule: ${inspections.automoto?.marque ?? "Aucun Vehicule"}",
                                          style: GoogleFonts.nunito(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey[600])),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Row(
                                        children: [
                                          Column(
                                            children: [
                                              ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                InspectionDetailScreen(
                                                                    inspections:
                                                                        inspections)));
                                                  },
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      10,
                                                                  vertical: 10),
                                                          backgroundColor:
                                                              Colors.green),
                                                  child: Text("Détails",
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color: Colors.white)))
                                            ],
                                          ),
                                          SizedBox(
                                            width: 20,
                                            height: 20,
                                          ),
                                          Column(
                                            children: [
                                              ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                InspectionDetailScreen(
                                                                    inspections:
                                                                        inspections)));
                                                  },
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      10,
                                                                  vertical: 10),
                                                          backgroundColor:
                                                              Colors.blue),
                                                  child: Text("Checking",
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color: Colors.white)))
                                            ],
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Column(
                                            children: [
                                              ElevatedButton(
                                                  onPressed: () {},
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      10,
                                                                  vertical: 10),
                                                          backgroundColor:
                                                              Colors.red),
                                                  child: Text("Rapport",
                                                      style: TextStyle(
                                                          fontSize: 15,
                                                          color: Colors.white)))
                                            ],
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            } else {
              return const Center(
                child: Text("Aucun Inspections pour le moment"),
              );
            }
          }),
    );
  }
}
