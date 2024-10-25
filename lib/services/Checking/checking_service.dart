import 'dart:convert';
import 'dart:io';
import 'package:automoto/config.dart';
import 'package:automoto/models/checking/checking.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class CheckingService {
  final String apiUrl = AppConfig.baseUrl;

  //Service pour lister les chacking par inspection
  Future<List<Checking>> fetchAllCheckingByInspectioId(int inspectionId) async {
    try {
      final response = await http
          .get(Uri.parse('$apiUrl/checking/inspection/$inspectionId'));
      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return [];
        }

        return jsonResponse
            .map((checking) => Checking.fromJson(checking))
            .toList();
      } else {
        throw Exception("Failed to load checking: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching checking: $e");
    }
  }
}
