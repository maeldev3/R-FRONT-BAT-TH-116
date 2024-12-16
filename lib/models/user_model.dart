// import 'package:automoto/models/imageInfo.dart';

// class User {
//   final String id;
//   final String username;
//   final String email;
//   final bool isActive;
//   final bool isSuperAdmin;
//   final DateTime? emailVerifiedAt;
//   final String password;
//   final String token;
//   final List<ImageInfo> images; // Liste des images

//   User({
//     required this.id,
//     required this.username,
//     required this.email,
//     required this.isActive,
//     required this.isSuperAdmin,
//     this.emailVerifiedAt,
//     required this.password,
//     required this.token,
//     required this.images,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id']?.toString() ?? '',
//       username: json['username'] ?? '',
//       email: json['email'] ?? '',
//       isActive: json['is_active'] is bool ? json['is_active'] : true,
//       isSuperAdmin:
//           json['is_super_admin'] is bool ? json['is_super_admin'] : false,
//       emailVerifiedAt: json['email_verified_at'] != null
//           ? DateTime.tryParse(json['email_verified_at'])
//           : null,
//       password: json['password'] ?? '',
//       token: json['token'] ?? '',
//       images: (json['images'] as List<dynamic>? ?? [])
//           .map((imageJson) => ImageInfo.fromJson(imageJson))
//           .toList(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'username': username,
//       'email': email,
//       'is_active': isActive,
//       'is_super_admin': isSuperAdmin,
//       'email_verified_at': emailVerifiedAt?.toIso8601String(),
//       'password': password,
//       'token': token,
//     };
//   }

//   @override
//   String toString() {
//     return 'User(id: $id, username: $username, email: $email, isActive: $isActive, isSuperAdmin: $isSuperAdmin, emailVerifiedAt: ${emailVerifiedAt?.toIso8601String() ?? "Not verified"}, token: $token, images: [${images.map((e) => e.toString()).join(", ")}])';
//   }
// }

// import 'package:automoto/models/imageInfo.dart';

// class User {
//   final String id;
//   final String? username;
//   final String email;
//   final String? firstName;
//   final bool isActive;
//   final bool isSuperAdmin;
//   final DateTime? emailVerifiedAt;
//   final String? password;
//   final String? name;
//   final String? pays;
//   final String? region;
//   final String? department;
//   final String? municipality;
//   final String? codePostal;
//   final String? address;
//   final String? ville;
//   final String? phone;
//   final String? code;
//   final int? paysId;
//   final String? typeCompte;
//   final Map<String, dynamic>? features;
//   final Map<String, dynamic>? properties;
//   final Map<String, dynamic>? geometry;

//   final Map<String, dynamic>? coordinates;
//   final String? token;
//   final List<ImageInfo> images;

