import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/appointement.dart';
import '../../config.dart';

class BookingService {
  final String apiUrl = AppConfig.baseUrl;
  Future<void> createBooking(Appointement apointement) async {
    try {
      // Préparer les données JSON à envoyer
      Map<String, dynamic> bookingData = apointement.toJson();

      // Envoyer la requête POST
      final response = await http.post(
        Uri.parse('$apiUrl/appointments'),
        headers: {
          "Content-Type": "application/json",
          // "Authorization": "Bearer votre_token",
        },
        body: jsonEncode(bookingData), // Convertir les données en JSON
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        print('Réservation créée avec succès.');
      } else {
        print(
            'Échec de la création de la réservation : ${response.statusCode}');
        print(response.body);
      }
    } catch (e) {
      print('Erreur : $e');
    }
  }
}
