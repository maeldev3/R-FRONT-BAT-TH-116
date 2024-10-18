// import 'dart:developer';
// import 'package:automoto/models/appointment/appointment_model.dart';
// import 'package:automoto/models/motifs/motif_model.dart';
// import 'package:automoto/models/services/services_model.dart';
// import 'package:automoto/repositories/appointment/appointment_repository.dart';
// import 'package:automoto/services/Motifs/motifs_service.dart';
// import 'package:automoto/services/auth_service.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:intl/intl.dart'; // Import pour formater la date

// class AddAppointmentFromScreen extends StatefulWidget {
//   final int garageId;
//   // final int clientId;

//   const AddAppointmentFromScreen({super.key, required this.garageId});

//   @override
//   State<AddAppointmentFromScreen> createState() =>
//       _AddAppointmentFromScreenState();
// }

// class _AddAppointmentFromScreenState extends State<AddAppointmentFromScreen> {
//   final _formKey = GlobalKey<FormState>();

//   Appointment newAppointment = Appointment();
//   final _appointmentRepository = ApointmentRepository();

//   final AuthService _authService = AuthService();
//   final MotifsService _motifsService = MotifsService();

//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _dateController = TextEditingController();
//   final TextEditingController _heureController = TextEditingController();
//   final TextEditingController _motifController = TextEditingController();
//   final TextEditingController _serviceIdController = TextEditingController();
//   final TextEditingController _tarifController = TextEditingController();
//   final TextEditingController _descriptionController = TextEditingController();
//   final TextEditingController _garageIdController = TextEditingController();
//   final TextEditingController _clientIdController = TextEditingController();

//   String? _clientId;

//   List<Motifs> _motifsList = [];
//   List<Services> _servicesMotifsList = [];

//   Motifs? _selectedMotifs;
//   Services? _selectedServicesByMotif;

//   @override
//   void initState() {
//     super.initState();
//     _garageIdController.text = widget.garageId.toString();

//     _authService.getUserId().then((userId) {
//       setState(() {
//         _clientId = userId?.toString();
//         print("USERIDDD===$_clientId");
//       });
//     });

//     _loadMotifs();
//     // _loadServicesByMotif();
//   }

//   //Lister tous les motifs
//   Future<void> _loadMotifs() async {
//     try {
//       List<Motifs> motifs = await _motifsService.fetchAllMotifs();
//       setState(() {
//         _motifsList = motifs;
//       });
//     } catch (e) {
//       Fluttertoast.showToast(
//         msg: 'Erreur lors de la récupération des Motifs: $e',
//         toastLength: Toast.LENGTH_LONG,
//         gravity: ToastGravity.BOTTOM,
//       );
//     }
//   }

//   //lister tous les services d'un motif
//   Future<void> _loadServicesByMotif(int motifId) async {
//     try {
//       List<Services> servicesMotif =
//           await _motifsService.fetchAllServicesByMotifId(motifId);
//       setState(() {
//         _servicesMotifsList = servicesMotif;
//         print("SERVICE");
//       });
//     } catch (e) {
//       Fluttertoast.showToast(
//         msg: 'Erreur lors de la récupération des Services d\'un Motif: $e',
//         toastLength: Toast.LENGTH_LONG,
//         gravity: ToastGravity.BOTTOM,
//       );
//     }
//   }

// // Fonction pour afficher le sélecteur de date
//   Future<void> _selectDate(
//       BuildContext context, TextEditingController controller) async {
//     final DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );

//     if (pickedDate != null) {
//       final formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
//       controller.text = formattedDate;
//     }
//   }

//   //Fonction pour selectionner la date
//   Future<void> _selectTime(
//       BuildContext context, TextEditingController controller) async {
//     final TimeOfDay? pickedTime = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//     );

//     if (pickedTime != null) {
//       final now = DateTime.now();
//       final formattedTime = DateFormat('HH:mm').format(DateTime(
//           now.year, now.month, now.day, pickedTime.hour, pickedTime.minute));
//       controller.text = formattedTime;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("RDV"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               _buildTextField(
//                   controller: _nameController, label: 'Nom du Client'),
//               SizedBox(height: 10),

//               DropdownButtonFormField<Motifs>(
//                 decoration: InputDecoration(
//                     labelText: 'Choisir un Motif',
//                     border: OutlineInputBorder()),
//                 value: _selectedMotifs,
//                 items: _motifsList.map((Motifs motifs) {
//                   return DropdownMenuItem<Motifs>(
//                     value: motifs,
//                     child: Text(motifs.name ?? ''),
//                   );
//                 }).toList(),
//                 onChanged: (Motifs? newValue) {
//                   setState(() {
//                     _selectedMotifs = newValue;
//                     _tarifController.text = '';
//                     _selectedServicesByMotif =
//                         null; // Réinitialiser le service sélectionné
//                     _loadServicesByMotif(int.parse(_selectedMotifs?.id ?? '0'));
//                   });
//                 },
//                 validator: (value) {
//                   if (value == null) {
//                     return "Veuillez sélectionner un motif";
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 10),

