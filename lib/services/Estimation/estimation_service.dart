import 'package:automoto/config.dart';
import 'package:automoto/models/estimation/estimation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EstimationService {
  final String apiUrl = AppConfig.baseUrl;

  Future<List<Estimation>> fetchEstimationByInspectionId(
      int inspectionId) async {
    try {
      final response = await http
          .get(Uri.parse('$apiUrl/checking/estimations/$inspectionId'));

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        return jsonResponse
            .map((estimation) => Estimation.fromJson(estimation))
            .toList();
      } else {
        throw Exception("Failed to load checkings: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching checkings: $e");
    }
  }
}
