import 'dart:convert';
import 'package:http/http.dart' as http;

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

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'] ?? 0, // Default to 0 if 'id' is null
      label: json['label'] as String?,
      name: json['name'] as String?,
      postcode: json['postcode'] as String?, // Nullable postcode
      citycode: json['citycode'] as String?,
      city: json['city'] as String?,
      street: json['street'] as String?,
      latitude: json['latitude'] != null
          ? (json['latitude'] as num).toDouble()
          : null, // Ensure latitude is a double if not null
      longitude: json['longitude'] != null
          ? (json['longitude'] as num).toDouble()
          : null, // Ensure longitude is a double if not null
      context: json['context'] as String?,
      type: json['type'] as String?,
      banId: json['banId'] as String?,
      municipality: json['municipality'] as String?,
      addressableType: json['addressable_type'] as String?,
      addressableId: json['addressable_id'] as int?, // Nullable integer
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'id': id,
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

  @override
  String toString() {
    return '''
Address:
  ID: $id
  Label: $label
  Name: $name
  Postcode: $postcode
  City Code: $citycode
  City: $city
  Street: $street
  Latitude: $latitude
  Longitude: $longitude
  Context: $context
  Type: $type
  Ban ID: $banId
  Municipality: $municipality
  Addressable Type: $addressableType
  Addressable ID: $addressableId
''';
  }
}