//   User({
//     required this.id,
//     this.username,
//     required this.email,
//     this.firstName,
//     required this.isActive,
//     required this.isSuperAdmin,
//     this.emailVerifiedAt,
//     this.password,
//     this.name,
//     this.pays,
//     this.region,
//     this.department,
//     this.municipality,
//     this.codePostal,
//     this.address,
//     this.ville,
//     this.phone,
//     this.code,
//     this.paysId,
//     this.typeCompte,
//     this.features,
//     this.properties,
//     this.geometry,
//     this.coordinates,
//     this.token,
//     required this.images,
//   });

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id']?.toString() ?? '',
//       username: json['username'],
//       email: json['email'] ?? '',
//       firstName: json['first_name'],
//       isActive: json['is_active'] is bool ? json['is_active'] : true,
//       isSuperAdmin:
//           json['is_super_admin'] is bool ? json['is_super_admin'] : false,
//       emailVerifiedAt: json['email_verified_at'] != null
//           ? DateTime.tryParse(json['email_verified_at'])
//           : null,
//       password: json['password'],
//       name: json['name'],
//       pays: json['pays'],
//       region: json['region'],
//       department: json['department'],
//       municipality: json['municipality'],
//       codePostal: json['code_postal'],
//       address: json['address'],
//       ville: json['ville'],
//       phone: json['phone'],
//       code: json['code'],
//       paysId: json['pays_id'] != null
//           ? int.tryParse(json['pays_id'].toString())
//           : null,
//       typeCompte: json['type_compte'],
//       features: json['features'] as Map<String, dynamic>?,
//       properties: json['properties'] as Map<String, dynamic>?,
//       coordinates: json['coordinates'] as Map<String, dynamic>?,
//       geometry: json['geometry'] as Map<String, dynamic>?,
//       token: json['token'],
//       images: (json['images'] as List<dynamic>? ?? [])
//           .map((imageJson) => ImageInfo.fromJson(imageJson))
//           .toList(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'username': username,
//       'email': email,
//       'first_name': firstName,
//       'is_active': isActive,
//       'is_super_admin': isSuperAdmin,
//       'email_verified_at': emailVerifiedAt?.toIso8601String(),
//       'password': password,
//       'name': name,
//       'pays': pays,
//       'region': region,
//       'department': department,
//       'municipality': municipality,
//       'code_postal': codePostal,
//       'address': address,
//       'ville': ville,
//       'phone': phone,
//       'code': code,
//       'pays_id': paysId,
//       'type_compte': typeCompte,
//       'features': features,
//       'properties': properties,
//       'geometry': geometry,
//       'token': token,
//       // 'images': images.map((image) => image.toJson()).toList(),
//     };
//   }

//   @override
//   String toString() {
//     return '''
// User(
//   id: $id,
//   username: $username,
//   email: $email,
//   firstName: $firstName,
//   isActive: $isActive,
//   isSuperAdmin: $isSuperAdmin,
//   emailVerifiedAt: ${emailVerifiedAt?.toIso8601String() ?? "Not verified"},
//   password: $password,
//   name: $name,
//   pays: $pays,
//   region: $region,
//   department: $department,
//   municipality: $municipality,
//   codePostal: $codePostal,
//   address: $address,
//   ville: $ville,
//   phone: $phone,
//   code: $code,
//   paysId: $paysId,
//   typeCompte: $typeCompte,
//   features: $features,
//   properties: $properties,
//   geometry: $geometry,
//   token: $token,
//   images: [${images.map((e) => e.toString()).join(", ")}]
// )
// ''';
//   }
// }

import 'package:automoto/models/imageInfo.dart';

class User {
  final String id;
  final String? username;
  final String email;
  final String? firstName;
  final bool isActive;
  final bool isSuperAdmin;
  final DateTime? emailVerifiedAt;
  final String? password;
  final String? name;
  final String? pays;
  final String? region;
  final String? department;
  final String? municipality;
  final String? codePostal;
  final String? address;
  final String? ville;
  final String? phone;
  final String? code;
  final int? paysId;
  final String? typeCompte;
  final List<Map<String, dynamic>>? features;

  final Map<String, dynamic>? properties;
  final Map<String, dynamic>? geometry;
  final List<Map<String, double>>? coordinates;
  final double? latitude; // Correspondance avec la base de données
  final double? longitude; // Correspondance avec la base de données
  final String? token;
  final List<ImageInfo> images;

