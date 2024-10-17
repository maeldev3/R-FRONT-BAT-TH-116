import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/motifs/motif_model.dart';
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
      final response = await http.get(Uri.parse('$apiUrl/motifs'));

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }

        return jsonResponse
            .map((motifs) => Motifs.fromJson(pamotifsys))
            .toList();
      } else {
        throw Exception("Failed to load Motifs: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching Motifs: $e");
    }
  }
}
