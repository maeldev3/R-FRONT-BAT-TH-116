import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:automoto/repositories/appointment/appointment_repository.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart'; // Import pour formater la date

class AddAppointmentFromScreen extends StatefulWidget {
  final int garageId;
  // final int clientId;

  const AddAppointmentFromScreen({super.key, required this.garageId});

  @override
  State<AddAppointmentFromScreen> createState() =>
      _AddAppointmentFromScreenState();
}

class _AddAppointmentFromScreenState extends State<AddAppointmentFromScreen> {
  final _formKey = GlobalKey<FormState>();

  Appointment newAppointment = Appointment();
  final _appointmentRepository = ApointmentRepository();

  final AuthService _authService = AuthService();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _heureController = TextEditingController();
  final TextEditingController _motifController = TextEditingController();
  final TextEditingController _serviceIdController = TextEditingController();
  final TextEditingController _tarifController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _garageIdController = TextEditingController();
  final TextEditingController _clientIdController = TextEditingController();

  String? _clientId;

  @override
  void initState() {
    super.initState();
    _garageIdController.text = widget.garageId.toString();

    _authService.getUserId().then((userId) {
      setState(() {
        _clientId = userId?.toString();
        print("USERIDDD===$_clientId");
      });
    });
  }

// Fonction pour afficher le sélecteur de date
  Future<void> _selectDate(
      BuildContext context, TextEditingController controller) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      controller.text = formattedDate;
    }
  }

  //Fonction pour selectionner la date
  Future<void> _selectTime(
      BuildContext context, TextEditingController controller) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      final now = DateTime.now();
      final formattedTime = DateFormat('HH:mm').format(DateTime(
          now.year, now.month, now.day, pickedTime.hour, pickedTime.minute));
      controller.text = formattedTime;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("RDV"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(
                  controller: _nameController, label: 'Nom du Client'),
              SizedBox(height: 10),
              _buildTextField(
                  controller: _motifController, label: 'Motif du rendez-vous'),
              SizedBox(height: 10),
              _buildTextField(
                  controller: _serviceIdController, label: 'Service proposer'),
              // SizedBox(height: 10),
              // _buildTextField(controller: _clientIdController, label: 'Client'),

              SizedBox(height: 10),
              // _buildTextField(
              //     controller:
              //         TextEditingController(text: widget.garageId.toString()),
              //     label: 'Garage',
              //     inputType: TextInputType.number,
              //     maxLines: 1),
              // SizedBox(height: 10),
              _buildTextField(
                  controller: _tarifController, label: 'Tarif du service'),
              SizedBox(height: 10),
              _buildTextField(
                  controller: _descriptionController, label: 'Description'),
              SizedBox(height: 10),

              // Utilisation d'un champ de saisie non éditable pour la date, avec un bouton pour le sélecteur
              GestureDetector(
                onTap: () => _selectDate(context, _dateController),
                child: AbsorbPointer(
                  child: _buildTextField(
                    controller: _dateController,
                    label: 'Date de Rendez-vous',
                    inputType: TextInputType.datetime,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _selectTime(context, _heureController),
                child: AbsorbPointer(
                  child: _buildTextField(
                      controller: _heureController,
                      label: 'Heure de Rendez-vous',
                      inputType: TextInputType.datetime),
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: _submitedAppointment,
                child: Text(
                  'Soumettre',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      {required TextEditingController controller,
      required String label,
      TextInputType inputType = TextInputType.text,
      int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Ce champ est requis';
          }
          return null;
        },
      ),
    );
  }

  Future<void> _submitedAppointment() async {
    if (_formKey.currentState!.validate() ?? false) {
      final motifId = int.tryParse(_motifController.text);
      final serviceId = int.tryParse(_serviceIdController.text);
      // final clientId = int.tryParse(_clientIdController.text);
      final clientId = int.tryParse(_clientId!);
      // final garageId = int.tryParse(_garageIdController.text);
      final garageId = widget.garageId;
      final tarif = double.tryParse(_tarifController.text);

      if (motifId == null) {
        // Si la conversion échoue, afficher un message d'erreur
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Le motif doit être un nombre entier.')),
        );
        return; // Arrêter le processus si la conversion échoue
      }
      if (serviceId == null) {
        // Si la conversion échoue, afficher un message d'erreur
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Le Service doit être un nombre entier.')),
        );
        return; // Arrêter le processus si la conversion échoue
      }

      if (clientId == null) {
        // Si la conversion échoue, afficher un message d'erreur
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Le ID du Client doit être un nombre entier.')),
        );
        return; // Arrêter le processus si la conversion échoue
      }

      if (garageId == null) {
        // Si la conversion échoue, afficher un message d'erreur
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Le Id Du Garage doit être un nombre entier.')),
        );
        return; // Arrêter le processus si la conversion échoue
      }

      if (tarif == null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Le tarif doit être nombre décimal valide')));
        return;
      }

      final appointment = Appointment(
          name: _nameController.text,
          motif_id: motifId,
          service_id: serviceId,
          client_id: clientId,
          garage_id: garageId,
          heure: _heureController.text,
          description: _descriptionController.text,
          date: _dateController.text,
          tarif: tarif);
      try {
        await _appointmentRepository.createRdv(appointment);
        Fluttertoast.showToast(
            msg: "Rendez-vous envoyé avec succès",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de l\'ajout de rendez-vous: $e')),
        );
      }
    }
  }
}
