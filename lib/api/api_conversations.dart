import 'package:automoto/models/message.dart';
import 'package:automoto/services/auth_service.dart';

import '../../config.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiConversations {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  // Méthode pour gérer la réponse et les erreurs
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
    }
  }

  Future<List<dynamic>> fetchConversations() async {
    try {
      final uri = Uri.parse('$apiUrl/chat/conversations');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      // Traiter la réponse
      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des brands : $error');
    }
  }

  Future<List<dynamic>> fetchConversationsByPlate(String plate) async {
    try {
      final uri = Uri.parse('$apiUrl/chat/conversations-by-plate?plate=$plate');
      final headers = await authService.getHeaders();
      final response = await http.get(uri, headers: headers);

      return _handleResponse(response);
    } catch (error) {
      throw Exception('Error fetching conversations: $error');
    }
  }

  Future<List<dynamic>> fetchMessage(conversationId) async {
    try {
      final uri = Uri.parse('$apiUrl/chat/conversations/${conversationId}');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      // Traiter la réponse
      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des brands : $error');
    }
  }

  Future<List<dynamic>> fetchMessagePlate(
    int conversationId,
    int vehiculeId,
  ) async {
    try {
      final uri = Uri.parse(
          '$apiUrl/chat/conversation-messages-registration?conversationId=$conversationId&vehiculeId=$vehiculeId');

      final headers = await authService.getHeaders();

      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        if (response.body.contains('<') || response.body.contains('>')) {
          throw Exception('Invalid response: Expected JSON, received HTML/XML');
        }

        try {
          return jsonDecode(response.body);
        } catch (e) {
          throw Exception('Error decoding JSON: $e');
        }
      } else if (response.statusCode == 404) {
        throw Exception('Resource not found');
      } else if (response.statusCode == 500) {
        throw Exception('Server error');
      } else {
        throw Exception('HTTP Error: ${response.statusCode}');
      }
    } catch (error) {
      throw Exception('Erreur lors de la récupération des messages : $error');
    }
  }

  Future<Message> sendMessagePlate(Message message) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl/chat/send-message-registration'),
        headers: await authService.getHeaders(),
        body: jsonEncode(message), // Sérialise le message en JSON
      );

      if (response.statusCode == 201) {
        final responseData = json.decode(response.body); // Décode la réponse
        return Message.fromJson(
            responseData); // Retourne le message sauvegardé avec l'ID mis à jour
      } else {
        throw Exception('Failed to send message');
      }
    } catch (e) {
      throw Exception(
          'Error sending message: $e'); // Lance une exception en cas d'erreur
    }
  }

// validate-immatriculation
  Future<Message> sendMessage(Message message) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl/chat/send-message'),
        headers: await authService.getHeaders(),
        body: jsonEncode(message), // Sérialise le message en JSON
      );

      if (response.statusCode == 201) {
        final responseData = json.decode(response.body); // Décode la réponse
        return Message.fromJson(
            responseData); // Retourne le message sauvegardé avec l'ID mis à jour
      } else {
        throw Exception('Failed to send message');
      }
    } catch (e) {
      throw Exception(
          'Error sending message: $e'); // Lance une exception en cas d'erreur
    }
  }

  Future<dynamic> validateImmatriculation(data) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl/chat/validate-immatriculation'),
        headers: await authService.getHeaders(),
        body: jsonEncode(data), // Sérialise le message en JSON
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body); // Décode la réponse
        return responseData; // Retourne le message sauvegardé avec l'ID mis à jour
      } else {
        throw Exception('Failed to send message');
      }
    } catch (e) {
      throw Exception(
          'Error sending message: $e'); // Lance une exception en cas d'erreur
    }
  }

  Future<dynamic> callrefused(data) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl/chat/call-refused'),
        headers: await authService.getHeaders(),
        body: jsonEncode(data), // Sérialise le message en JSON
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body); // Décode la réponse
        return responseData; // Retourne le message sauvegardé avec l'ID mis à jour
      } else {
        throw Exception('Failed to send message');
      }
    } catch (e) {
      throw Exception(
          'Error sending message: $e'); // Lance une exception en cas d'erreur
    }
  }

  Future<dynamic> webrtcSendSignale(data) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl/webrtc/send-signal'),
        headers: await authService.getHeaders(),
        body: jsonEncode(data), // Sérialise le message en JSON
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body); // Décode la réponse
        return responseData; // Retourne le message sauvegardé avec l'ID mis à jour
      } else {
        throw Exception('Failed to send message');
      }
    } catch (e) {
      throw Exception(
          'Error sending message: $e'); // Lance une exception en cas d'erreur
    }
  }

  Future<dynamic> callaccepted(data) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl/chat/call-accepted'),
        headers: await authService.getHeaders(),
        body: jsonEncode(data), // Sérialise le message en JSON
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body); // Décode la réponse
        return responseData; // Retourne le message sauvegardé avec l'ID mis à jour
      } else {
        throw Exception('Failed to send message');
      }
    } catch (e) {
      throw Exception(
          'Error sending message: $e'); // Lance une exception en cas d'erreur
    }
  }
}
