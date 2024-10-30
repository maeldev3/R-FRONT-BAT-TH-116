import 'dart:async';
import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:automoto/services/Appointment/appointment_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppoitmentDetailScreen extends StatefulWidget {
  final Appointment appointment;
  final String motifName;
  final String serviceName;
  final String serviceTarif;
  final String garageName;
  final String garageSpeciality;
  final String customerName;
  final String customerPhone;

  const AppoitmentDetailScreen({
    required this.appointment,
    required this.motifName,
    required this.serviceName,
    required this.serviceTarif,
    required this.garageName,
    required this.garageSpeciality,
    required this.customerName,
    required this.customerPhone,
  });

  @override
  _AppoitmentDetailScreenState createState() => _AppoitmentDetailScreenState();
}

class _AppoitmentDetailScreenState extends State<AppoitmentDetailScreen> {
  final StreamController<String> _statusController = StreamController<String>();

  @override
  void initState() {
    super.initState();
    _statusController.add(widget.appointment.statut ?? "Aucun statut");
  }

  @override
  void dispose() {
    _statusController.close();
    super.dispose();
  }

  void _updateAppointmentStatus(String statut) async {
    setState(() {
      loadingStatus = statut;
    });

    await AppointmentService()
        .updateAppointmentStatus(widget.appointment.id ?? 1, statut);

    setState(() {
      loadingStatus = null;
    });

    _statusController.add(statut);
  }

  String? loadingStatus;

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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDateTimeInfo(
                  icon: Icons.calendar_month,
                  label: "Date du Rendez-vous",
                  value: widget.appointment.date.toString(),
                  color: const Color.fromARGB(255, 0, 102, 3),
                ),
                _buildDateTimeInfo(
                  icon: Icons.lock_clock,
                  label: "Heure",
                  value: widget.appointment.heure.toString(),
                  color: Colors.black,
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: _buildClientGarageInfo("A propos du client",
                      widget.customerName, widget.motifName),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _buildClientGarageInfo("A propos du Garage",
                      widget.garageName, widget.garageSpeciality),
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              "Description du Rendez-vous",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              widget.appointment.description ?? "Pas de description",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 30),
            _buildInfoRow("Motif du Rendez-vous: ", widget.motifName),
            _buildInfoRow("Services : ", widget.serviceName),
            _buildInfoRow(
                "Tarifs du rendez-vous : ", '${widget.appointment.tarif} €'),
            Spacer(),
            StreamBuilder<String>(
              stream: _statusController.stream,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return Container();
                return snapshot.data == "En attente"
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildStatusButton("Accepter", Colors.green),
                          _buildStatusButton("Confirmer", Colors.blue),
                          _buildStatusButton("Refuser", Colors.red),
                        ],
                      )
                    : _buildStatusButton(
                        snapshot.data ?? "En attente", Colors.grey);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusButton(String statut, Color color) {
    return ElevatedButton(
      onPressed: loadingStatus == statut
          ? null
          : () {
              _updateAppointmentStatus(statut);
            },
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        backgroundColor: color,
      ),
      child: loadingStatus == statut
          ? CircularProgressIndicator(
              color: Colors.white,
            )
          : Text(
              statut,
              style: TextStyle(fontSize: 15, color: Colors.white),
            ),
    );
  }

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

  Widget _buildClientGarageInfo(String title, String? name, String subtitle) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.amber,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: Colors.grey, blurRadius: 5, spreadRadius: 2)
        ],
      ),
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
          ),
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
