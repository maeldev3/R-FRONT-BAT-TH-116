import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/models/user_model.dart';

class Client {
  int? id;
  final String? name;
  final String? firstName;
  final String? address;
  final String? ville;
  final String? phone;
  final List<CustomerImage> images;
  final User? user;
  // final List<GarageImage> images;

  Client({
    this.id,
    this.name,
    this.firstName,
    this.address,
    this.ville,
    this.phone,
    required this.images,
    this.user,

    // required this.images,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['id'],
      name: json['name'],
      firstName: json['first_name'],
      address: json['address'],
      ville: json['ville'],
      phone: json['phone'],
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => CustomerImage.fromJson(imageJson))
          .toList(),
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': address,
      'firstName': firstName,
      'ville': ville,
      'phone': phone,
      'images': images.map((image) => image.toJson()).toList(),
      'user': user?.toJson(),
      // 'images': images.map((image) => image.toJson()).toList(),
    };
  }
}