//               DropdownButtonFormField<Services>(
//                 decoration: InputDecoration(
//                     labelText: 'Choisir un Service',
//                     border: OutlineInputBorder()),
//                 value: _selectedServicesByMotif,
//                 items: _servicesMotifsList.map((Services services) {
//                   return DropdownMenuItem<Services>(
//                       value: services, child: Text(services.name ?? ''));
//                 }).toList(),
//                 onChanged: (Services? newValue) {
//                   setState(() {
//                     _selectedServicesByMotif = newValue;
//                     _tarifController.text =
//                         _selectedServicesByMotif?.tarif ?? '';
//                   });
//                 },
//                 validator: (value) {
//                   if (value == null) {
//                     return 'Veuillez sélectionner un service';
//                   }
//                   return null;
//                 },
//               ),

//               SizedBox(height: 10),

//               GestureDetector(
//                 onTap: () {},
//                 child: AbsorbPointer(
//                   child: _buildTextField(
//                       controller: _tarifController,
//                       label: 'Tarif du service',
//                       inputType: TextInputType.number),
//                 ),
//               ),

//               SizedBox(height: 10),

//               // Utilisation d'un champ de saisie non éditable pour la date, avec un bouton pour le sélecteur
//               GestureDetector(
//                 onTap: () => _selectDate(context, _dateController),
//                 child: AbsorbPointer(
//                   child: _buildTextField(
//                     controller: _dateController,
//                     label: 'Date de Rendez-vous',
//                     inputType: TextInputType.datetime,
//                   ),
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () => _selectTime(context, _heureController),
//                 child: AbsorbPointer(
//                   child: _buildTextField(
//                       controller: _heureController,
//                       label: 'Heure de Rendez-vous',
//                       inputType: TextInputType.datetime),
//                 ),
//               ),
//               SizedBox(height: 10),

//               TextField(
//                 maxLines: 5,
//                 controller: _descriptionController,
//                 decoration: InputDecoration(
//                     labelText: 'Description', border: OutlineInputBorder()),
//               ),
//               SizedBox(height: 10),
//               ElevatedButton.icon(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blueAccent,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8)),
//                 ),
//                 icon: Icon(Icons.add, color: Colors.white),
//                 label:
//                     Text('Rendez-vous', style: TextStyle(color: Colors.white)),
//                 onPressed: _submitedAppointment,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(
//       {required TextEditingController controller,
//       required String label,
//       TextInputType inputType = TextInputType.text,
//       int maxLines = 1}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: inputType,
//         maxLines: maxLines,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(),
//         ),
//         validator: (value) {
//           if (value == null || value.isEmpty) {
//             return 'Ce champ est requis';
//           }
//           return null;
//         },
//       ),
//     );
//   }

//   Future<void> _submitedAppointment() async {
//     if (_formKey.currentState!.validate() ?? false) {
//       final motifId = _selectedMotifs != null
//           ? int.tryParse(_selectedMotifs!.id ?? '')
//           : null;
//       final serviceId = int.tryParse(_selectedServicesByMotif?.id ?? '');
//       final clientId = int.tryParse(_clientId!);
//       final garageId = widget.garageId;
//       final tarif = double.tryParse(_tarifController.text);

//       if (motifId == null ||
//           serviceId == null ||
//           clientId == null ||
//           tarif == null) {
//         Fluttertoast.showToast(msg: 'Certaines valeurs sont invalides.');
//         return;
//       }
//       final appointment = Appointment(
//           name: _nameController.text,
//           motif_id: motifId,
//           service_id: serviceId,
//           client_id: clientId,
//           garage_id: garageId,
//           heure: _heureController.text,
//           description: _descriptionController.text,
//           date: _dateController.text,
//           tarif: tarif);
//       try {
//         await _appointmentRepository.createRdv(appointment);
//         Fluttertoast.showToast(
//             msg: "Rendez-vous envoyé avec succès",
//             toastLength: Toast.LENGTH_SHORT,
//             gravity: ToastGravity.BOTTOM);
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Erreur lors de l\'ajout de rendez-vous: $e')),
//         );
//       }
//     }
//   }
// }

import 'dart:developer';
import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/models/services/services_model.dart';
import 'package:automoto/repositories/appointment/appointment_repository.dart';
import 'package:automoto/services/Motifs/motifs_service.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

class AddAppointmentFromScreen extends StatefulWidget {
  final int garageId;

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
  final MotifsService _motifsService = MotifsService();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _heureController = TextEditingController();
  final TextEditingController _tarifController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String? _clientId;
  List<Motifs> _motifsList = [];
  List<Services> _servicesMotifsList = [];
  Motifs? _selectedMotifs;
  Services? _selectedServicesByMotif;

  @override
  void initState() {
    super.initState();
    _loadMotifs();
    _authService.getUserId().then((userId) {
      setState(() {
        _clientId = userId?.toString();
      });
    });
  }

  Future<void> _loadMotifs() async {
    try {
      List<Motifs> motifs = await _motifsService.fetchAllMotifs();
      setState(() {
        _motifsList = motifs;
      });
    } catch (e) {
      Fluttertoast.showToast(
          msg: 'Erreur lors de la récupération des Motifs: $e',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM);
    }
  }

