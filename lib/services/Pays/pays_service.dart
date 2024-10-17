import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/pays/pays_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../config.dart';
import 'package:mime/mime.dart';
import '../../config.dart';

class CountriesService {
  final String apiUrl = AppConfig.baseUrl;

  // Service pour lister les pays
  Future<List<Pays>> fetchAllCountries() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/pays'));

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }

        return jsonResponse.map((pays) => Pays.fromJson(pays)).toList();
      } else {
        throw Exception("Failed to load pays: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching pays: $e");
    }
  }
}
