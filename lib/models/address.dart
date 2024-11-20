import 'dart:convert';

// Classe représentant un modèle d'adresse
class Address {
  final int id;
  final String? label;
  final String? name;
  final String? postcode;
  final String? citycode;
  final String? city;
  final String? street;
  final double? latitude;
  final double? longitude;
  final String? context;
  final String? type;
  final String? banId;
  final String? municipality;
  final String? addressableType;
  final int? addressableId;

  Address({
    required this.id,
    this.label,
    this.name,
    this.postcode,
    this.citycode,
    this.city,
    this.street,
    this.latitude,
    this.longitude,
    this.context,
    this.type,
    this.banId,
    this.municipality,
    this.addressableType,
    this.addressableId,
  });

  // Méthode pour créer une instance de Address à partir d'un JSON
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      label: json['label'],
      name: json['name'],
      postcode: json['postcode'],
      citycode: json['citycode'],
      city: json['city'],
      street: json['street'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      context: json['context'],
      type: json['type'],
      banId: json['banId'],
      municipality: json['municipality'],
      addressableType: json['addressable_type'],
      addressableId: json['addressable_id'],
    );
  }

  // Méthode pour convertir un objet Address en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'name': name,
      'postcode': postcode,
      'citycode': citycode,
      'city': city,
      'street': street,
      'latitude': latitude,
      'longitude': longitude,
      'context': context,
      'type': type,
      'banId': banId,
      'municipality': municipality,
      'addressable_type': addressableType,
      'addressable_id': addressableId,
    };
  }
}
