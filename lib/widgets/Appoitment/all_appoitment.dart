import 'package:automoto/models/appointement.dart';
import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/screens/Garages/garage_detail_screen.dart';
import 'package:automoto/services/Appointment/appointment_service.dart';
import 'package:automoto/services/Motifs/motifs_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AllAppoitment extends StatefulWidget {
  const AllAppoitment({super.key});

  @override
  State<AllAppoitment> createState() => _AllAppoitmentState();
}

class _AllAppoitmentState extends State<AllAppoitment> {
  late Future<List<Appointment>> futureAppoitments;
  List<Motifs> allMotifs = []; // Stocker les motifs ici

  final MotifsService _motifsService = MotifsService();

  @override
  void initState() {
    super.initState();
    futureAppoitments = AppointmentService().fetchAllAppoitments();
    _motifsService.fetchAllMotifs().then((motifs) {
      setState(() {
        allMotifs = motifs;
      });
    });
  }

  String getMotifName(int? motifId) {
    final motif = allMotifs.firstWhere((m) => m.id == motifId,
        orElse: () => Motifs(name: 'Motif inconnu'));
    return motif.name ?? 'Motif inconnu';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      child: FutureBuilder<List<Appointment>>(
        future: futureAppoitments,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
                child: Text("Erreur de chargement: ${snapshot.error}"));
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final appointment = snapshot.data![index];
                final motifName = getMotifName(appointment.motif_id);

                return GestureDetector(
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.grey,
                          spreadRadius: 4,
                          blurRadius: 6,
                          offset: Offset(1, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: Colors.grey,
                                          child: Icon(Icons.person,
                                              color: Colors.black),
                                        ),
                                        SizedBox(width: 10),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              appointment.name ??
                                                  "Nom du Responsable",
                                              style: GoogleFonts.nunito(
                                                fontSize: 18,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                            Text("Responsable",
                                                style: GoogleFonts.nunito(
                                                    fontSize: 14)),
                                          ],
                                        ),
                                        Spacer(),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          children: [
                                            Text(
                                              "DATE",
                                              style: GoogleFonts.nunito(
                                                  fontSize: 14,
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w600),
                                            ),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  size: 16,
                                                  color: const Color.fromARGB(
                                                      255, 235, 133, 38),
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  appointment.date.toString(),
                                                  style: GoogleFonts.nunito(
                                                      fontSize: 16,
                                                      color:
                                                          const Color.fromARGB(
                                                              255, 0, 102, 3),
                                                      fontWeight:
                                                          FontWeight.bold),
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                        Column(
                                          children: [
                                            Text(
                                              "Heure",
                                              style: GoogleFonts.nunito(
                                                  fontSize: 14,
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w600),
                                            ),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.lock_clock,
                                                  size: 16,
                                                  color: const Color.fromARGB(
                                                      255, 235, 133, 38),
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  appointment.heure.toString(),
                                                  style: GoogleFonts.nunito(
                                                      fontSize: 16,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w900),
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        // Badge pour le motif
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: Colors.blueAccent,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Text(
                                            motifName,
                                            style: GoogleFonts.nunito(
                                                fontSize: 14,
                                                color: Colors.white,
                                                fontWeight: FontWeight.w600),
                                          ),
                                        ),
                                        Text("data"),
                                        Text("data"),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              // Icône placée en bas à droite avec coin bombé
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: ClipPath(
                                  clipper: BottomRightCurveClipper(),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: const Color.fromARGB(255, 0, 102,
                                            3), // couleur de fond de la courbure
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(30),
                                          bottomRight: Radius.circular(30),
                                          topLeft: Radius.circular(30),
                                          topRight: Radius.circular(30),
                                        )),
                                    height: 50,
                                    width: 50,
                                    child: Center(
                                      child: IconButton(
                                        icon: Icon(Icons.arrow_forward,
                                            color: Colors.white),
                                        onPressed: () {
                                          print((appointment.name ?? "METY"));
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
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
            return const Center(child: Text("Aucun rendez-vous trouvé."));
          }
        },
      ),
    );
  }
}

class BottomRightCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.quadraticBezierTo(
        size.width, size.height, size.width, size.height - 50);
    path.lineTo(size.width - 50, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
