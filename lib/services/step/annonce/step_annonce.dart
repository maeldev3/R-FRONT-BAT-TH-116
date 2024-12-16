import 'package:flutter/material.dart';

class StepAnnonceService {
  final GlobalKey<FormState> _formKeyStep1;
  final GlobalKey<FormState> _formKeyStep2;
  final GlobalKey<FormState> _formKeyStep3;
  final GlobalKey<FormState> _formKeyStep4;
  final GlobalKey<FormState> _formKeyStep5;
  final GlobalKey<FormState> _formKeyStep6;
  final GlobalKey<FormState> _formKeyStep7;

  StepAnnonceService({
    required GlobalKey<FormState> formKeyStep1,
    required GlobalKey<FormState> formKeyStep2,
    required GlobalKey<FormState> formKeyStep3,
    required GlobalKey<FormState> formKeyStep4,
    required GlobalKey<FormState> formKeyStep5,
    required GlobalKey<FormState> formKeyStep6,
    required GlobalKey<FormState> formKeyStep7,
  })  : _formKeyStep1 = formKeyStep1,
        _formKeyStep2 = formKeyStep2,
        _formKeyStep3 = formKeyStep3,
        _formKeyStep4 = formKeyStep4,
        _formKeyStep5 = formKeyStep5,
        _formKeyStep6 = formKeyStep6,
        _formKeyStep7 = formKeyStep7;

  GlobalKey<FormState>? getFormKeyForStep(int step) {
    switch (step) {
      case 0:
        return _formKeyStep1;
      case 1:
        return _formKeyStep2;
      case 2:
        return _formKeyStep3;
      case 3:
        return _formKeyStep4;
      case 4:
        return _formKeyStep5;
      case 5:
        return _formKeyStep6;
      case 6:
        return _formKeyStep7;
      default:
        return null;
    }
  }

  bool validateStep(int step) {
    final formKey = getFormKeyForStep(step);
    return formKey?.currentState?.validate() ?? false;
  }
}
