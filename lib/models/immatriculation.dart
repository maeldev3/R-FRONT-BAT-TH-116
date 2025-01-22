import 'dart:convert';

// Model class for a vehicle
class Immatriculation {
  final String immatriculation;

  Immatriculation({required this.immatriculation});

  // Factory method to create a Vehicule instance from JSON
  factory Immatriculation.fromJson(Map<String, dynamic> json) {
    return Immatriculation(
      immatriculation: json['immatriculation'],
    );
  }

  // Method to convert a Vehicule instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'immatriculation': immatriculation,
    };
  }

  // Method to convert a list of JSON objects to a list of Vehicule instances
  static List<Immatriculation> listFromJson(String jsonData) {
    final List<dynamic> jsonList = json.decode(jsonData);
    return jsonList
        .map((jsonItem) => Immatriculation.fromJson(jsonItem))
        .toList();
  }

  // Method to convert a list of Vehicule instances to a JSON string
  static String listToJson(List<Immatriculation> vehicules) {
    final List<Map<String, dynamic>> jsonList =
        vehicules.map((vehicule) => vehicule.toJson()).toList();
    return json.encode(jsonList);
  }
}
