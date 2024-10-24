import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/models/services/services_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../config.dart';
import 'package:mime/mime.dart';
import '../../config.dart';

class ServicesMotifsServices {
  final String apiUrl = AppConfig.baseUrl;

  Future<List<Services>> fetchAllServices() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/services'));

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourne une liste vide si aucune donnée n'est disponible
        }

        // Log pour vérifier le contenu de la réponse
        print("Services data: $jsonResponse");

        return jsonResponse
            .map((services) => Services.fromJson(services))
            .toList();
      } else {
        print("Failed to load services: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Error fetching services: $e");
      return [];
    }
  }
}
