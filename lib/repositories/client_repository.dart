import '../api/api_client.dart';
import '../models/client/client_model.dart';

class ClientRepository {
  final ApiClient apiService = ApiClient();

  Future<List<Client>> fetchClient() async {
    List<dynamic> data = await apiService.fetchClient();
    return data.map((user) => Client.fromJson(user)).toList();
  }

  // Future<void> createClientGarage(Client data) async {
  //   await apiService.createClientGarage(data.toJson());
  // }
  // Future<void> createClientGarage(Client data) async {
  //   try {
  //     await apiService.createClientGarage(data.toJson());
  //   } catch (error) {
  //     // Ici on passe l'erreur au-dessus
  //     // print("Erreur dans le repository : $error");
  //     throw Exception("$error");
  //   }
  // }
  Future<void> createClientGarage(Client data) async {
    try {
      await apiService.createClientGarage(data.toJson());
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
