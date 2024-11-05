import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/client/client_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../config.dart';
import 'package:mime/mime.dart';
import '../../config.dart';
import '../auth_service.dart';

class CustomersService {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  Future<List<Client>> fetchAllClients() async {
    try {
      // Préparer l'URL de l'API
      final uri = Uri.parse('$apiUrl/customer/without-pagination');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Effectuer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }

        return jsonResponse.map((client) => Client.fromJson(client)).toList();
      } else {
        throw Exception("Failed to load clients: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching clients: $e");
    }
  }

  Future<Client> getClientById(int clientId) async {
    final uri = Uri.parse('$apiUrl/customer/$clientId');
    final headers = await authService.getHeaders();
    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      return Client.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load client');
    }
  }
}
