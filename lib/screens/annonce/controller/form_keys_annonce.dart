// lib/form_keys.dart

import 'package:flutter/material.dart';

// Définition des clés pour chaque étape du formulaire
final GlobalKey<FormState> _formKeyStep1 = GlobalKey<FormState>();
final GlobalKey<FormState> _formKeyStep2 = GlobalKey<FormState>();
final GlobalKey<FormState> _formKeyStep3 = GlobalKey<FormState>();
final GlobalKey<FormState> _formKeyStep4 = GlobalKey<FormState>();
final GlobalKey<FormState> _formKeyStep5 = GlobalKey<FormState>();
final GlobalKey<FormState> _formKeyStep6 = GlobalKey<FormState>();
final GlobalKey<FormState> _formKeyStep7 = GlobalKey<FormState>();

// Export des clés pour pouvoir les utiliser dans d'autres fichiers
final List<GlobalKey<FormState>> form_keys_annonce = [
  _formKeyStep1,
  _formKeyStep2,
  _formKeyStep3,
  _formKeyStep4,
  _formKeyStep5,
  _formKeyStep6,
  _formKeyStep7,
];
