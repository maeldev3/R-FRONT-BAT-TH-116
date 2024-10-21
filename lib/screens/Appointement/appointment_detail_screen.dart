import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppoitmentDetailScreen extends StatelessWidget {
  final Appointment appointment;
  final String motifName; // Add the motif name parameter
  const AppoitmentDetailScreen(
      {required this.appointment, required this.motifName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(motifName),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "A propos du client",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blue[50],
                  radius: 30,
                  child: Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg',
                    width: 30,
                  ),
                ),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.name ?? "Aucun Nom",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                      motifName,
                      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    ),
                  ],
                )
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      "Date du Rendez-vous",
                      style: GoogleFonts.nunito(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.w600),
                    ),
                    Row(
                      children: [
                        Icon(Icons.calendar_month,
                            size: 16,
                            color: const Color.fromARGB(255, 235, 133, 38)),
                        SizedBox(width: 5),
                        Text(
                          appointment.date.toString(),
                          style: GoogleFonts.nunito(
                              fontSize: 16,
                              color: const Color.fromARGB(255, 0, 102, 3),
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    )
                  ],
                ),
                Column(
                  children: [
                    Text(
                      "Heure",
                      style: GoogleFonts.nunito(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.w600),
                    ),
                    Row(
                      children: [
                        Icon(Icons.lock_clock,
                            size: 16,
                            color: const Color.fromARGB(255, 235, 133, 38)),
                        SizedBox(width: 5),
                        Text(
                          appointment.heure.toString(),
                          style: GoogleFonts.nunito(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight.w900),
                        ),
                      ],
                    )
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),

            // Job details
            Text(
              "Description du Rendez-vous",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              appointment.description ?? "Pas de description",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(
              height: 30,
            ),

            Row(
              children: [
                Text(
                  "Motif du Rendez-vous: ",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  motifName,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "Services : ",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  motifName,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
              ],
            ),
            Spacer(),

            // Apply button
            Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  // primary: Colors.green,
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                ),
                child: Text("Accepter", style: TextStyle(fontSize: 18)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
