import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/models/user_model.dart';

class Garage {
  // final int? id;
  // final int? userId;
  final String? name;
  final String? siret;
  final String? siren;
  final String? nif;
  final String? bio;
  final String? stat;
  final String? codePostal;
  final double? latitude;
  final double? longitude;
  final String? ville;
  final String? address;
  final String? phone;
  final String? email;
  final String? openingHours;
  final String? closeHours;
  final String? technician;
  final String? responsibleName;
  final String? speciality;
  final String? pays;
  final DateTime? establishment_date;
  final String? certifications;
  final String? insurance;
  final String? languages;
  final bool is_active; // Modifié pour le rendre non nullable
  final User? user; // User peut être nullable
  final List<GarageImage> images; // Cette propriété doit être requise

  Garage({
    // this.id,
    // this.userId,
    this.name,
    this.siret,
    this.siren,
    this.nif,
    this.bio,
    this.stat,
    this.codePostal,
    this.latitude,
    this.longitude,
    this.ville,
    this.address,
    this.phone,
    this.email,
    this.openingHours,
    this.closeHours,
    this.technician,
    this.responsibleName,
    this.speciality,
    this.pays,
    this.establishment_date,
    this.certifications,
    this.insurance,
    this.languages,
    required this.is_active,
    this.user,
    required this.images,
  });

  factory Garage.fromJson(Map<String, dynamic> json) {
    var imageList = json['images'] as List;
    List<GarageImage> imagesList =
        imageList.map((i) => GarageImage.fromJson(i)).toList();

    return Garage(
      // id: json['id'],
      // userId: json['user_id'],
      name: json['name'],
      siret: json['siret'],
      siren: json['siren'],
      nif: json['nif'],
      bio: json['bio'],
      stat: json['stat'],
      codePostal: json['code_postal'],
      latitude: json['latitude'] != null
          ? double.parse(json['latitude'].toString())
          : null,
      longitude: json['longitude'] != null
          ? double.parse(json['longitude'].toString())
          : null,
      ville: json['ville'] as String?,
      address: json['address'],
      phone: json['phone'],
      email: json['email'],
      openingHours: json['opening_hours'],
      closeHours: json['close_hours'],
      technician: json['technician'],
      responsibleName: json['responsible_name'],
      speciality: json['speciality'],
      pays: json['pays'],
      establishment_date: json['establishment_date'] != null
          ? DateTime.parse(json['establishment_date'])
          : null,
      certifications: json['certifications'],
      insurance: json['insurance'],
      languages: json['languages'],
      is_active: json['is_active'] == 1,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => GarageImage.fromJson(imageJson))
          .toList(), // Assurez-vous que cette liste est toujours fournie
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'id': id,
      // 'user_id': userId,
      'name': name,
      'siret': siret,
      'siren': siren,
      'nif': nif,
      'bio': bio,
      'stat': stat,
      'code_postal': codePostal,
      'latitude': latitude,
      'longitude': longitude,
      'ville': ville,
      'address': address,
      'phone': phone,
      'email': email,
      'opening_hours': openingHours,
      'close_hours': closeHours,
      'technician': technician,
      'responsible_name': responsibleName,
      'speciality': speciality,
      'pays': pays,
      'establishment_date': establishment_date?.toIso8601String(),
      'certifications': certifications,
      'insurance': insurance,
      'languages': languages,
      'is_active': is_active ? 1 : 0,
      'user': user?.toJson(),
      'images': images.map((image) => image.toJson()).toList(),
    };
  }
}





// class Garage {
//   final String name;
//   final String responsibleName;
//   final String technician;
//   final String pays;
//   final String ville;
//   final String codePostal;
//   final String address;
//   final String languages;
//   final String phone;
//   final String email;
//   final String siret;
//   final String siren;
//   final String nif;
//   final String stat;
//   final String speciality;
//   final String bio;
//   final String certifications;
//   final String insurance;
//   final String openingHours;
//   final String closeHours;
//   final bool isActive;
//   final List<GarageImage> images;

//   Garage({
//     required this.name,
//     required this.responsibleName,
//     required this.technician,
//     required this.pays,
//     required this.ville,
//     required this.codePostal,
//     required this.address,
//     required this.languages,
//     required this.phone,
//     required this.email,
//     required this.siret,
//     required this.siren,
//     required this.nif,
//     required this.stat,
//     required this.speciality,
//     required this.bio,
//     required this.certifications,
//     required this.insurance,
//     required this.openingHours,
//     required this.closeHours,
//     required this.isActive,
//     required this.images,
//   });

//   // Conversion d'un Garage en JSON pour l'envoi via HTTP
//   Map<String, dynamic> toJson() {
//     return {
//       'name': name,
//       'responsibleName': responsibleName,
//       'technician': technician,
//       'pays': pays,
//       'ville': ville,
//       'codePostal': codePostal,
//       'address': address,
//       'languages': languages,
//       'phone': phone,
//       'email': email,
//       'siret': siret,
//       'siren': siren,
//       'nif': nif,
//       'stat': stat,
//       'speciality': speciality,
//       'bio': bio,
//       'certifications': certifications,
//       'insurance': insurance,
//       'openingHours': openingHours,
//       'closeHours': closeHours,
//       'isActive': isActive,
//       'images': images
//           .map((image) => image.toJson())
//           .toList(), // Envoi de la liste des URLs des images
//     };
//   }
// }
