import 'package:flutter/material.dart';
import '../../models/appointement.dart';
import '../../services/api_appointement.dart';
import '../../repositories/appointement_repository.dart';

class ApppointementFormScreen extends StatefulWidget {
  @override
  _AppointementFormScreenState createState() => _AppointementFormScreenState();
}

class _AppointementFormScreenState extends State<ApppointementFormScreen> {
  final _formKey = GlobalKey<FormState>();
  Appointement newApointment = Appointement();
  final _rdvRepository = ApointementRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Créer une Réservation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Nom'),
                onSaved: (value) {
                  newApointment.name = value;
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'ID du Client'),
                keyboardType: TextInputType.number,
                onSaved: (value) {
                  newApointment.clientId = int.tryParse(value!);
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'ID du Service'),
                keyboardType: TextInputType.number,
                onSaved: (value) {
                  newApointment.serviceId = int.tryParse(value!);
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Tarif'),
                keyboardType: TextInputType.number,
                onSaved: (value) {
                  newApointment.tarif = double.tryParse(value!);
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Statut'),
                onSaved: (value) {
                  newApointment.statut = value;
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Description'),
                onSaved: (value) {
                  newApointment.description = value;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    // Appel de la fonction pour créer une réservation
                    // BookingService().createBooking(newApointment);
                    await _rdvRepository.createRdv(newApointment);
                  }
                },
                child: Text('Créer la Réservation'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
