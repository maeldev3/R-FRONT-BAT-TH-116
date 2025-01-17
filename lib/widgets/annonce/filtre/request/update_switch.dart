import 'dart:convert';

import 'package:automoto/models/filter_item.dart';

class FilterupdateSwitch {
  List<FilterItem> processCriteria(Map<String, dynamic> searchCriteria) {
    List<FilterItem> items = [];

    String getItemWithPrefix(String item, String key) {
      switch (key) {
        case 'couleur_exterieur':
          return 'La couleur de l\'extérieur: $item';
        case 'couleur_interieur':
          return 'La couleur de l\'intérieur: $item';
        case 'sellerie':
          return 'Sellerie: $item';
        case 'emission_c02':
          return 'Classe d\'émission: $item';
        case 'crit_air':
          return 'Crit\'air: $item';
        case 'type_vehicule':
          return 'Type de véhicule: $item';
        case 'boite_de_vitesse':
          return 'Type de boîte: $item';
        case 'type_carburant':
          return 'Type de carburant: $item';
        case 'annee':
          return 'Année: $item';
        case 'kilometrage':
          return 'Kilométrage: $item';
        case 'nombre_de_porte':
          return 'Nombre de portes: $item';
        case 'nombre_de_place':
          return 'Nombre de places: $item';
        case 'puissance':
          return 'Puissance: $item (kW)';
        case 'puissance_fiscale':
          return 'Puissance fiscale: $item (CH)';
        case 'etat_vehicule':
          return 'État du véhicule: $item';
        default:
          return item;
      }
    }

    searchCriteria.forEach((key, value) {
      if (value is String && value.isNotEmpty && value != "[]") {
        try {
          List<dynamic> decodedItems = jsonDecode(value);
          for (var item in decodedItems) {
            if (item is String) {
              items.add(FilterItem(
                key: key,
                name: getItemWithPrefix(item, key),
                type: key,
              ));
            }
          }
        } catch (e) {
          print("Erreur lors de la conversion JSON pour $key: $e");
        }
      }
    });

    return items;
  }
}
