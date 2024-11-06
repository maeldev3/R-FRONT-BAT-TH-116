// import 'package:automoto/models/imageInfo.dart';
// import 'package:automoto/models/images/images_model.dart';

// class User {
//   final String id;
//   final String username;
//   final String email;
//   final bool isActive;
//   final bool isSuperAdmin;
//   final DateTime? emailVerifiedAt;
//   final String password;
//   final String token;
//   // final List<CustomerImage> images;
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

//       // images: (json['images'] as List<dynamic>? ?? [])
//       //     .map((imageJson) => CustomerImage.fromJson(imageJson))
//       //     .toList(),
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
//       // 'images': images.map((image) => image.toJson()).toList(),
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
  final String username;
  final String email;
  final bool isActive;
  final bool isSuperAdmin;
  final DateTime? emailVerifiedAt;
  final String password;
  final String token;
  final List<ImageInfo> images; // Liste des images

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
          .map((imageJson) => ImageInfo.fromJson(imageJson))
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
    };
  }

  @override
  String toString() {
    return 'User(id: $id, username: $username, email: $email, isActive: $isActive, isSuperAdmin: $isSuperAdmin, emailVerifiedAt: ${emailVerifiedAt?.toIso8601String() ?? "Not verified"}, token: $token, images: [${images.map((e) => e.toString()).join(", ")}])';
  }
}
