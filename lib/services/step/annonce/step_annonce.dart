import 'package:flutter/material.dart';

class StepAnnonce {
  // Méthode pour valider le formulaire en fonction de l'étape
  static bool validateStep(
      int currentStep, List<GlobalKey<FormState>> formKeys) {
    if (currentStep < 0 || currentStep >= formKeys.length) {
      return false;
    }

    // Validation de l'étape courante
    return formKeys[currentStep].currentState?.validate() ?? false;
  }

  // Méthode pour passer à l'étape suivante ou soumettre le formulaire
  static void handleStepContinue(
    int currentStep,
    List<GlobalKey<FormState>> formKeys,
    Function setState,
    Function submitForm,
    Function updateStep,
  ) {
    // Validation de l'étape actuelle
    if (!validateStep(currentStep, formKeys)) {
      return; // Si la validation échoue, on arrête
    }

    // Si c'est la dernière étape, on soumet le formulaire
    if (currentStep >= formKeys.length - 1) {
      submitForm();
    } else {
      // Sinon, on passe à l'étape suivante
      updateStep(currentStep + 1);
      setState(() {});
    }
  }
}
