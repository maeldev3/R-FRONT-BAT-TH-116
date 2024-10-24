import 'package:automoto/config.dart';
import 'package:automoto/models/inspections/inspection.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';

class InspectionService {
  final String apiUrl = AppConfig.baseUrl;

  // Service pour lister les Inspections
  Future<List<Inspections>> fetchAllInspections() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/inspections'));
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
