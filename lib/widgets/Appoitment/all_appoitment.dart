// import 'dart:async';

// import 'package:automoto/models/appointement.dart';
// import 'package:automoto/models/appointment/appointment_model.dart';
// import 'package:automoto/models/client/client_model.dart';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:automoto/models/motifs/motif_model.dart';
// import 'package:automoto/models/services/services_model.dart';
// import 'package:automoto/screens/appointement/appointment_detail_screen.dart';
// import 'package:automoto/services/Appointment/appointment_service.dart';
// import 'package:automoto/services/Customers/customers_service.dart';
// import 'package:automoto/services/Garages/garages_service.dart';
// import 'package:automoto/services/Motifs/motifs_service.dart';
// import 'package:automoto/services/ServicesMotifs/services_motifs_services.dart';
// import 'package:automoto/widgets/Appoitment/appoitment_skeleton.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class AllAppoitment extends StatefulWidget {
//   const AllAppoitment({super.key});

//   @override
//   State<AllAppoitment> createState() => _AllAppoitmentState();
// }

// class _AllAppoitmentState extends State<AllAppoitment>
//     with WidgetsBindingObserver {
//   late Future<List<Appointment>> futureAppoitments;

//   List<Motifs> allMotifs = [];
//   List<Services> allServices = [];
//   List<Garage> allGarages = [];
//   List<Client> allCustomers = [];

//   final MotifsService _motifsService = MotifsService();
//   final ServicesMotifsServices _servicesMotifsServices =
//       ServicesMotifsServices();
//   final GaragesService _garagesService = GaragesService();
//   final CustomersService _customersService = CustomersService();
//   List<Appointment> filteredAppointments =
//       []; // Liste filtrée pour la recherche
//   String searchQuery = ''; // Variable pour stocker la requête de recherche

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     _fetchData();
//   }

//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this); // Retirer l'observateur
//     super.dispose();
//   }

//   void _fetchData() {
//     futureAppoitments = AppointmentService().fetchAllAppoitments();

//     _motifsService.fetchAllMotifs().then((motifs) {
//       setState(() {
//         allMotifs = motifs;
//       });
//     });

//     _servicesMotifsServices.fetchAllServices().then((services) {
//       setState(() {
//         allServices = services;
//       });
//     });

//     _garagesService.fetchAllGarages().then((garages) {
//       setState(() {
//         allGarages = garages;
//       });
//     });

//     _customersService.fetchAllClients().then((customers) {
//       setState(() {
//         allCustomers = customers;
//       });
//     });
//   }

//   String getMotifName(int? motifId) {
//     final motif = allMotifs.firstWhere((m) => m.id == motifId,
//         orElse: () => Motifs(name: 'Motif inconnu'));
//     return motif.name ?? 'Motif inconnu';
//   }

// Map<String, String> getServiceInfo(String? serviceId) {
//   final service = allServices.firstWhere(
//     (s) => s.id == serviceId, // Comparaison avec l'ID sous forme de chaîne
//     orElse: () => Services(name: 'Service Inconnu', tarif: '0'),
//   );

//   return {
//     'name': service.name ?? 'Inconnu',
//     'tarif': service.tarif ?? '0',
//   };
// }

//   Map<String, String> getGarageInfo(String? garageId) {
//     final garage = allGarages.firstWhere(
//       (g) => g.id.toString() == garageId?.toString(),
//       orElse: () => Garage(
//           is_active: true,
//           images: [],
//           name: 'Nom introuvable',
//           speciality: 'Aucun Specialité',
//           responsibleName: 'Aucun responsable'),
//     );

//     return {
//       'name': garage.name ?? 'Inconnu',
//       'responsibleName': garage.responsibleName ?? "Aucun responsable",
//       'speciality': garage.speciality ?? "Aucun speciality",
//       'email': garage.email ?? "Aucun E-mail"
//     };
//   }

//   Map<String, String> getCustomerInfo(String? customerId) {
//     final customer = allCustomers.firstWhere(
//       (c) => c.id.toString() == customerId?.toString(),
//       orElse: () =>
//           Client(name: 'Nom introuvable', phone: 'Aucun Télephone', images: []),
//     );

