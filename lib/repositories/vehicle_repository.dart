import '../models/vehicle.dart';
import '../api/api_vehicle.dart';
import 'dart:io';

class VehicleRepository {
  final ApiVehicle apiService = ApiVehicle(); // Instance de ApiVehicle

  // Récupérer tous les véhicules
  Future<List<Vehicule>> fetchVehicles() async {
    List<dynamic> vehicleList = await apiService.fetchVehicles();
    return vehicleList.map((vehicle) => Vehicule.fromJson(vehicle)).toList();
  }

  Future<List<Vehicule>> fetchVehiclesunchecked() async {
    List<dynamic> vehicleList = await apiService.fetchVehiclesunchecked();
    return vehicleList.map((vehicle) => Vehicule.fromJson(vehicle)).toList();
  }

  Future<List<Vehicule>> fetchallVehicles() async {
    List<dynamic> vehicleList = await apiService.fetchallVehicles();
    return vehicleList.map((vehicle) => Vehicule.fromJson(vehicle)).toList();
  }

  Future<List<Vehicule>> fetchallVehiclesinpection() async {
    List<dynamic> vehicleList = await apiService.fetchallVehiclesinpection();
    return vehicleList.map((vehicle) => Vehicule.fromJson(vehicle)).toList();
  }

  // Future<List<Vehicle>> fetchallVehicleschecked() async {
  //   List<dynamic> vehicleList = await apiService.fetchallVehicleschecked();
  //   return vehicleList.map((vehicle) => Vehicle.fromJson(vehicle)).toList();
  // }

  // Future<List<Vehicle>> fetchallVehiclesRepared() async {
  //   List<dynamic> vehicleList = await apiService.fetchallVehiclesRepared();
  //   return vehicleList.map((vehicle) => Vehicle.fromJson(vehicle)).toList();
  // }

  // Future<List<Vehicle>> fetchallVehiclesVente() async {
  //   List<dynamic> vehicleList = await apiService.fetchallVehiclesVente();
  //   return vehicleList.map((vehicle) => Vehicle.fromJson(vehicle)).toList();
  // }

  Future<List<Vehicule>> fetchallVehiclesStatus(item) async {
    List<dynamic> vehicleList = await apiService.fetchallVehiclesStatus(item);
    return vehicleList.map((vehicle) => Vehicule.fromJson(vehicle)).toList();
  }

  //Créer un nouveau véhicule
  // Future<void> createVehicle(Vehicle vehicle) async {
  //   await apiService.createVehicle(vehicle.toJson());
  // }

  Future<void> createVehicle(Vehicule vehicle, List<File> images) async {
    await apiService.createVehicle(vehicle.toJson(), images);
  }

  // Mettre à jour un véhicule existant
  Future<void> updateVehicle(int id, Vehicule vehicle) async {
    // await apiService.updateVehicle(id, vehicle.toJson());
  }

  // Supprimer un véhicule
  Future<void> deleteVehicle(int vehicleId) async {
    await apiService.deleteVehicle(vehicleId);
  }
}
