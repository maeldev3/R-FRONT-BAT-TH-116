// class User {
//   final String id;
//   final String username; // Nouveau champ
//   final String email;
//   final bool isActive; // Nouveau champ
//   final bool isSuperAdmin; // Nouveau champ
//   final DateTime? emailVerifiedAt; // Nouveau champ
//   final String password; // Nouveau champ
//   final String token;
//   final String profileImage;

//   User({
//     required this.id,
//     required this.username, // Nouveau champ
//     required this.email,
//     required this.isActive, // Nouveau champ
//     required this.isSuperAdmin, // Nouveau champ
//     this.emailVerifiedAt, // Nouveau champ
//     required this.password, // Nouveau champ
//     required this.token, // Nouveau champ
//     required this.profileImage,
//   });
//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'] != null
//           ? json['id'].toString()
//           : '', // Assurez-vous que 'id' n'est pas null
//       username: json['username'] ?? '', // Valeur par défaut si null
//       email: json['email'] ?? '', // Assurez-vous que 'email' n'est pas null
//       isActive: json['is_active'] is bool
//           ? json['is_active']
//           : true, // Valeur par défaut si null ou non booléen
//       isSuperAdmin: json['is_super_admin'] is bool
//           ? json['is_super_admin']
//           : false, // Valeur par défaut si null ou non booléen
//       emailVerifiedAt: json['email_verified_at'] != null
//           ? DateTime.tryParse(json[
//               'email_verified_at']) // Utiliser tryParse pour éviter les erreurs
//           : null, // Gestion de la date
//       password:
//           json['password'] ?? '', // Assurez-vous que 'password' n'est pas null
//       token: json['tokent'] ?? '',
//       profileImage: json['tokent'] ?? '',
//     );
//   }
// }
// class User {
//   final String id;
//   final String username;
//   final String email;
//   final bool isActive;
//   final bool isSuperAdmin;
//   final DateTime? emailVerifiedAt;
//   final String password;
//   final String token;
//   final String profileImage;

//   User({
//     required this.id,
//     required this.username,
//     required this.email,
//     required this.isActive,
//     required this.isSuperAdmin,
//     this.emailVerifiedAt,
//     required this.password,
//     required this.token,
//     required this.profileImage,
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
//       profileImage:
//           json['profile_image'] ?? '', // Corrigé pour utiliser 'profile_image'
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
//       'profile_image': profileImage,
//     };
//   }
// }

import 'package:automoto/models/images/images_model.dart';

class User {
  final String id;
  final String username;
  final String email;
  final bool isActive;
  final bool isSuperAdmin;
  final DateTime? emailVerifiedAt;
  final String password;
  final String token;
  final List<CustomerImage> images;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.isActive,
    required this.isSuperAdmin,
    this.emailVerifiedAt,
    required this.password,
    required this.token,
    required this.images,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id']?.toString() ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      isActive: json['is_active'] is bool ? json['is_active'] : true,
      isSuperAdmin:
          json['is_super_admin'] is bool ? json['is_super_admin'] : false,
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.tryParse(json['email_verified_at'])
          : null,
      password: json['password'] ?? '',
      token: json['token'] ?? '',
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => CustomerImage.fromJson(imageJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'is_active': isActive,
      'is_super_admin': isSuperAdmin,
      'email_verified_at': emailVerifiedAt?.toIso8601String(),
      'password': password,
      'token': token,
      'images': images.map((image) => image.toJson()).toList(),
    };
  }
}
