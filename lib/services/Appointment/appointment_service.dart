import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../config.dart';

class AppointmentService {
  final String apiUrl = AppConfig.baseUrl;

  Future<void> createAppoitment(Map<String, dynamic> data) async {
    try {
      // final headers = await authService.getHeaders(); // Appel à AuthService
      final response = await http.post(
        Uri.parse('$apiUrl/appointments'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(data),
      );

      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la création du Rendez-vous : $error');
    }
  }

  // Méthode pour gérer la réponse et les erreurs
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
    }
  }
}