//     return {
//       'name': customer.name ?? 'Inconnu',
//       'phone': customer.phone ?? "Aucun Télephone"
//     };
//   }

//   // Méthode pour obtenir la couleur en fonction du statut
//   Color getStatusColor(String? status) {
//     switch (status) {
//       case 'En attente':
//         return Colors.blue; // Couleur pour 'En attente'
//       case 'Accepter':
//         return Colors.green; // Couleur pour 'Confirmer'
//       case 'Refuser':
//         return Colors.red; // Couleur pour 'Refuser'
//       default:
//         return Colors.grey; // Couleur par défaut pour les statuts inconnus
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 2000,
//       child: FutureBuilder<List<Appointment>>(
//         future: futureAppoitments,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             // return const Center(child: CircularProgressIndicator());
//             return Center(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(vertical: 20.0),
//                 child: Column(
//                   children:
//                       List.generate(4, (index) => const AppoitmentSkeleton()),
//                 ),
//               ),
//             );
//           } else if (snapshot.hasError) {
//             return Center(
//                 child: Text("Erreur de chargement: ${snapshot.error}"));
//           } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
//             return ListView.builder(
//               itemCount: snapshot.data!.length,
//               itemBuilder: (context, index) {
//                 final appointment = snapshot.data![index];
//                 final motifName = getMotifName(appointment.motif_id);

//                 // Récupérer séparément le nom et le tarif du service
//                 final serviceInfo =
//                     getServiceInfo(appointment.service_id?.toString());
//                 final serviceName = serviceInfo['name'];
//                 final serviceTarif = serviceInfo['tarif'];

//                 // Recuperer séparrement les infos du garage
//                 final garageInfo =
//                     getGarageInfo(appointment.garage_id?.toString());
//                 final garageName = garageInfo['name'];
//                 final garageSpeciality = garageInfo['speciality'];

//                 // Recuperer séparrement les infos du client
//                 final customerInfo =
//                     getCustomerInfo(appointment.client_id?.toString());
//                 final customerName = customerInfo['name'];
//                 final customerPhone = customerInfo['phone'];

