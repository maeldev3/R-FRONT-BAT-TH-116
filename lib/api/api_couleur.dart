import '../../config.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiCouleur {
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
  Future<List<dynamic>> fetchColorInt() async {
    try {
      // final response = await http.get(Uri.parse(apiUrl));
      final response = await http.get(Uri.parse('$apiUrl/color/interieur'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des brands : $error');
    }
  }

  // Récupérer tous les véhicules
  Future<List<dynamic>> fetchColorExt() async {
    try {
      // final response = await http.get(Uri.parse(apiUrl));
      final response = await http.get(Uri.parse('$apiUrl/color/exterieur'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des brands : $error');
    }
  }
}
