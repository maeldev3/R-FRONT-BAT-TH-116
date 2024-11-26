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
  final Map<String, dynamic>? features;
  final Map<String, dynamic>? properties;
  final Map<String, dynamic>? geometry;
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
      features: json['features'] as Map<String, dynamic>?,
      properties: json['properties'] as Map<String, dynamic>?,
      geometry: json['geometry'] as Map<String, dynamic>?,
      token: json['token'],
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => ImageInfo.fromJson(imageJson))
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
  token: $token, 
  images: [${images.map((e) => e.toString()).join(", ")}]
)
''';
  }
}
