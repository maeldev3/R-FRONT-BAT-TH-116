import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class AuthService {
  final String apiUrl = 'http://localhost:8000/api'; // Remplacez par votre API

  Future<dynamic> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$apiUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
      //return User.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Échec de l\'authentification');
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
