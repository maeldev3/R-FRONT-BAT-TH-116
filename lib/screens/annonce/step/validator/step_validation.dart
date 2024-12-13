// step_validation.dart
import 'form_validation.dart';
import 'package:fluttertoast/fluttertoast.dart';

bool validateStep1(
    String indicateurPrice, String typeDeVender, String transactionType) {
  if (!validateField(
      'indicateur_price', "Veuillez entrer un indicateur de prix"))
    return false;
  if (!validateField('type_de_vender', "Veuillez entrer un type de vendeur"))
    return false;
  if (!validateField('trasaction_type', "Veuillez entrer un type d'offre"))
    return false;
  return true;
}

bool validateStep2(Object? selectedType) {
  if (selectedType == null) {
    showToastMessage("Veuillez sélectionner un type de véhicule.");
    return false;
  }
  return true;
}

bool validateStep3(Object? selectedMarque, Object? selectedModele) {
  // if (selectedMarque == null) {
  //   showToastMessage("Veuillez sélectionner une marque.");
  //   return false;
  // }
  // if (selectedModele == null) {
  //   showToastMessage("Veuillez sélectionner un modèle.");
  //   return false;
  // }
  if (!validateField('boiteVitesse', "Veuillez entrer la boîte de vitesse"))
    return false;
  if (!validateField(
      'type_de_carburant', "Veuillez entrer le type de carburant"))
    return false;
  return true;
}

bool _validateStep4() {
  return validateField('kilometrage', "Veuillez entrer le kilométrage") &&
      validateField('nbrPlace', "Veuillez entrer le nombre de places") &&
      validateField('nbrePort', "Veuillez entrer le nombre de portes") &&
      validateField('puissance_dni', "Veuillez entrer la puissance Dni") &&
      validateField(
          'puissance_fiscal', "Veuillez entrer la puissance fiscale") &&
      validateField('permis', "Veuillez entrer le permis");
}

bool validateStep5() {
  if (!validateField('cosommation', "Veuillez entrer la consommation"))
    return false;

  if (!validateField(
      'couleur_exterieur', "Veuillez entrer la couleur extérieure")!)
    return false;

  if (!validateField(
      'couleur_interieur', "Veuillez entrer la couleur intérieure"))
    return false;

  if (!validateField('type_vehicule', "Veuillez entrer le type de véhicule"))
    return false;
  if (!validateField('selerie', "Veuillez entrer la sellerie")) return false;
  if (!validateField(
      'niveu_equipement', "Veuillez entrer le niveau d'équipement"))
    return false;
  return true;
}

bool validateStep6() {
  if (!validateField('crit_airs', "Veuillez entrer les critères")) return false;
  // if (!validateField('caracteristique', "Veuillez entrer les caractéristiques"))
  //   return false;
  // if (!validateField('etat_vehicule', "Veuillez entrer l'état du véhicule"))
  //   return false;
  // if (!validateField('emission_c02', "Veuillez entrer les émissions de CO2"))
  //   return false;

  return true;
}

bool _validateStep7() {
  return validateField('price', "Veuillez entrer le prix") &&
      validateField('description', "Veuillez entrer la description");
}

// bool _validateStep8() {
//   // Additional validation for step 8 can be added here, for example:
//   if (imagesNotifier.value.isEmpty) {
//     _showToast("Veuillez ajouter des photos.");
//     return false;
//   }
//   return true;
// }

