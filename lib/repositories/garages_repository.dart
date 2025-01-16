import 'dart:io';

import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/services/Garages/garages_service.dart';

class GaragesRepository {
  final GaragesService garageService = GaragesService();

  // Future<void> createGarage(Garage garage, List<File> images) async {
  //   await garageService.createNewGarage(garage.toJson(), images);
  // }
  Future<void> createGarage(Garage garage, List<File> images) async {
    await garageService.createNewGarage(garage.toJson(), images);
    print("Payload final envoyé: ${garage.toJson()}");
  }

  // Future<List<Vehicle>> myGarages() async {
  //   await garageService.myGarages();
  // }

  Future<List<Garage>> myGarages() async {
    List<dynamic> vehicleList = await garageService.myGarages();
    return vehicleList.map((item) => Garage.fromJson(item)).toList();
  }

  // Future<List<Garage>> fetchFilteredGarages(a, b, c) async {
  //   List<dynamic> vehicleList =
  //       await garageService.fetchFilteredGarages(a, b, c);
  //   return vehicleList.map((item) => Garage.fromJson(item)).toList();
  // }

  Future<List<Garage>> fetchFilteredGarages(
      Map<String, String> filters,
      List<int>? filterMotif,
      List<int>? filterServiceIds,
      List<int>? selectedVehicleIds,
      List<int>? modelIds,
      double lat,
      double long,
      int distance) async {
    try {
      List<dynamic> vehicleList = await garageService.fetchFilteredGarages(
          filters,
          filterMotif,
          filterServiceIds,
          selectedVehicleIds,
          modelIds,
          lat ?? 0.0,
          long ?? 0.0,
          distance ?? 10);

      // Mapper chaque élément JSON en objet Garage
      return vehicleList.map((item) => Garage.fromJson(item)).toList();
    } catch (e) {
      print(' repository Erreur lors du traitement des garages: $e');
      throw Exception('repository Erreur lors de la récupération des garages.');
    }
  }

  Future<List<Garage>> fetchAllGarages() async {
    List<dynamic> garageList = await garageService.fetchAllGarages();
    return garageList.map((vehicle) => Garage.fromJson(vehicle)).toList();
  }
}
