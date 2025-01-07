import 'package:automoto/services/auth_service.dart';

import '../../config.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiRecentview {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();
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
  Future<List<dynamic>> fetchRecentView() async {
    try {
      final uri = Uri.parse('$apiUrl/recent-view');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      // final response = await http.get(Uri.parse(apiUrl));
      // final response = await http.get(Uri.parse('$apiUrl/recent-view'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception(
          'Erreur lors de la récupération des recent view : $error');
    }
  }
}
