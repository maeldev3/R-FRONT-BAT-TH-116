import 'dart:convert';
import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import '../../config.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final String apiUrl = AppConfig.baseUrl;

  Future<Map<String, dynamic>?> getUser() async {
    // final prefs = await SharedPreferences.getInstance();
    // return prefs.getString('user');
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user');

      if (userJson == null) {
        return null;
      }

      // Décoder les données JSON
      return jsonDecode(userJson) as Map<String, dynamic>;
    } catch (e) {
      print("Erreur lors de la récupération de l'utilisateur : $e");
      return null; // Retourner null en cas d'erreur
    }
  }

  // Future<dynamic> login(String email, String password) async {
  //   final response = await http.post(
  //     Uri.parse('$apiUrl/login'),
  //     headers: {'Content-Type': 'application/json'},
  //     body: jsonEncode({'email': email, 'password': password}),
  //   );

  //   if (response.statusCode == 200) {
  //     return jsonDecode(response.body); // Connexion réussie
  //   } else if (response.statusCode == 422) {
  //     // Erreur de validation (email ou mot de passe incorrect)
  //     final errorResponse =
  //         jsonDecode(response.body); // Décode le corps de la réponse JSON
  //     return {
  //       'status': 'error',
  //       'errors': errorResponse, // Récupère les erreurs
  //     };
  //   } else {
  //     throw Exception('Erreur lors de la connexion'); // Autre type d'erreur
  //   }
  // }

  Future<dynamic> login(String email, String password) async {
    try {
      // Effectuer la requête POST
      final response = await http.post(
        Uri.parse('$apiUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      // Vérifier le statut de la réponse
      if (response.statusCode == 200) {
        // Connexion réussie, retourner les données utilisateur et le token
        return jsonDecode(response.body);
      } else if (response.statusCode == 422) {
        // Erreur de validation (email ou mot de passe incorrect)
        final errorResponse = jsonDecode(response.body);
        return {
          'status': 'error',
          'message': 'Validation failed',
          'errors':
              errorResponse, // Les erreurs spécifiques retournées par l'API
        };
      } else if (response.statusCode == 403) {
        // Accès interdit (email non vérifié ou autre)
        final errorResponse = jsonDecode(response.body);
        return {
          'status': 'error',
          'message': 'Forbidden',
          'errors': errorResponse,
        };
      } else {
        // Gérer d'autres erreurs
        return {
          'status': 'error',
          'message': 'Unexpected error occurred',
          'statusCode': response.statusCode,
          'response': jsonDecode(response.body),
        };
      }
    } catch (error) {
      // Gérer les erreurs liées à la connexion ou au décodage JSON
      String errorMessage = error.toString();
      if (errorMessage.startsWith("Exception:")) {
        errorMessage = errorMessage.substring(10); // Nettoyer le message
      }
      return {
        'status': 'error',
        'message': errorMessage,
      };
    }
  }

//ers la page de login si le token est invalide
  void redirectToLogin(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => LoginPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0); // Commence à droite
          const end = Offset.zero; // Se termine à la position d'origine
          final tween = Tween(begin: begin, end: end);
          final offsetAnimation = animation.drive(tween);
          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
      ),
      (route) => false, // Retirer toutes les routes existantes
    );
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<bool> isTokenValid(String url) async {
    final token = await getToken();
    if (token == null) {
      return false; // Le token est manquant
    }

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };

    final response = await http.get(
      Uri.parse('$apiUrl/${url}'), // Remplacez par votre URL d'API
      headers: headers,
    );

    return response.statusCode ==
        200; // Si le statut est 200, le token est valide
  }

  // Préparer les en-têtes avec le token
  Future<Map<String, String>> getHeaders() async {
    final token = await getToken();
    return {
      "Content-Type": "application/json",
      if (token != null) "Authorization": "Bearer $token",
    };
  }

  //Recuperer l'iD de l'user connecter
  Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    final userString =
        prefs.getString('user'); // Récupérer la chaîne JSON de l'utilisateur

    if (userString != null) {
      // Convertir la chaîne en objet JSON
      final userMap = jsonDecode(userString);
      // Convertir l'ID utilisateur en entier
      return userMap['id'] is String
          ? int.tryParse(userMap['id'])
          : userMap['id'];
    }
    return null; // Retourner null si aucun utilisateur n'est connecté
  }

  Future<User?> register(String username, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'email': email,
          'password': password,
        }),
      );
      if (response.statusCode == 201) {
        // Création réussie
        print('Client créé avec succès');
      } else {
        // Si la création échoue, extraire le message d'erreur
        final Map<String, dynamic> errorResponse = json.decode(response.body);
        final String errorMessage = errorResponse['error'] ?? 'Erreur inconnue';
        throw Exception(
            errorMessage); // Lancez l'exception avec le message d'erreur
      }
    } catch (error) {
      print('$error');

      String errorMessage = error.toString();
      if (errorMessage.startsWith("Exception:")) {
        errorMessage = errorMessage.substring(10);
      }

      // Vous pouvez également personnaliser le message d'erreur ici avant de le lancer
      throw Exception('$errorMessage');
    }
  }

  Future<Client?> verificode(String email, String code) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl/verify-code'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'code': code,
          'email': email,
        }),
      );
      if (response.statusCode == 201) {
        print('Code a étè verifié bien');
      } else {
        // Si la création échoue, extraire le message d'erreur
        final Map<String, dynamic> errorResponse = json.decode(response.body);
        final String errorMessage =
            errorResponse['message'] ?? 'Erreur inconnue';
        throw Exception(
            errorMessage); // Lancez l'exception avec le message d'erreur
      }
    } catch (error) {
      print('$error');

      String errorMessage = error.toString();
      if (errorMessage.startsWith("Exception:")) {
        errorMessage = errorMessage.substring(10);
      }

      // Vous pouvez également personnaliser le message d'erreur ici avant de le lancer
      throw Exception('$errorMessage');
    }
  }
}
