import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/annonce.dart';
import '../../config.dart';

class AnnonceApiService {
  final String apiUrl = AppConfig.baseUrl;

  // AnnonceApiService();

  // Future<List<Annonce>> fetchAnnonces() async {
  //   try {
  //     final response = await http.get(Uri.parse('$apiUrl/annonces'));

  //     return _handleResponse(response);
  //   } catch (e) {
  //     throw Exception('Error fetching annonces: $e');
  //   }
  // }

  Future<List<Annonce>> fetchAnnonces() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/annonces'));

      if (response.statusCode == 200) {
        print(response.body);
        final List<dynamic> data =
            json.decode(response.body); // Parse the response body
        return data
            .map((json) => Annonce.fromJson(json))
            .toList(); // Convert List<dynamic> to List<Annonce>
      } else {
        throw Exception('Failed to load annonces');
      }
    } catch (e) {
      throw Exception('Error fetching annonces: $e');
    }
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
    }
  }

  Future<Annonce> createAnnonce(Annonce annonce) async {
    final response = await http.post(
      Uri.parse('$apiUrl/annonces'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(annonce.toJson()),
    );

    if (response.statusCode == 201) {
      return Annonce.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create annonce');
    }
  }

  // More CRUD methods (update, delete) can be added here
}
