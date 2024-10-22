import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/observation.dart';

class ObservationRepository {
  final String baseUrl;

  ObservationRepository(this.baseUrl);

  Future<List<Observation>> fetchObservations() async {
    final response = await http.get(Uri.parse('$baseUrl/observations'));

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Observation.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load observations');
    }
  }

  Future<List<Observation>> fetchObservationsCategory(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/observations/$id'));

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Observation.fromJson(data)).toList();
    } else {
      // Ajout d'un message d'erreur plus descriptif
      throw Exception('Failed to load observations: ${response.reasonPhrase}');
    }
  }
}
