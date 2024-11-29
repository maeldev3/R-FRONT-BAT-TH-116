import 'dart:convert';

class FuaturemapMada {
  String? village;
  String? city;
  String? county;
  String? state;
  String? iso3166Lvl3;
  String? country;
  String? countryCode;

  FuaturemapMada({
    this.village,
    this.city,
    this.county,
    this.state,
    this.iso3166Lvl3,
    this.country,
    this.countryCode,
  });

  factory FuaturemapMada.fromJson(Map<String, dynamic> json) {
    return FuaturemapMada(
      village: json['village'],
      city: json['city'],
      county: json['county'],
      state: json['state'],
      iso3166Lvl3: json['ISO3166-2-lvl3'],
      country: json['country'],
      countryCode: json['country_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'village': village,
      'city': city,
      'county': county,
      'state': state,
      'ISO3166-2-lvl3': iso3166Lvl3,
      'country': country,
      'country_code': countryCode,
    };
  }

  // Méthode toCustomJson pour retourner une chaîne JSON formatée
  String toCustomJson() {
    return jsonEncode({
      'village': village,
      'city': city,
      'county': county,
      'state': state,
      'ISO3166-2-lvl3': iso3166Lvl3,
      'country': country,
      'country_code': countryCode,
    });
  }

  // Méthode toString pour retourner la chaîne JSON complète
  @override
  String toString() {
    return '{'
        ' village: $village, '
        'city: $city, '
        'county: $county, '
        'state: $state, '
        'iso3166Lvl3: $iso3166Lvl3, '
        'country: $country, '
        'countryCode: $countryCode'
        '}';
  }
}

class Place {
  int? placeId;
  String? licence;
  String? osmType;
  int? osmId;
  double? lat;
  double? lon;
  String? placeClass;
  String? type;
  int? placeRank;
  double? importance;
  String? addressType;
  String? name;
  String? displayName;
  FuaturemapMada? address;
  List<String>? boundingBox;

  Place({
    this.placeId,
    this.licence,
    this.osmType,
    this.osmId,
    this.lat,
    this.lon,
    this.placeClass,
    this.type,
    this.placeRank,
    this.importance,
    this.addressType,
    this.name,
    this.displayName,
    this.address,
    this.boundingBox,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      placeId: json['place_id'],
      licence: json['licence'],
      osmType: json['osm_type'],
      osmId: json['osm_id'],
      lat: double.tryParse(json['lat'] ?? ''),
      lon: double.tryParse(json['lon'] ?? ''),
      placeClass: json['class'],
      type: json['type'],
      placeRank: json['place_rank'],
      importance: json['importance'],
      addressType: json['addresstype'],
      name: json['name'],
      displayName: json['display_name'],
      address: json['address'] != null
          ? FuaturemapMada.fromJson(json['address'])
          : null,
      boundingBox: json['boundingbox'] != null
          ? List<String>.from(json['boundingbox'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'place_id': placeId,
      'licence': licence,
      'osm_type': osmType,
      'osm_id': osmId,
      'lat': lat,
      'lon': lon,
      'class': placeClass,
      'type': type,
      'place_rank': placeRank,
      'importance': importance,
      'addresstype': addressType,
      'name': name,
      'display_name': displayName,
      'address': address?.toJson(),
      'boundingbox': boundingBox,
    };
  }

  // Méthode toCustomJson pour retourner une chaîne JSON formatée
  String toCustomJson() {
    return jsonEncode({
      'place_id': placeId,
      'licence': licence,
      'osm_type': osmType,
      'osm_id': osmId,
      'lat': lat,
      'lon': lon,
      'class': placeClass,
      'type': type,
      'place_rank': placeRank,
      'importance': importance,
      'addresstype': addressType,
      'name': name,
      'display_name': displayName,
      'address': address?.toJson(),
      'boundingbox': boundingBox,
    });
  }

  // Méthode toString pour afficher le contenu sous forme de chaîne JSON
  @override
  String toString() {
    return ' {'
        ' placeId: $placeId, '
        'licence: $licence, '
        'osmType: $osmType, '
        'osmId: $osmId, '
        'lat: $lat, '
        'lon: $lon, '
        'placeClass: $placeClass, '
        'type: $type, '
        'placeRank: $placeRank, '
        'importance: $importance, '
        'addressType: $addressType, '
        'name: $name, '
        'displayName: $displayName, '
        'address: $address, '
        'boundingBox: $boundingBox'
        '}';
  }
}



// class FuaturemapMada {
//   final int placeId;
//   final String licence;
//   final String osmType;
//   final int osmId;
//   final String lat;
//   final String lon;
//   final String name;
//   final String displayName;

//   FuaturemapMada({
//     required this.placeId,
//     required this.licence,
//     required this.osmType,
//     required this.osmId,
//     required this.lat,
//     required this.lon,
//     required this.name,
//     required this.displayName,
//   });

//   factory FuaturemapMada.fromJson(Map<String, dynamic> json) {
//     return FuaturemapMada(
//       placeId: json['place_id'],
//       licence: json['licence'],
//       osmType: json['osm_type'],
//       osmId: json['osm_id'],
//       lat: json['lat'],
//       lon: json['lon'],
//       name: json['name'],
//       displayName: json['display_name'],
//     );
//   }
// }

// class FeatureResponse {
//   final List<FuaturemapMada> features;

//   FeatureResponse({required this.features});

//   factory FeatureResponse.fromJson(Map<String, dynamic> json) {
//     return FeatureResponse(
//       features: (json['featuresmapMada'] as List<dynamic>)
//           .map((e) => FuaturemapMada.fromJson(e as Map<String, dynamic>))
//           .toList(),
//     );
//   }
// }
