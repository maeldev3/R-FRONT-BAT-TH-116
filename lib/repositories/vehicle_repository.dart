// repositories/vehicle_repository.dart
import '../models/vehicle.dart';
import '../api/api_vehicle.dart';

class VehicleRepository {
  final ApiVehicle apiService = ApiVehicle(); // Instance de ApiVehicle

  // Récupérer tous les véhicules
  Future<List<Vehicle>> fetchVehicles() async {
    List<dynamic> vehicleList = await apiService.fetchVehicles();
    return vehicleList.map((vehicle) => Vehicle.fromJson(vehicle)).toList();
  }

  //Créer un nouveau véhicule
  Future<void> createVehicle(Vehicle vehicle) async {
    // await apiService.createVehicle(vehicle.toJson());
  }

  // Mettre à jour un véhicule existant
  Future<void> updateVehicle(int id, Vehicle vehicle) async {
    // await apiService.updateVehicle(id, vehicle.toJson());
  }

  // Supprimer un véhicule
  Future<void> deleteVehicle(int vehicleId) async {
    await apiService.deleteVehicle(vehicleId);
  }
}
