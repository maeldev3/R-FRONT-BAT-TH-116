import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:automoto/repositories/appointment/appointment_repository.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart'; // Import pour formater la date

class AddAppointmentFromScreen extends StatefulWidget {
  const AddAppointmentFromScreen({super.key});

  @override
  State<AddAppointmentFromScreen> createState() =>
      _AddAppointmentFromScreenState();
}

class _AddAppointmentFromScreenState extends State<AddAppointmentFromScreen> {
  final _formKey = GlobalKey<FormState>();

  Appointment newAppointment = Appointment();
  final _appointmentRepository = ApointementRepository();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _heureController = TextEditingController();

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
      final appointment = Appointment(
          name: _nameController.text,
          heure: _heureController.text,
          date: _dateController.text);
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
