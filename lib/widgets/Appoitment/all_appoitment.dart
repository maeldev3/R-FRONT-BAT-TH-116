import 'dart:async';
import 'package:automoto/models/appointement.dart';
import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/models/services/services_model.dart';
import 'package:automoto/screens/appointement/appointment_detail_screen.dart';
import 'package:automoto/services/Appointment/appointment_service.dart';
import 'package:automoto/services/Customers/customers_service.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/services/Motifs/motifs_service.dart';
import 'package:automoto/services/ServicesMotifs/services_motifs_services.dart';
import 'package:automoto/widgets/Appoitment/appoitment_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AllAppoitment extends StatefulWidget {
  const AllAppoitment({super.key});

  @override
  State<AllAppoitment> createState() => _AllAppoitmentState();
}

class _AllAppoitmentState extends State<AllAppoitment>
    with WidgetsBindingObserver {
  late Future<List<Appointment>> futureAppoitments;
  List<Appointment> _rdv = [];
  TextEditingController _searchController = TextEditingController();

  List<Motifs> allMotifs = [];
  List<Services> allServices = [];
  List<Garage> allGarages = [];
  List<Client> allCustomers = [];

  final MotifsService _motifsService = MotifsService();
  final ServicesMotifsServices _servicesMotifsServices =
      ServicesMotifsServices();
  final GaragesService _garagesService = GaragesService();
  final CustomersService _customersService = CustomersService();
  List<Appointment> filteredAppointments = [];
  String searchQuery = '';
  List<Appointment> allAppointments = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    getFutureAppointments();
    _searchController.addListener(() {
      _updateFilteredAppointments(_searchController.text);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); // Retirer l'observateur
    super.dispose();
  }

  void getFutureAppointments() async {
    try {
      futureAppoitments = AppointmentService().fetchAllAppoitments();
      final appointments = await futureAppoitments;
      setState(() {
        allAppointments = appointments;
        filteredAppointments = appointments;
      });
      // print('Liste des rendez-vous récupérés : $appointments');
    } catch (e) {
      print("Erreur lors de la récupération des rendez-vous : $e");
    }
  }

  void _updateFilteredAppointments(String query) {
    print('Recherche : $query');
    setState(() {
      searchQuery = query.toLowerCase();

      // Filtrage par motif, garage, ou client
      filteredAppointments = allAppointments.where((appointment) {
        // Vérifier les valeurs et gérer les cas null
        final motifName = appointment.service?.motif?.name?.toLowerCase() ?? '';
        final garageName = appointment.garage?.name?.toLowerCase() ?? '';
        final clientName = appointment.client?.name?.toLowerCase() ?? '';
        final appointementName = appointment.name?.toLowerCase() ?? '';

        // Retourner true si une correspondance est trouvée
        return motifName.contains(searchQuery) ||
            garageName.contains(searchQuery) ||
            appointementName.contains(searchQuery) ||
            clientName.contains(searchQuery);
      }).toList();
    });

    print('Résultats filtrés : $filteredAppointments');
  }

  String getMotifName(motif) {
    if (motif == null || motif.name == null) {
      return 'Motif inconnu';
    }
    return motif.name!;
  }

  Map<String, String> getServiceInfo(service) {
    return {
      'name': service.name ?? 'Inconnu',
      'tarif': service.tarif ?? '0',
    };
  }

  Map<String, String> getGarageInfo(garage) {
    return {
      'name': garage.name ?? 'Inconnu',
      'responsibleName': garage.responsibleName ?? "Aucun responsable",
      'speciality': garage.speciality ?? "Aucune spécialité",
      'email': garage.email ?? "Aucun E-mail"
    };
  }

  Map<String, String> getCustomerInfo(client) {
    return {
      'name': client.name ?? 'Inconnu',
      'phone': client.phone ?? "Aucun Télephone"
    };
  }

  Color getStatusColor(String? status) {
    switch (status) {
      case 'En attente':
        return Colors.blue;
      case 'Accepter':
        return Colors.green;
      case 'Refuser':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 800,
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Rechercher un rendez-vous...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<Appointment>>(
            future: futureAppoitments,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.0),
                    child: SingleChildScrollView(
                      // Ajout du SingleChildScrollView pour le défilement vertical
                      child: Column(
                        children: List.generate(
                            4,
                            (index) =>
                                const AppoitmentSkeleton()), // Liste d'éléments à défiler
                      ),
                    ),
                  ),
                );
              } else if (snapshot.hasError) {
                return Center(
                    child: Text("Erreur de chargement: ${snapshot.error}"));
              } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                return ListView.builder(
                  itemCount: filteredAppointments.length,
                  itemBuilder: (context, index) {
                    final appointment = filteredAppointments![index];
                    final motifName = getMotifName(appointment.service!.motif!);

                    // Récupérer séparément le nom et le tarif du service
                    final serviceInfo = getServiceInfo(appointment.service);
                    final serviceName = serviceInfo['name'];
                    final serviceTarif = serviceInfo['tarif'];

                    // Recuperer séparrement les infos du garage
                    final garageInfo = getGarageInfo(appointment.garage!);
                    final garageName = garageInfo['name'];
                    final garageSpeciality = garageInfo['speciality'];

                    // Recuperer séparrement les infos du client
                    final customerInfo = getCustomerInfo(appointment.client);
                    final customerName = customerInfo['name'];
                    final customerPhone = customerInfo['phone'];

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
                                  garageSpeciality ?? "Aucun Spécialité",
                              customerName:
                                  customerName ?? "Aucun nom pour le client",
                              customerPhone: customerPhone ??
                                  "Aucun télephone pour le client",
                            ),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.all(10),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                customerName ??
                                                    "Nom du Responsable",
                                                style: GoogleFonts.nunito(
                                                  fontSize: 18,
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                              Text(
                                                  customerPhone ??
                                                      "Aucun Télephone",
                                                  style: GoogleFonts.nunito(
                                                      fontSize: 14)),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              ElevatedButton.icon(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      getStatusColor(
                                                          appointment.statut),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                  padding: EdgeInsets.symmetric(
                                                    vertical: 5,
                                                    horizontal: 8,
                                                  ),
                                                  minimumSize: Size(50, 20),
                                                ),
                                                label: Text(
                                                  appointment.statut ??
                                                      "Statut",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                onPressed: () async {},
                                              ),
                                            ],
                                          ),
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
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              Row(
                                                children: [
                                                  Icon(Icons.calendar_month,
                                                      size: 16,
                                                      color:
                                                          const Color.fromARGB(
                                                              255,
                                                              235,
                                                              133,
                                                              38)),
                                                  SizedBox(width: 5),
                                                  Text(
                                                    appointment.date.toString(),
                                                    style: GoogleFonts.nunito(
                                                        fontSize: 16,
                                                        color: const Color
                                                            .fromARGB(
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
                                                    fontWeight:
                                                        FontWeight.w600),
                                              ),
                                              Row(
                                                children: [
                                                  Icon(Icons.lock_clock,
                                                      size: 16,
                                                      color:
                                                          const Color.fromARGB(
                                                              255,
                                                              235,
                                                              133,
                                                              38)),
                                                  SizedBox(width: 5),
                                                  Text(
                                                    appointment.heure
                                                        .toString(),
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
                                          Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 8, vertical: 4),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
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
                                        ],
                                      ),
                                    ],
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
        )
      ]),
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
