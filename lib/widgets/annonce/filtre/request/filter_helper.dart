import 'dart:convert';

class FilterProcessor {
  // Méthode pour convertir une valeur brute en une liste
  static List<dynamic> parseToList(dynamic rawValue) {
    if (rawValue is String) {
      try {
        return jsonDecode(rawValue);
      } catch (e) {
        print('Erreur lors de la conversion de la chaîne en liste : $e');
        return [];
      }
    } else if (rawValue is List) {
      return rawValue;
    }
    return [];
  }

  // Méthode pour formater une liste en chaîne JSON
  static String formatListToJson(List<dynamic> list) {
    return list.isNotEmpty
        ? '[${list.map((item) => '"$item"').join(', ')}]'
        : '[]';
  }

  static Map<String, String> createPayload(Map<String, dynamic> filters) {
    // Liste des champs à traiter
    final List<String> fields = [
      'couleur_exterieur',
      'couleur_interieur',
      'garniture',
      'emission_co2',
      'crit_air',
      'type_de_vehicule',
      'boite_de_vitesse',
      'type_carburant',
      'kilometrage',
      'nombre_de_porte',
      'nombre_de_place',
      'puissance_din',
      'puissance_fiscale',
      'etat_vehicule',
    ];

    // Générer le payload dynamiquement
    final Map<String, String> payload = {};

    for (final field in fields) {
      final parsedList = parseToList(filters[field]);
      payload[field] = formatListToJson(parsedList);
    }

    return payload;
  }
}