  User({
    required this.id,
    this.username,
    required this.email,
    this.firstName,
    required this.isActive,
    required this.isSuperAdmin,
    this.emailVerifiedAt,
    this.password,
    this.name,
    this.pays,
    this.region,
    this.department,
    this.municipality,
    this.codePostal,
    this.address,
    this.ville,
    this.phone,
    this.code,
    this.paysId,
    this.typeCompte,
    this.features,
    this.properties,
    this.geometry,
    this.coordinates,
    this.latitude,
    this.longitude,
    this.token,
    required this.images,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id']?.toString() ?? '',
      username: json['username'],
      email: json['email'] ?? '',
      firstName: json['first_name'],
      isActive: json['is_active'] is bool ? json['is_active'] : true,
      isSuperAdmin:
          json['is_super_admin'] is bool ? json['is_super_admin'] : false,
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.tryParse(json['email_verified_at'])
          : null,
      password: json['password'],
      name: json['name'],
      pays: json['pays'],
      region: json['region'],
      department: json['department'],
      municipality: json['municipality'],
      codePostal: json['code_postal'],
      address: json['address'],
      ville: json['ville'],
      phone: json['phone'],
      code: json['code'],
      paysId: json['pays_id'] != null
          ? int.tryParse(json['pays_id'].toString())
          : null,
      typeCompte: json['type_compte'],
      features: (json['features'] as List<dynamic>?)
          ?.map((item) => Map<String, dynamic>.from(item))
          .toList(),
      geometry:
          json['geometry'] != null && json['geometry'] is Map<String, dynamic>
              ? json['geometry'] as Map<String, dynamic>
              : null,
      latitude: json['latitude'] != null
          ? double.tryParse(json['latitude'].toString())
          : null,
      longitude: json['longitude'] != null
          ? double.tryParse(json['longitude'].toString())
          : null,
      token: json['token'],
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => ImageInfo.fromJson(imageJson))
          .toList(),
      // coordinates: (json['coordinates'] as List<dynamic>? ?? []).map((coord) {
      //   if (coord is Map<String, dynamic> &&
      //       coord.containsKey('latitude') &&
      //       coord.containsKey('longitude')) {
      //     return {
      //       'latitude': double.tryParse(coord['latitude'].toString()) ?? 0.0,
      //       'longitude': double.tryParse(coord['longitude'].toString()) ?? 0.0,
      //     };
      //   } else {
      //     throw FormatException(
      //         'Invalid coordinate object: $coord. Expected a Map with latitude and longitude.');
      //   }
      // }).toList(),

      coordinates: (json['coordinates'] as List<dynamic>? ?? [])
          .where((coord) => coord is Map<String, dynamic>)
          .map((coord) {
            try {
              final latitude = double.tryParse(coord['latitude'].toString());
              final longitude = double.tryParse(coord['longitude'].toString());

              if (latitude == null || longitude == null) {
                throw FormatException(
                    'Invalid latitude or longitude values: $coord');
              }

              return {
                'latitude': latitude,
                'longitude': longitude,
              };
            } catch (e) {
              // Log ou gérer l'erreur
              print('Error parsing coordinate: $e');
              return null; // Retournez null si nécessaire
            }
          })
          .where((coord) => coord != null) // Supprimez les null
          .cast<Map<String, double>>() // Assurez le type final
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'first_name': firstName,
      'is_active': isActive,
      'is_super_admin': isSuperAdmin,
      'email_verified_at': emailVerifiedAt?.toIso8601String(),
      'password': password,
      'name': name,
      'pays': pays,
      'region': region,
      'department': department,
      'municipality': municipality,
      'code_postal': codePostal,
      'address': address,
      'ville': ville,
      'phone': phone,
      'code': code,
      'pays_id': paysId,
      'type_compte': typeCompte,
      'features': features,
      'properties': properties,
      'geometry': geometry,
      'coordinates': coordinates,
      'latitude': latitude,
      'longitude': longitude,
      'token': token,
      // 'images': images.map((image) => image.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return '''
User(
  id: $id, 
  username: $username, 
  email: $email, 
  firstName: $firstName, 
  isActive: $isActive, 
  isSuperAdmin: $isSuperAdmin, 
  emailVerifiedAt: ${emailVerifiedAt?.toIso8601String() ?? "Not verified"}, 
  password: $password, 
  name: $name, 
  pays: $pays, 
  region: $region, 
  department: $department, 
  municipality: $municipality, 
  codePostal: $codePostal, 
  address: $address, 
  ville: $ville, 
  phone: $phone, 
  code: $code, 
  paysId: $paysId, 
  typeCompte: $typeCompte, 
  features: $features, 
  properties: $properties, 
  geometry: $geometry, 
  latitude: $latitude, 
  longitude: $longitude, 
  token: $token, 
  images: [${images.map((e) => e.toString()).join(", ")}]
)
''';
  }
}
