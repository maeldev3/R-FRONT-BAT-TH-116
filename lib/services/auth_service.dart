import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import '../../config.dart';

class AuthService {
  final String apiUrl = AppConfig.baseUrl;

  Future<dynamic> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$apiUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body); // Connexion réussie
    } else if (response.statusCode == 422) {
      // Erreur de validation (email ou mot de passe incorrect)
      final errorResponse =
          jsonDecode(response.body); // Décode le corps de la réponse JSON
      return {
        'status': 'error',
        'errors': errorResponse, // Récupère les erreurs
      };
    } else {
      throw Exception('Erreur lors de la connexion'); // Autre type d'erreur
    }
  }

  Future<User?> register(String username, String email, String password) async {
    final response = await http.post(
      Uri.parse(
          '$apiUrl/register'), // Assurez-vous que cette route existe dans votre API
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 201) {
      // Statut HTTP pour création réussie
      return User.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Échec de l\'inscription');
    }
  }
}