//                 return GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => AppoitmentDetailScreen(
//                           appointment: appointment,
//                           motifName: motifName,
//                           serviceName: serviceName ?? "Pas de service",
//                           serviceTarif: serviceTarif ?? "Aucun Tarif",
//                           garageName: garageName ?? "Aucun nom pour le garage",
//                           garageSpeciality:
//                               garageSpeciality ?? "Aucun Spécialité",
//                           customerName:
//                               customerName ?? "Aucun nom pour le client",
//                           customerPhone:
//                               customerPhone ?? "Aucun télephone pour le client",
//                         ),
//                       ),
//                     );
//                   },
//                   child: Container(
//                     margin: const EdgeInsets.all(10),
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       borderRadius: const BorderRadius.all(Radius.circular(10)),
//                       boxShadow: const [
//                         BoxShadow(
//                           color: Colors.grey,
//                           spreadRadius: 4,
//                           blurRadius: 6,
//                           offset: Offset(1, 3),
//                         ),
//                       ],
//                     ),
//                     child: ClipPath(
//                       clipper: BottomRightCurveClipper(),
//                       child: Card(
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Stack(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.all(16.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             customerName ??
//                                                 "Nom du Responsable",
//                                             style: GoogleFonts.nunito(
//                                               fontSize: 18,
//                                               color: Colors.black,
//                                               fontWeight: FontWeight.w800,
//                                             ),
//                                           ),
//                                           Text(
//                                               customerPhone ??
//                                                   "Aucun Télephone",
//                                               style: GoogleFonts.nunito(
//                                                   fontSize: 14)),
//                                         ],
//                                       ),
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           ElevatedButton.icon(
//                                             style: ElevatedButton.styleFrom(
//                                               backgroundColor: getStatusColor(
//                                                   appointment.statut),
//                                               shape: RoundedRectangleBorder(
//                                                 borderRadius:
//                                                     BorderRadius.circular(8),
//                                               ),
//                                               padding: EdgeInsets.symmetric(
//                                                 vertical: 5,
//                                                 horizontal: 8,
//                                               ),
//                                               minimumSize: Size(50, 20),
//                                             ),
//                                             // icon: Icon(
//                                             //   Icons.check,
//                                             //   color: Colors.white,
//                                             //   size: 24,
//                                             // ),
//                                             label: Text(
//                                               appointment.statut ?? "Statut",
//                                               style: TextStyle(
//                                                 color: Colors.white,
//                                                 fontSize: 14,
//                                               ),
//                                             ),
//                                             onPressed: () async {},
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 15),
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             "DATE",
//                                             style: GoogleFonts.nunito(
//                                                 fontSize: 14,
//                                                 color: Colors.grey,
//                                                 fontWeight: FontWeight.w600),
//                                           ),
//                                           Row(
//                                             children: [
//                                               Icon(Icons.calendar_month,
//                                                   size: 16,
//                                                   color: const Color.fromARGB(
//                                                       255, 235, 133, 38)),
//                                               SizedBox(width: 5),
//                                               Text(
//                                                 appointment.date.toString(),
//                                                 style: GoogleFonts.nunito(
//                                                     fontSize: 16,
//                                                     color: const Color.fromARGB(
//                                                         255, 0, 102, 3),
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                               ),
//                                             ],
//                                           )
//                                         ],
//                                       ),
//                                       Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             "Heure",
//                                             style: GoogleFonts.nunito(
//                                                 fontSize: 14,
//                                                 color: Colors.grey,
//                                                 fontWeight: FontWeight.w600),
//                                           ),
//                                           Row(
//                                             children: [
//                                               Icon(Icons.lock_clock,
//                                                   size: 16,
//                                                   color: const Color.fromARGB(
//                                                       255, 235, 133, 38)),
//                                               SizedBox(width: 5),
//                                               Text(
//                                                 appointment.heure.toString(),
//                                                 style: GoogleFonts.nunito(
//                                                     fontSize: 16,
//                                                     color: Colors.black,
//                                                     fontWeight:
//                                                         FontWeight.w900),
//                                               ),
//                                             ],
//                                           )
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(height: 15),
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       // Badge pour le motif
//                                       Container(
//                                           padding: EdgeInsets.symmetric(
//                                               horizontal: 8, vertical: 4),
//                                           // decoration: BoxDecoration(
//                                           //   color: Colors.blueAccent,
//                                           //   borderRadius:
//                                           //       BorderRadius.circular(12),
//                                           // ),
//                                           child: Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Text(
//                                                 motifName,
//                                                 style: GoogleFonts.nunito(
//                                                     fontSize: 14,
//                                                     color: Colors.black,
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                               ),
//                                               SizedBox(
//                                                 width: 50,
//                                               ),
//                                               Text(
//                                                 "Tarif : $serviceTarif €",
//                                                 style: GoogleFonts.nunito(
//                                                     fontSize: 14,
//                                                     fontWeight:
//                                                         FontWeight.w600),
//                                               ),
//                                             ],
//                                           )),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             // Icône placée en bas à droite
//                             // Positioned(
//                             //   bottom: 0,
//                             //   right: 0,
//                             //   child: Container(
//                             //     height: 50,
//                             //     width: 50,
//                             //     decoration: BoxDecoration(
//                             //       color: const Color.fromARGB(255, 0, 102, 3),
//                             //       borderRadius: const BorderRadius.all(
//                             //           Radius.circular(30)),
//                             //     ),
//                             //     child: IconButton(
//                             //       icon: Icon(Icons.arrow_forward,
//                             //           color: Colors.white),
//                             //       onPressed: () {
//                             //         print((appointment.name ?? "METY"));
//                             //       },
//                             //     ),
//                             //   ),
//                             // ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             );
//           } else {
//             return const Center(child: Text("Aucun rendez-vous trouvé."));
//           }
//         },
//       ),
//     );
//   }
// }

// class BottomRightCurveClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     var path = Path();
//     path.lineTo(0, size.height);
//     path.lineTo(size.width, size.height);

