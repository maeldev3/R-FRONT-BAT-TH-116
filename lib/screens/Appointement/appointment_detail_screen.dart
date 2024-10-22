import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppoitmentDetailScreen extends StatelessWidget {
  final Appointment appointment;
  final String motifName;
  final String serviceName;
  final String serviceTarif;
  final String garageName;
  final String garageSpeciality;

  const AppoitmentDetailScreen({
    required this.appointment,
    required this.motifName,
    required this.serviceName,
    required this.serviceTarif,
    required this.garageName,
    required this.garageSpeciality,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("Détail du rendez-vous"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date and Time Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDateTimeInfo(
                  icon: Icons.calendar_month,
                  label: "Date du Rendez-vous",
                  value: appointment.date.toString(),
                  color: const Color.fromARGB(255, 0, 102, 3),
                ),
                _buildDateTimeInfo(
                  icon: Icons.lock_clock,
                  label: "Heure",
                  value: appointment.heure.toString(),
                  color: Colors.black,
                ),
              ],
            ),
            SizedBox(height: 30),

            // Client and Garage Sections Side by Side
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: _buildClientGarageInfo(
                        "A propos du client", appointment.name, motifName)),
                SizedBox(width: 10), // Space between the two sections
                Expanded(
                    child: _buildClientGarageInfo(
                        "A propos du Garage", garageName, garageSpeciality)),
              ],
            ),

            SizedBox(height: 30),

            // Appointment Description
            Text(
              "Description du Rendez-vous",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              appointment.description ?? "Pas de description",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 30),

            // Additional Information
            _buildInfoRow("Motif du Rendez-vous: ", motifName),
            _buildInfoRow("Services : ", serviceName),
            _buildInfoRow("Tarifs du rendez-vous : ",
                appointment.tarif.toString() + ' €'),
            Spacer(),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Column(
                    children: [
                      ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 15),
                              backgroundColor: Colors.green),
                          child:
                              Text("Accepter", style: TextStyle(fontSize: 18)))
                    ],
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Column(
                    children: [
                      ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 15),
                              backgroundColor: Colors.blue),
                          child:
                              Text("Confirmer", style: TextStyle(fontSize: 18)))
                    ],
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Column(
                    children: [
                      ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 15),
                              backgroundColor: Colors.red),
                          child:
                              Text("Refuser", style: TextStyle(fontSize: 18)))
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // Helper method to build the date and time display
  Widget _buildDateTimeInfo({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.nunito(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 5),
        Row(
          children: [
            Icon(icon,
                size: 16, color: const Color.fromARGB(255, 235, 133, 38)),
            SizedBox(width: 5),
            Text(
              value,
              style: GoogleFonts.nunito(
                  fontSize: 16, color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  // Helper method to build client or garage information
  Widget _buildClientGarageInfo(String title, String? name, String subtitle) {
    // return Column(
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   children: [
    //     Text(
    //       title,
    //       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    //     ),
    //     SizedBox(height: 10),
    //     SingleChildScrollView(
    //       scrollDirection: Axis.horizontal,
    //       child: Row(
    //         children: [
    //           CircleAvatar(
    //             backgroundColor: const Color.fromARGB(255, 25, 62, 88),
    //             radius: 30,
    //             child: Image.network(
    //               'https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg',
    //               width: 16,
    //             ),
    //           ),
    //           SizedBox(width: 20),
    //           Column(
    //             crossAxisAlignment: CrossAxisAlignment.start,
    //             children: [
    //               Text(
    //                 name ?? "Aucun Nom",
    //                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    //               ),
    //               SizedBox(height: 5),
    //               Text(
    //                 subtitle,
    //                 style: TextStyle(fontSize: 16, color: Colors.grey[700]),
    //               ),
    //             ],
    //           ),
    //         ],
    //       ),
    //     )
    //   ],
    // );

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.amber,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(color: Colors.grey, blurRadius: 5, spreadRadius: 2)
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 25, 62, 88),
                  radius: 30,
                  child: Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg',
                    width: 16,
                  ),
                ),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name ?? "Aucun Nom",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            value,
            style: TextStyle(fontSize: 16, color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}
