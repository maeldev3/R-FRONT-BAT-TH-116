import 'package:automoto/config.dart';
import 'package:automoto/models/inspections/inspection.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';

class InspectionService {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();
  // Service pour lister les Inspections
  Future<List<Inspections>> fetchAllInspections() async {
    try {
      // final response = await http.get(Uri.parse('$apiUrl/inspections'));
      final uri = Uri.parse('$apiUrl/inspections');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }

        return jsonResponse
            .map((inspection) => Inspections.fromJson(inspection))
            .toList();
      } else {
        throw Exception("Failed to load inspections: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching inspections: $e");
    }
  }
}
