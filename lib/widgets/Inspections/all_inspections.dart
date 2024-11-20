import 'package:automoto/models/checking/checking.dart';
import 'package:automoto/models/inspections/inspection.dart';
import 'package:automoto/screens/Estimation/estimation_cheking_screen.dart';
import 'package:automoto/screens/RapportChecking/rapport_checking_by_inspection.dart';
import 'package:automoto/screens/checking/add_checking.dart';
import 'package:automoto/screens/inspections/inspection_detail_screen.dart';
import 'package:automoto/screens/motifsServices/motifService_detail_screen.dart';
import 'package:automoto/services/Checking/checking_service.dart';
import 'package:automoto/services/Inspections/inspection_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';

class AllInspections extends StatefulWidget {
  const AllInspections({super.key});

  @override
  State<AllInspections> createState() => _AllInspectionsState();
}

class _AllInspectionsState extends State<AllInspections> {
  late Future<List<Inspections>> futureInspections;

  final InspectionService _inspectionService = InspectionService();
  final CheckingService _checkingService = CheckingService();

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
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text("Erreur de chargement:${snapshot.error}"),
            );
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final inspections = snapshot.data![index];

                return GestureDetector(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    width: double.infinity,
                    // decoration: BoxDecoration(
                    //   borderRadius: const BorderRadius.all(
                    //     Radius.circular(10),
                    //   ),
                    //   boxShadow: const [
                    //     BoxShadow(
                    //       color: Color.fromARGB(255, 211, 211, 211),
                    //       spreadRadius: 4,
                    //       blurRadius: 6,
                    //       offset: Offset(1, 3),
                    //     ),
                    //   ],
                    // ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(10),
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromARGB(255, 220, 220, 220),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                      border: Border.all(color: Colors.grey.shade300),
                    ),

                    child: ClipPath(
                      clipper: BottomRightCurveClipper(),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                inspections.type ?? "",
                                style: GoogleFonts.nunito(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Nom du Client: ${inspections.client?.name ?? "Aucun Client"}",
                                style: GoogleFonts.nunito(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[600],
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Nom du Garage: ${inspections.garage?.name ?? "Aucun Garage"}",
                                style: GoogleFonts.nunito(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[600],
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Marque du Vehicule: ${inspections.automoto?.marque ?? "Aucun Vehicule"}",
                                style: GoogleFonts.nunito(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[600],
                                ),
                              ),
                              SizedBox(height: 20),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        padding: EdgeInsets.symmetric(
                                          vertical: 5,
                                          horizontal: 8,
                                        ),
                                        minimumSize: Size(50, 20),
                                      ),
                                      icon: Icon(
                                        Icons.details,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                      label: Text(
                                        'Détail',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                        ),
                                      ),
                                      onPressed: () async {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                InspectionDetailScreen(
                                              inspections: inspections,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    SizedBox(width: 10),
                                    if (inspections.status == null)
                                      ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blue,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 5,
                                            horizontal: 8,
                                          ),
                                          minimumSize: Size(50, 20),
                                        ),
                                        icon: Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 24,
                                        ),
                                        label: Text(
                                          'Checking',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                          ),
                                        ),
                                        onPressed: () async {
                                          final inspectionId = inspections.id;
                                          print(inspectionId);
                                          await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  CategoryCheckingScreen(
                                                inspectionId: inspectionId ?? 1,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    SizedBox(width: 10),
                                    if (inspections.status == 'controle')
                                      ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 6,
                                            horizontal: 8,
                                          ),
                                          minimumSize: Size(50, 20),
                                        ),
                                        icon: Icon(
                                          Icons.report,
                                          color: Colors.white,
                                          size: 24,
                                        ),
                                        label: Text(
                                          'Rapport',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                          ),
                                        ),
                                        onPressed: () async {
                                          await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  RapportCheckingByInspection(
                                                inspections: inspections,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    SizedBox(width: 10),
                                    if (inspections.status == 'controle')
                                      ElevatedButton.icon(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.yellow,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          padding: EdgeInsets.symmetric(
                                            vertical: 6,
                                            horizontal: 8,
                                          ),
                                          minimumSize: Size(50, 20),
                                        ),
                                        icon: Icon(
                                          Icons.report,
                                          color: Colors.white,
                                          size: 24,
                                        ),
                                        label: Text(
                                          'Estimation',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                          ),
                                        ),
                                        onPressed: () async {
                                          await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  EstimationChekingScreen(
                                                inspections: inspections,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                  ],
                                ),
                              ),
                            ],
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
        },
      ),
    );
  }
}
