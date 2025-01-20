import 'package:automoto/api/api_call.dart';

import '../models/call.dart';

class CallRepository {
  final ApiCallService apiService = ApiCallService();

  Future<void> createCall(Call call) async {
    try {
      await apiService.initiateCall(call.toJson());
    } catch (e) {
      throw Exception('Erreur lors de la création de l\'appel : $e');
    }
  }

  // Fonction pour terminer un appel
  Future<void> endCall(String vehicleRegistration) async {
    try {
      await apiService.endCall(vehicleRegistration);
    } catch (e) {
      throw Exception('Erreur lors de la terminaison de l\'appel : $e');
    }
  }
}
