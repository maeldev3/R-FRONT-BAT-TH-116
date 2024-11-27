import 'package:automoto/models/appointment/appointment_model.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../config.dart';

class AppointmentService {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();
  Future<void> createAppoitment(Map<String, dynamic> data) async {
    try {
      // final headers = await authService.getHeaders(); // Appel à AuthService
      // final response = await http.post(
      //   Uri.parse('$apiUrl/appointments'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: json.encode(data),
      // );
      final uri = Uri.parse('$apiUrl/appointments');

      // Récupérer les en-têtes d'authentification
      final headers = await authService.getHeaders();

      // Envoyer les données à l'API en utilisant la méthode POST
      final response = await http.post(
        uri,
        headers: headers,
        body:
            jsonEncode(data), // S'assurer que les données sont encodées en JSON
      );

      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la création du Rendez-vous : $error');
    }
  }

  // Service pour lister les Rendez_-vous
  Future<List<Appointment>> fetchAllAppoitments() async {
    try {
      final uri = Uri.parse('$apiUrl/appointments');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();
      final response = await http.get(uri, headers: headers);

      // final response = await http.get(Uri.parse('$apiUrl/appointments'));

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }

        return jsonResponse
            .map((appoitment) => Appointment.fromJson(appoitment))
            .toList();
      } else {
        throw Exception("Failed to load appoitments: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching appoitments: $e");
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

  //Service to update status of appointment
  Future<void> updateAppointmentStatus(int id, String statut) async {
    try {
      // final headers = await authService.getHeaders(); // Appel à AuthService
      final response = await http.post(
        Uri.parse('$apiUrl/appointments/validate'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'id': id, 'statut': statut}),
      );

      if (response.statusCode == 200) {
        print('Statut mis à jour avec succès');
      } else {
        print('Échec de la mise à jour du statut : ${response.body}');
      }
    } catch (error) {
      throw Exception('Erreur lors de la création du Rendez-vous : $error');
    }
  }
}
