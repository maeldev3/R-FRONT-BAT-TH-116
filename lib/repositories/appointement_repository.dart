// repositories/vehicle_repository.dart
import '../models/appointement.dart';
import '../services/api_appointement.dart';

class ApointementRepository {
  final RdvService apiRdv = RdvService();

  Future<void> createRdv(Appointement data) async {
    await apiRdv.createAppoitement(data.toJson());
  }
}
