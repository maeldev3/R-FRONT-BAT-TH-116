import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/models/services/services_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../config.dart';
import 'package:mime/mime.dart';
import '../../config.dart';

class MotifsService {
  final String apiUrl = AppConfig.baseUrl;

  // Service pour lister les Motifs
  Future<List<Motifs>> fetchAllMotifs() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/motif'));
      print("MOTIFS");

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }

        return jsonResponse.map((motifs) => Motifs.fromJson(motifs)).toList();
      } else {
        throw Exception("Failed to load Motifs: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching Motifs: $e");
    }
  }

  //>Service pour lister les service d'un seul motif
  Future<List<Services>> fetchAllServicesByMotifId(int motifId) async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/services/motif/id'));
      print("SERVCIE BY MOTIFS");
      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }

        return jsonResponse
            .map((services) => Services.fromJson(services))
            .toList();
      } else {
        throw Exception("Failed to load Services: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching Services: $e");
    }
  }
}
