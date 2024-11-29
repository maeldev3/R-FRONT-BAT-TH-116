import 'dart:convert';

class Feature {
  final String? type;
  final Geometry? geometry;
  final Properties? properties;

  Feature({
    this.type,
    this.geometry,
    this.properties,
  });

  factory Feature.fromJson(Map<String, dynamic> json) {
    return Feature(
      type: json['type'] as String?, // Peut être null
      geometry: json['geometry'] != null
          ? Geometry.fromJson(json['geometry'])
          : null, // Si null, retour null
      properties: json['properties'] != null
          ? Properties.fromJson(json['properties'])
          : null, // Si null, retour null
    );
  }

  String toCustomJson() {
    return jsonEncode({
      'type': type,
      'geometry': geometry != null
          ? {
              'type': geometry!.type,
              'coordinates': geometry!.coordinates,
            }
          : null,
      'properties': {
        'label': properties?.label,
        'name': properties?.name,
        'score': properties?.score,
        'id': properties?.id,
        'banId': properties?.banId,
        'type': properties?.type,
        'postcode': properties?.postcode,
        'citycode': properties?.citycode,
        'x': properties?.x,
        'y': properties?.y,
        'city': properties?.city,
        'context': properties?.context,
        'municipality': properties?.municipality,
        'importance': properties?.importance,
      },
    });
  }
}

class Geometry {
  final String? type;
  final List<double>? coordinates;

  Geometry({
    this.type,
    this.coordinates,
  });

  factory Geometry.fromJson(Map<String, dynamic> json) {
    return Geometry(
      type: json['type'] as String?,
      coordinates: json['coordinates'] != null
          ? List<double>.from(json['coordinates'])
          : null, // Si null, retour null
    );
  }

  String toCustomJson() {
    return '{"type": "$type", "coordinates": ${coordinates?.toString() ?? "[]"}}'; // Si coordinates est null, retourner une liste vide
  }
}

class Properties {
  final String? label;
  final double? score;
  final String? id;
  final String? banId;
  final String? type;
  final String? name;
  final String? postcode;
  final String? citycode;
  final double? x;
  final double? y;
  final String? city;
  final String? context;
  final String? municipality;
  final double? importance;

  Properties({
    this.label,
    this.score,
    this.id,
    this.banId,
    this.type,
    this.name,
    this.postcode,
    this.citycode,
    this.x,
    this.y,
    this.city,
    this.context,
    this.municipality,
    this.importance,
  });

  factory Properties.fromJson(Map<String, dynamic> json) {
    return Properties(
      label: json['label'] as String?,
      score: json['score'] as double?,
      id: json['id'] as String?,
      banId: json['banId'] as String?,
      type: json['type'] as String?,
      name: json['name'] as String?,
      postcode: json['postcode'] as String?,
      citycode: json['citycode'] as String?,
      x: json['x'] as double?,
      y: json['y'] as double?,
      city: json['city'] as String?,
      context: json['context'] as String?,
      municipality: json['municipality'] as String?,
      importance: json['importance'] as double?,
    );
  }

  String toCustomJson() {
    return jsonEncode({
      'label': label != null ? '"$label"' : null,
      'name': name != null ? '"$name"' : null,
      'score': score,
      'id': id != null ? '"$id"' : null,
      'banId': banId != null ? '"$banId"' : null,
      'type': type != null ? '"$type"' : null,
      'postcode': postcode != null ? '"$postcode"' : null,
      'citycode': citycode != null ? '"$citycode"' : null,
      'x': x,
      'y': y,
      'city': city != null ? '"$city"' : null,
      'context': context != null ? '"$context"' : null,
      'municipality': municipality != null ? '"$municipality"' : null,
      'importance': importance,
    });
  }
}
