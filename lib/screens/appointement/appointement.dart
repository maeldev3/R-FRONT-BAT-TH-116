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
        title: Text('Listes des rendez-vous'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
      ),
    );
  }
}