  Future<void> _loadServicesByMotif(int motifId) async {
    try {
      List<Services> servicesMotif =
          await _motifsService.fetchAllServicesByMotifId(motifId);
      setState(() {
        _servicesMotifsList = servicesMotif;
      });
    } catch (e) {
      Fluttertoast.showToast(
          msg: 'Erreur lors de la récupération des Services d\'un Motif: $e',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM);
    }
  }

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

  Future<void> _selectTime(
      BuildContext context, TextEditingController controller) async {
    final TimeOfDay? pickedTime =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());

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
        title: Text("Demande de rendez-vous"),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(controller: _nameController, label: 'Votre Nom'),
              SizedBox(height: 10),
              _buildDropdown(
                label: 'Choisir un Motif',
                value: _selectedMotifs,
                items: _motifsList
                    .map((motif) => DropdownMenuItem<Motifs>(
                        value: motif, child: Text(motif.name ?? '')))
                    .toList(),
                onChanged: (Motifs? newValue) {
                  setState(() {
                    _selectedMotifs = newValue;
                    _tarifController.clear();
                    _selectedServicesByMotif = null;
                    if (newValue != null)
                      _loadServicesByMotif(int.parse(newValue.id ?? '0'));
                  });
                },
                validator: (value) =>
                    value == null ? "Veuillez sélectionner un motif" : null,
              ),
              SizedBox(height: 10),
              _buildDropdown(
                label: 'Choisir un Service',
                value: _selectedServicesByMotif,
                items: _servicesMotifsList
                    .map((service) => DropdownMenuItem<Services>(
                        value: service, child: Text(service.name ?? '')))
                    .toList(),
                onChanged: (Services? newValue) {
                  setState(() {
                    _selectedServicesByMotif = newValue;
                    _tarifController.text = newValue?.tarif ?? '';
                  });
                },
                validator: (value) =>
                    value == null ? 'Veuillez sélectionner un service' : null,
              ),
              SizedBox(height: 10),
              GestureDetector(
                onTap: () {},
                child: AbsorbPointer(
                  child: _buildTextField(
                      controller: _tarifController,
                      label: 'Tarif du service',
                      inputType: TextInputType.number),
                ),
              ),
              SizedBox(height: 10),
              _buildDateTimeField(
                  label: 'Date de Rendez-vous',
                  controller: _dateController,
                  onTap: () => _selectDate(context, _dateController)),
              SizedBox(height: 10),
              _buildDateTimeField(
                  label: 'Heure de Rendez-vous',
                  controller: _heureController,
                  onTap: () => _selectTime(context, _heureController)),
              SizedBox(height: 10),
              _buildTextField(
                  controller: _descriptionController,
                  label: 'Description',
                  maxLines: 5),
              SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                icon: Icon(Icons.add, color: Colors.white),
                label: Text('Ajouter Rendez-vous',
                    style: TextStyle(color: Colors.white)),
                onPressed: _submitedAppointment,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType? inputType,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
    int? maxLines, // Paramètre pour le nombre maximum de lignes
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.0),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        inputFormatters: inputFormatters,
        maxLines: maxLines ?? 1, // Définit le nombre de lignes, par défaut 1
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[300],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        ),
        validator: validator ??
            (value) {
              if (value == null || value.isEmpty) {
                return 'Veuillez entrer $label';
              }
              return null;
            },
      ),
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
    FormFieldValidator<T>? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.0),
      child: DropdownButtonFormField<T>(
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[300],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        ),
        value: value,
        items: items,
        onChanged: onChanged,
        validator: validator,
      ),
    );
  }

  Widget _buildDateTimeField(
      {required String label,
      required TextEditingController controller,
      required GestureTapCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AbsorbPointer(
        child: _buildTextField(controller: controller, label: label),
      ),
    );
  }

  Future<void> _submitedAppointment() async {
    if (_formKey.currentState!.validate()) {
      final motifId = _selectedMotifs != null
          ? int.tryParse(_selectedMotifs!.id ?? '')
          : null;
      final serviceId = int.tryParse(_selectedServicesByMotif?.id ?? '');
      final clientId = int.tryParse(_clientId!);
      final garageId = widget.garageId;
      final tarif = double.tryParse(_tarifController.text);

      if (motifId == null ||
          serviceId == null ||
          clientId == null ||
          tarif == null) {
        Fluttertoast.showToast(msg: 'Certaines valeurs sont invalides.');
        return;
      }

      final appointment = Appointment(
        name: _nameController.text,
        motif_id: motifId,
        service_id: serviceId,
        client_id: clientId,
        garage_id: garageId,
        date: _dateController.text,
        heure: _heureController.text,
        tarif: tarif,
        description: _descriptionController.text,
      );

      try {
        final result = await _appointmentRepository.createRdv(appointment);
        Fluttertoast.showToast(msg: 'Rendez-vous ajouté avec succès!');
        Navigator.pop(context);
      } catch (e) {
        log(e.toString());
        Fluttertoast.showToast(
            msg: 'Erreur lors de l\'ajout du rendez-vous: $e',
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.BOTTOM);
      }
    }
  }
}
