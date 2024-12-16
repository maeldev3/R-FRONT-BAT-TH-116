import '../../config.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiNiveauEquipement {
  final String apiUrl = AppConfig.baseUrl;
  // Méthode pour gérer la réponse et les erreurs
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
    }
  }

  // Récupérer tous les véhicules
  Future<List<dynamic>> fetchtypeNiveauxEquipement() async {
    try {
      // final response = await http.get(Uri.parse(apiUrl));
      final response = await http.get(Uri.parse('$apiUrl/niveauxequipement'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des brands : $error');
    }
  }
}
