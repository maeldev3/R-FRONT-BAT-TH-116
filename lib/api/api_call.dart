import 'dart:convert';
import 'package:automoto/config.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:http/http.dart' as http;

class ApiCallService {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  Future<http.Response> initiateCall(Map<String, dynamic> data) async {
    final uri = Uri.parse('$apiUrl/chat/start-call');
    final headers = await authService.getHeaders();

    final response = await http.post(
      uri,
      headers: headers,
      body: jsonEncode(data),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response; // Succès
    } else {
      throw Exception('Erreur : ${response.body}');
    }
  }

  Future<http.Response> endCall(String vehicleRegistration) async {
    final uri = Uri.parse('$apiUrl/chat/end-call/$vehicleRegistration');
    final headers = await authService.getHeaders();

    final response = await http.post(
      uri,
      headers: headers,
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response; // Succès
    } else {
      throw Exception('Erreur : ${response.body}');
    }
  }
}
