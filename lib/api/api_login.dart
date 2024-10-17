// lib/api/api_login.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiLogin {
  final String baseUrl;

  ApiLogin({required this.baseUrl});

  Future<bool> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      // Ici, vous pouvez gérer le token ou d'autres données de réponse
      return true; // Connexion réussie
    } else {
      return false; // Échec de la connexion
    }
  }
}