//     // Créez la courbure vers le haut
//     path.quadraticBezierTo(
//         size.width, size.height - 30, size.width, size.height - 50);
//     path.lineTo(size.width, 0);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
//     return false;
//   }
// }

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

  List<Motifs> allMotifs = [];
  List<Services> allServices = [];
  List<Garage> allGarages = [];
  List<Client> allCustomers = [];

  final MotifsService _motifsService = MotifsService();
  final ServicesMotifsServices _servicesMotifsServices =
      ServicesMotifsServices();
  final GaragesService _garagesService = GaragesService();
  final CustomersService _customersService = CustomersService();
  List<Appointment> filteredAppointments =
      []; // Liste filtrée pour la recherche
  String searchQuery = ''; // Variable pour stocker la requête de recherche
  List<Appointment> allAppointments = [];
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    getFutureAppointments();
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
        filteredAppointments =
            appointments; // Initialize filtered with all appointments
      });
      print('Liste des rendez-vous récupérés : $appointments');
    } catch (e) {
      print("Erreur lors de la récupération des rendez-vous : $e");
    }
  }

// Méthode pour filtrer les rendez-vous en fonction de la requête de recherche
  void searchAppointments(String query) {
    setState(() {
      searchQuery = query;
      if (query.isEmpty) {
        filteredAppointments = allAppointments; // Show all if query is empty
      } else {
        filteredAppointments = allAppointments.where((appointment) {
          // Filter by customer name or date
          return appointment!.name!
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              appointment.date.toString().contains(query);
        }).toList();
      }
    });
  }

  String getMotifName(motif) {
    return motif.name ?? 'Motif inconnu';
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

// Méthode pour obtenir la couleur en fonction du statut
  Color getStatusColor(String? status) {
    switch (status) {
      case 'En attente':
        return Colors.blue; // Couleur pour 'En attente'
      case 'Accepter':
        return Colors.green; // Couleur pour 'Accepter'
      case 'Refuser':
        return Colors.red; // Couleur pour 'Refuser'
      default:
        return Colors.grey; // Couleur par défaut pour les statuts inconnus
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 800,
      child: FutureBuilder<List<Appointment>>(
        future: futureAppoitments,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // return const Center(child: CircularProgressIndicator());
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                child: Column(
                  children:
                      List.generate(4, (index) => const AppoitmentSkeleton()),
                ),
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
                child: Text("Erreur de chargement: ${snapshot.error}"));
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final appointment = snapshot.data![index];
                final motifName = getMotifName(appointment.service!.motif!);

                // Récupérer séparément le nom et le tarif du service
                final serviceInfo =
                    // getServiceInfo(appointment.service_id?.toString());
                    getServiceInfo(appointment.service);
                final serviceName = serviceInfo['name'];
                final serviceTarif = serviceInfo['tarif'];

                // Recuperer séparrement les infos du garage
                final garageInfo =
                    // getGarageInfo(appointment.garage_id?.toString());
                    getGarageInfo(appointment.garage!);
                final garageName = garageInfo['name'];
                final garageSpeciality = garageInfo['speciality'];

                // Recuperer séparrement les infos du client
                final customerInfo =
                    // getCustomerInfo(appointment.client_id?.toString());
                    getCustomerInfo(appointment.client);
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
                          garageName: garageName ?? "Aucun nom pour le garage",
                          garageSpeciality:
                              garageSpeciality ?? "Aucun Spécialité",
                          customerName:
                              customerName ?? "Aucun nom pour le client",
                          customerPhone:
                              customerPhone ?? "Aucun télephone pour le client",
                        ),
                      ),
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
                                              backgroundColor: getStatusColor(
                                                  appointment.statut),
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
                                            // icon: Icon(
                                            //   Icons.check,
                                            //   color: Colors.white,
                                            //   size: 24,
                                            // ),
                                            label: Text(
                                              appointment.statut ?? "Statut",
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
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Container(
  //     height: 800,
  //     child: FutureBuilder<List<Appointment>>(
  //       future: futureAppoitments,
  //       builder: (context, snapshot) {
  //         if (snapshot.connectionState == ConnectionState.waiting) {
  //           // return const Center(child: CircularProgressIndicator());
  //           return Center(
  //             child: Padding(
  //               padding: EdgeInsets.symmetric(vertical: 20.0),
  //               child: Column(
  //                 children:
  //                     List.generate(4, (index) => const AppoitmentSkeleton()),
  //               ),
  //             ),
  //           );
  //         } else if (snapshot.hasError) {
  //           return Center(
  //               child: Text("Erreur de chargement: ${snapshot.error}"));
  //         } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
  //           return ListView.builder(
  //             itemCount: snapshot.data!.length,
  //             itemBuilder: (context, index) {
  //               final appointment = snapshot.data![index];
  //               final motifName = getMotifName(appointment.service!.motif!);

  //               // Récupérer séparément le nom et le tarif du service
  //               final serviceInfo =
  //                   // getServiceInfo(appointment.service_id?.toString());
  //                   getServiceInfo(appointment.service);
  //               final serviceName = serviceInfo['name'];
  //               final serviceTarif = serviceInfo['tarif'];

  //               // Recuperer séparrement les infos du garage
  //               final garageInfo =
  //                   // getGarageInfo(appointment.garage_id?.toString());
  //                   getGarageInfo(appointment.garage!);
  //               final garageName = garageInfo['name'];
  //               final garageSpeciality = garageInfo['speciality'];

  //               // Recuperer séparrement les infos du client
  //               final customerInfo =
  //                   // getCustomerInfo(appointment.client_id?.toString());
  //                   getCustomerInfo(appointment.client);
  //               final customerName = customerInfo['name'];
  //               final customerPhone = customerInfo['phone'];

  //               return GestureDetector(
  //                 onTap: () {
  //                   Navigator.push(
  //                     context,
  //                     MaterialPageRoute(
  //                       builder: (context) => AppoitmentDetailScreen(
  //                         appointment: appointment,
  //                         motifName: motifName,
  //                         serviceName: serviceName ?? "Pas de service",
  //                         serviceTarif: serviceTarif ?? "Aucun Tarif",
  //                         garageName: garageName ?? "Aucun nom pour le garage",
  //                         garageSpeciality:
  //                             garageSpeciality ?? "Aucun Spécialité",
  //                         customerName:
  //                             customerName ?? "Aucun nom pour le client",
  //                         customerPhone:
  //                             customerPhone ?? "Aucun télephone pour le client",
  //                       ),
  //                     ),
  //                   );
  //                 },
  //                 child: Container(
  //                   margin: const EdgeInsets.all(10),
  //                   width: double.infinity,
  //                   decoration: BoxDecoration(
  //                     borderRadius: const BorderRadius.all(Radius.circular(10)),
  //                     boxShadow: const [
  //                       BoxShadow(
  //                         color: Colors.grey,
  //                         spreadRadius: 4,
  //                         blurRadius: 6,
  //                         offset: Offset(1, 3),
  //                       ),
  //                     ],
  //                   ),
  //                   child: ClipPath(
  //                     clipper: BottomRightCurveClipper(),
  //                     child: Card(
  //                       shape: RoundedRectangleBorder(
  //                         borderRadius: BorderRadius.circular(12),
  //                       ),
  //                       child: Stack(
  //                         children: [
  //                           Padding(
  //                             padding: const EdgeInsets.all(16.0),
  //                             child: Column(
  //                               crossAxisAlignment: CrossAxisAlignment.start,
  //                               children: [
  //                                 Row(
  //                                   mainAxisAlignment:
  //                                       MainAxisAlignment.spaceBetween,
  //                                   children: [
  //                                     Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         Text(
  //                                           customerName ??
  //                                               "Nom du Responsable",
  //                                           style: GoogleFonts.nunito(
  //                                             fontSize: 18,
  //                                             color: Colors.black,
  //                                             fontWeight: FontWeight.w800,
  //                                           ),
  //                                         ),
  //                                         Text(
  //                                             customerPhone ??
  //                                                 "Aucun Télephone",
  //                                             style: GoogleFonts.nunito(
  //                                                 fontSize: 14)),
  //                                       ],
  //                                     ),
  //                                     Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         ElevatedButton.icon(
  //                                           style: ElevatedButton.styleFrom(
  //                                             backgroundColor: getStatusColor(
  //                                                 appointment.statut),
  //                                             shape: RoundedRectangleBorder(
  //                                               borderRadius:
  //                                                   BorderRadius.circular(8),
  //                                             ),
  //                                             padding: EdgeInsets.symmetric(
  //                                               vertical: 5,
  //                                               horizontal: 8,
  //                                             ),
  //                                             minimumSize: Size(50, 20),
  //                                           ),
  //                                           // icon: Icon(
  //                                           //   Icons.check,
  //                                           //   color: Colors.white,
  //                                           //   size: 24,
  //                                           // ),
  //                                           label: Text(
  //                                             appointment.statut ?? "Statut",
  //                                             style: TextStyle(
  //                                               color: Colors.white,
  //                                               fontSize: 14,
  //                                             ),
  //                                           ),
  //                                           onPressed: () async {},
  //                                         ),
  //                                       ],
  //                                     ),
  //                                   ],
  //                                 ),
  //                                 const SizedBox(height: 15),
  //                                 Row(
  //                                   mainAxisAlignment:
  //                                       MainAxisAlignment.spaceBetween,
  //                                   children: [
  //                                     Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         Text(
  //                                           "DATE",
  //                                           style: GoogleFonts.nunito(
  //                                               fontSize: 14,
  //                                               color: Colors.grey,
  //                                               fontWeight: FontWeight.w600),
  //                                         ),
  //                                         Row(
  //                                           children: [
  //                                             Icon(Icons.calendar_month,
  //                                                 size: 16,
  //                                                 color: const Color.fromARGB(
  //                                                     255, 235, 133, 38)),
  //                                             SizedBox(width: 5),
  //                                             Text(
  //                                               appointment.date.toString(),
  //                                               style: GoogleFonts.nunito(
  //                                                   fontSize: 16,
  //                                                   color: const Color.fromARGB(
  //                                                       255, 0, 102, 3),
  //                                                   fontWeight:
  //                                                       FontWeight.bold),
  //                                             ),
  //                                           ],
  //                                         )
  //                                       ],
  //                                     ),
  //                                     Column(
  //                                       crossAxisAlignment:
  //                                           CrossAxisAlignment.start,
  //                                       children: [
  //                                         Text(
  //                                           "Heure",
  //                                           style: GoogleFonts.nunito(
  //                                               fontSize: 14,
  //                                               color: Colors.grey,
  //                                               fontWeight: FontWeight.w600),
  //                                         ),
  //                                         Row(
  //                                           children: [
  //                                             Icon(Icons.lock_clock,
  //                                                 size: 16,
  //                                                 color: const Color.fromARGB(
  //                                                     255, 235, 133, 38)),
  //                                             SizedBox(width: 5),
  //                                             Text(
  //                                               appointment.heure.toString(),
  //                                               style: GoogleFonts.nunito(
  //                                                   fontSize: 16,
  //                                                   color: Colors.black,
  //                                                   fontWeight:
  //                                                       FontWeight.w900),
  //                                             ),
  //                                           ],
  //                                         )
  //                                       ],
  //                                     ),
  //                                   ],
  //                                 ),
  //                                 SizedBox(height: 15),
  //                                 Row(
  //                                   mainAxisAlignment:
  //                                       MainAxisAlignment.spaceBetween,
  //                                   children: [
  //                                     // Badge pour le motif
  //                                     Container(
  //                                         padding: EdgeInsets.symmetric(
  //                                             horizontal: 8, vertical: 4),
  //                                         // decoration: BoxDecoration(
  //                                         //   color: Colors.blueAccent,
  //                                         //   borderRadius:
  //                                         //       BorderRadius.circular(12),
  //                                         // ),
  //                                         child: Row(
  //                                           mainAxisAlignment:
  //                                               MainAxisAlignment.spaceBetween,
  //                                           children: [
  //                                             Text(
  //                                               motifName,
  //                                               style: GoogleFonts.nunito(
  //                                                   fontSize: 14,
  //                                                   color: Colors.black,
  //                                                   fontWeight:
  //                                                       FontWeight.bold),
  //                                             ),
  //                                             SizedBox(
  //                                               width: 50,
  //                                             ),
  //                                             Text(
  //                                               "Tarif : $serviceTarif €",
  //                                               style: GoogleFonts.nunito(
  //                                                   fontSize: 14,
  //                                                   fontWeight:
  //                                                       FontWeight.w600),
  //                                             ),
  //                                           ],
  //                                         )),
  //                                   ],
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               );
  //             },
  //           );
  //         } else {
  //           return const Center(child: Text("Aucun rendez-vous trouvé."));
  //         }
  //       },
  //     ),
  //   );
  // }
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
