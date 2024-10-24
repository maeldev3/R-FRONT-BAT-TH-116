import 'package:automoto/models/appointement.dart';
import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/models/services/services_model.dart';
import 'package:automoto/screens/appointement/appointment_detail_screen.dart';
import 'package:automoto/services/Appointment/appointment_service.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/services/Motifs/motifs_service.dart';
import 'package:automoto/services/ServicesMotifs/services_motifs_services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AllAppoitment extends StatefulWidget {
  const AllAppoitment({super.key});

  @override
  State<AllAppoitment> createState() => _AllAppoitmentState();
}

class _AllAppoitmentState extends State<AllAppoitment> {
  late Future<List<Appointment>> futureAppoitments;
  List<Motifs> allMotifs = [];
  List<Services> allServices = [];
  List<Garage> allGarages = [];

  final MotifsService _motifsService = MotifsService();
  final ServicesMotifsServices _servicesMotifsServices =
      ServicesMotifsServices();
  final GaragesService _garagesService = GaragesService();

  @override
  void initState() {
    super.initState();
    futureAppoitments = AppointmentService().fetchAllAppoitments();
    _motifsService.fetchAllMotifs().then((motifs) {
      setState(() {
        allMotifs = motifs;
      });
    });

    _servicesMotifsServices.fetchAllServices().then((services) {
      setState(() {
        allServices = services;
      });
    });

    _garagesService.fetchAllGarages().then((garages) {
      setState(() {
        allGarages = garages;
      });
    });
  }

  String getMotifName(int? motifId) {
    final motif = allMotifs.firstWhere((m) => m.id == motifId,
        orElse: () => Motifs(name: 'Motif inconnu'));
    return motif.name ?? 'Motif inconnu';
  }

  Map<String, String> getServiceInfo(String? serviceId) {
    final service = allServices.firstWhere(
      (s) => s.id == serviceId, // Comparaison avec l'ID sous forme de chaîne
      orElse: () => Services(name: 'Service Inconnu', tarif: '0'),
    );

    return {
      'name': service.name ?? 'Inconnu',
      'tarif': service.tarif ?? '0',
    };
  }

  Map<String, String> getGarageInfo(String? garageId) {
    final garage = allGarages.firstWhere(
      (g) => g.id.toString() == garageId?.toString(),
      orElse: () => Garage(
          is_active: true,
          images: [],
          name: 'Nom introuvable',
          speciality: 'Aucun Specialité',
          responsibleName: 'Aucun responsable'),
    );

    return {
      'name': garage.name ?? 'Inconnu',
      'responsibleName': garage.responsibleName ?? "Aucun responsable",
      'speciality': garage.speciality ?? "Aucun speciality",
      'email': garage.email ?? "Aucun E-mail"
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2000,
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

                // Récupérer séparément le nom et le tarif du service
                final serviceInfo =
                    getServiceInfo(appointment.service_id?.toString());
                final serviceName = serviceInfo['name'];
                final serviceTarif = serviceInfo['tarif'];

                // Recuperer séparrement les infos du garage
                final garageInfo =
                    getGarageInfo(appointment.garage_id?.toString());
                final garageName = garageInfo['name'];
                final garageSpeciality = garageInfo['speciality'];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => AppoitmentDetailScreen(
                              appointment: appointment,
                              motifName: motifName,
                              serviceName: serviceName ?? "Pas de service",
                              serviceTarif: serviceTarif ?? "Aucun Tarif",
                              garageName:
                                  garageName ?? "Aucun nom pour le garage",
                              garageSpeciality:
                                  garageSpeciality ?? "Aucun Spécialité")),
                    );
                  },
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
                    child: ClipPath(
                      clipper: BottomRightCurveClipper(),
                      child: Card(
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
                                      const CircleAvatar(
                                        backgroundColor: Colors.grey,
                                        child: Icon(Icons.person,
                                            color: Colors.black),
                                      ),
                                      const SizedBox(width: 10),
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
                                  const SizedBox(height: 15),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                                              Icon(Icons.calendar_month,
                                                  size: 16,
                                                  color: const Color.fromARGB(
                                                      255, 235, 133, 38)),
                                              SizedBox(width: 5),
                                              Text(
                                                appointment.date.toString(),
                                                style: GoogleFonts.nunito(
                                                    fontSize: 16,
                                                    color: const Color.fromARGB(
                                                        255, 0, 102, 3),
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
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
                                              Icon(Icons.lock_clock,
                                                  size: 16,
                                                  color: const Color.fromARGB(
                                                      255, 235, 133, 38)),
                                              SizedBox(width: 5),
                                              Text(
                                                appointment.heure.toString(),
                                                style: GoogleFonts.nunito(
                                                    fontSize: 16,
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.w900),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 15),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      // Badge pour le motif
                                      Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          // decoration: BoxDecoration(
                                          //   color: Colors.blueAccent,
                                          //   borderRadius:
                                          //       BorderRadius.circular(12),
                                          // ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                motifName,
                                                style: GoogleFonts.nunito(
                                                    fontSize: 14,
                                                    color: Colors.black,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              SizedBox(
                                                width: 50,
                                              ),
                                              Text(
                                                "Tarif : $serviceTarif €",
                                                style: GoogleFonts.nunito(
                                                    fontSize: 14,
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                            ],
                                          )),
                                      // Affichage du nom et du tarif du service
                                      // Column(
                                      //   crossAxisAlignment:
                                      //       CrossAxisAlignment.start,
                                      //   children: [
                                      //     // Text(
                                      //     //   "Service : $serviceName",
                                      //     //   style: GoogleFonts.nunito(
                                      //     //       fontSize: 14,
                                      //     //       fontWeight: FontWeight.w600),
                                      //     // ),
                                      //     Text(
                                      //       "Tarif : $serviceTarif €",
                                      //       style: GoogleFonts.nunito(
                                      //           fontSize: 14,
                                      //           fontWeight: FontWeight.w600),
                                      //     ),
                                      //   ],
                                      // ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Icône placée en bas à droite
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(255, 0, 102, 3),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(30)),
                                ),
                                child: IconButton(
                                  icon: Icon(Icons.arrow_forward,
                                      color: Colors.white),
                                  onPressed: () {
                                    print((appointment.name ?? "METY"));
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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

    // Créez la courbure vers le haut
    path.quadraticBezierTo(
        size.width, size.height - 30, size.width, size.height - 50);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
