import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/appointement.dart';
import '../../config.dart';

class RdvService {
  final String apiUrl = AppConfig.baseUrl;

  // Future<void> createBooking(Appointement apointement) async {
  //   try {
  //     // Préparer les données JSON à envoyer
  //     Map<String, dynamic> bookingData = apointement.toJson();

  //     // Envoyer la requête POST
  //     final response = await http.post(
  //       Uri.parse('$apiUrl/appointments'),
  //       headers: {
  //         "Content-Type": "application/json",
  //         // "Authorization": "Bearer votre_token",
  //       },
  //       body: jsonEncode(bookingData), // Convertir les données en JSON
  //     );

  //     if (response.statusCode == 201 || response.statusCode == 200) {
  //       print('Réservation créée avec succès.');
  //     } else {
  //       print(
  //           'Échec de la création de la réservation : ${response.statusCode}');
  //       print(response.body);
  //     }
  //   } catch (e) {
  //     print('Erreur : $e');
  //   }
  // }

  Future<void> createAppoitement(Map<String, dynamic> data) async {
    try {
      // final headers = await authService.getHeaders(); // Appel à AuthService
      final response = await http.post(
        Uri.parse('$apiUrl/appointments'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(data),
      );

      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la création du véhicule : $error');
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
