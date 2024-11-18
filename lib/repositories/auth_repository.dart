import 'package:automoto/models/client/client_model.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthRepository {
  final AuthService _authService = AuthService();

  Future<dynamic> login(String email, String password) {
    return _authService.login(email, password);
  }

  // Future<User?> register(String username, String email, String password) {
  //   return _authService.register(username, email, password);
  // }

  Future<User?> register(String username, String email, String password) async {
    try {
      return _authService.register(username, email, password);
    } catch (error) {
      // Capturez uniquement le message d'erreur et lancez une exception avec ce message
      String errorMessage = error.toString(); // Convertir l'erreur en chaîne
      if (errorMessage.startsWith("Exception:")) {
        errorMessage =
            errorMessage.substring(10); // Supprimer "Exception:" du message
      }
      throw Exception(
          errorMessage); // Lancez l'exception avec le message d'erreur
    }
  }

  Future<Client?> verificode(String email, String code) async {
    try {
      return _authService.verificode(email, code);
    } catch (error) {
      // Capturez uniquement le message d'erreur et lancez une exception avec ce message
      String errorMessage = error.toString(); // Convertir l'erreur en chaîne
      if (errorMessage.startsWith("Exception:")) {
        errorMessage =
            errorMessage.substring(10); // Supprimer "Exception:" du message
      }
      throw Exception(
          errorMessage); // Lancez l'exception avec le message d'erreur
    }
  }
}
