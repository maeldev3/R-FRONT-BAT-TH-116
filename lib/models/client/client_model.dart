// import 'package:automoto/models/images/images_model.dart';
// import 'package:automoto/models/user_model.dart';

// class Client {
//   int? id;
//   final String? name;
//   final String? firstName;
//   final String? address;
//   final String? ville;
//   final String? phone;
//   final List<CustomerImage> images;
//   final User? user;

//   Client({
//     this.id,
//     this.name,
//     this.firstName,
//     this.address,
//     this.ville,
//     this.phone,
//     required this.images,
//     this.user,

//     // required this.images,
//   });

//   factory Client.fromJson(Map<String, dynamic> json) {
//     return Client(
//       id: json['id'],
//       name: json['name'],
//       firstName: json['first_name'],
//       address: json['address'],
//       ville: json['ville'],
//       phone: json['phone'],
//       images: (json['images'] as List<dynamic>? ?? [])
//           .map((imageJson) => CustomerImage.fromJson(imageJson))
//           .toList(),
//       user: json['user'] != null ? User.fromJson(json['user']) : null,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'email': address,
//       'firstName': firstName,
//       'ville': ville,
//       'phone': phone,
//       'images': images.map((image) => image.toJson()).toList(),
//       'user': user?.toJson(),
//     };
//   }

//   @override
//   String toString() {
//     // return 'Client(name: $name, firstName: $firstName, address: $address, ville: $ville, phone: $phone)';
//     return 'Client(name: $name, firstName: $firstName, address: $address, ville: $ville, phone: $phone, user: ${user?.username ?? "N/A"}, email: ${user?.email ?? "N/A"}, images: ${user?.images.isNotEmpty == true ? user!.images.map((e) => e.toString()).join(", ") : "No images"})';
//   }
// }

import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/models/pays/pays_model.dart';
import 'package:automoto/models/user_model.dart';

class Client {
  int? id;
  final String? name;
  final String? firstName;
  final String? pseudo;
  final String? address;
  final String? codePostal;
  final String? ville;
  final String? phone;
  final double? longitude;
  final double? latitude;
  // final String? pays;
  final String? email;
  final String? password;
  final String? type_compte;
  // Pays? pays;
  // final Map<String, dynamic> pays;
  // final List<CustomerImage> images;
  final String? pays;
  final User? user;
  final String? region;
  final String? department;
  final String? municipality;
  final List<Map<String, dynamic>>? features; // Propriétés supplémentaires

  Client({
    this.id,
    this.name,
    this.firstName,
    this.address,
    this.codePostal,
    this.ville,
    this.phone,
    required this.pays,
    this.email,
    this.password,
    this.pseudo,
    this.longitude,
    this.latitude,
    // required this.images,
    this.user,
    this.type_compte,
    this.region,
    this.department,
    this.municipality,
    this.features, // Initialisation de 'properties'
  });

  // Factory method pour créer un Client à partir d'un JSON
  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['id'],
      name: json['name'],
      firstName: json['first_name'],
      address: json['address'],
      codePostal: json['code_postal'],
      ville: json['ville'],
      phone: json['phone'],
      pays: json['pays'],
      latitude: json['latitude'] != null
          ? double.parse(json['latitude'].toString())
          : null,
      longitude: json['longitude'] != null
          ? double.parse(json['longitude'].toString())
          : null,
      department: json['department'],
      region: json['region'],
      email: json['email'],
      password: json['password'],
      pseudo: json['username'],
      type_compte: json['type_compte'],
      municipality: json['municipality'],
      // images: (json['images'] as List<dynamic>? ?? [])
      //     .map((imageJson) => CustomerImage.fromJson(imageJson))
      //     .toList(),
      features: (json['features'] as List<dynamic>?)
          ?.map((item) => Map<String, dynamic>.from(item))
          .toList(),
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  // Convertir l'objet Client en JSON
  Map<String, dynamic> toJson() {
    return {
      // 'id': id,
      'name': name,
      'first_name': firstName,
      'address': address,
      'code_postal': codePostal,
      'ville': ville,
      'longitude': longitude,
      'latitude': latitude,
      'phone': phone,
      'pays': pays,
      'region': region,
      'email': email,
      'password': password,
      'username': pseudo,
      'type_compte': type_compte,
      'department': department,
      'features': features,
      'municipality': municipality
      // 'images': images.map((image) => image.toJson()).toList(),
      // 'user': user?.toJson(),
    };
  }

//  ${images.isNotEmpty ? images.map((e) => e.toString()).join(", ") : "No images"})
  @override
  String toString() {
    return 'Client(features: $features,municipality $municipality, longitude:$longitude, latitude:$latitude, department: $department,name: $name, firstName: $firstName, address: $address, codePostal: $codePostal, ville: $ville, phone: $phone, pays: $pays, region: $region, email: $email, user: ${user?.username ?? "N/A"}, images:';
  }
}
