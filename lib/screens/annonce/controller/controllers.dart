// import 'package:flutter/widgets.dart';

// class FormControllers {
//   static final Map<String, TextEditingController> controllers = {
//     'immatriculation': TextEditingController(),
//     'vin': TextEditingController(),
//     'moteur': TextEditingController(),
//     'kilometrage': TextEditingController(),
//     'title': TextEditingController(),
//     'price': TextEditingController(),
//     'typePort': TextEditingController(),
//     'puissanceFiscal': TextEditingController(),
//     'nbrPlace': TextEditingController(),
//     'boiteVitesse': TextEditingController(),
//     'nbrePort': TextEditingController(),
//     'year': TextEditingController(),
//     'puissance_dni': TextEditingController(),
//     'puissance_fiscal': TextEditingController(),
//     'type_de_carburant': TextEditingController(),
//     'cosommation': TextEditingController(),
//     'couleur_interieur': TextEditingController(),
//     'couleur_exterieur': TextEditingController(),
//     'type_vehicule': TextEditingController(),
//     'niveu_equipement': TextEditingController(),
//     'description': TextEditingController(),
//     'indicateur_price': TextEditingController(),
//     'type_de_vender': TextEditingController(),
//     'trasaction_type': TextEditingController(),
//     'garage_id': TextEditingController(),
//     'crit_airs': TextEditingController(),
//     'selerie': TextEditingController(),
//     'date_en_circulation': TextEditingController(),
//     'date_control_technique': TextEditingController(),
//     'permis': TextEditingController(),
//     'caracteristique': TextEditingController(),
//     'etat_vehicule': TextEditingController(),
//     'emission_c02': TextEditingController(),
//     'contre_demande': TextEditingController(),
//   };

//   // Pour accéder à un contrôleur spécifique :
//   static TextEditingController getController(String key) {
//     return controllers[key] ?? TextEditingController();
//   }

//   // Pour libérer les ressources lors de la suppression du formulaire
//   static void disposeControllers() {
//     controllers.values.forEach((controller) => controller.dispose());
//     controllers.clear();
//   }
// }

import 'package:flutter/widgets.dart';

class FormControllers {
  // Déclaration statique des contrôleurs
  static final Map<String, TextEditingController> _controllers = {
    'immatriculation': TextEditingController(),
    'vin': TextEditingController(),
    'moteur': TextEditingController(),
    'kilometrage': TextEditingController(),
    'title': TextEditingController(),
    'price': TextEditingController(),
    'typePort': TextEditingController(),
    'puissanceFiscal': TextEditingController(),
    'nbrPlace': TextEditingController(),
    'boiteVitesse': TextEditingController(),
    'nbrePort': TextEditingController(),
    'year': TextEditingController(),
    'puissance_dni': TextEditingController(),
    'puissance_fiscal': TextEditingController(),
    'type_de_carburant': TextEditingController(),
    'cosommation': TextEditingController(),
    'couleur_interieur': TextEditingController(),
    'couleur_exterieur': TextEditingController(),
    'type_vehicule': TextEditingController(),
    'niveu_equipement': TextEditingController(),
    'description': TextEditingController(),
    'indicateur_price': TextEditingController(),
    'type_de_vender': TextEditingController(),
    'trasaction_type': TextEditingController(),
    'garage_id': TextEditingController(),
    'crit_airs': TextEditingController(),
    'selerie': TextEditingController(),
    'date_en_circulation': TextEditingController(),
    'date_control_technique': TextEditingController(),
    'permis': TextEditingController(),
    'caracteristique': TextEditingController(),
    'etat_vehicule': TextEditingController(),
    'emission_c02': TextEditingController(),
    'contre_demande': TextEditingController(),
    'valeur_neuve': TextEditingController()
  };

  /// Accéder à un contrôleur spécifique par clé.
  static TextEditingController getController(String key) {
    if (!_controllers.containsKey(key)) {
      throw ArgumentError("Le contrôleur pour la clé '$key' n'existe pas.");
    }
    return _controllers[key]!;
  }

  /// Libérer les ressources de tous les contrôleurs.
  static void disposeControllers() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();
  }

  /// Vérifier si une clé existe dans la liste des contrôleurs.
  static bool containsKey(String key) {
    return _controllers.containsKey(key);
  }
}
