import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/models/user_model.dart';

class Garage {
  final int? id;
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
  final String? establishment_date;
  final String? certifications;
  final String? insurance;
  final String? languages;
  final bool is_active; // Modifié pour le rendre non nullable
  // final User? user; // User peut être nullable
  final List<GarageImage> images; // Cette propriété doit être requise
  Client? client;
  User? user;
  Garage({
    this.id,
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
    this.client,
  });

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
      'establishment_date': establishment_date,
      'certifications': certifications,
      'insurance': insurance,
      'languages': languages,
      'is_active': is_active ? 1 : 0,
      // 'user': user?.toJson(),
      'images': images.map((image) => image.toJson()).toList(),
    };
  }

  factory Garage.fromJson(Map<String, dynamic> json) {
    // Vérifiez si 'images' est présent et non null
    var imageList = json['images'] as List? ?? [];
    List<GarageImage> imagesList =
        imageList.map((i) => GarageImage.fromJson(i)).toList();

    return Garage(
      id: json['id'],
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
      establishment_date: json['establishment_date'],
      certifications: json['certifications'],
      insurance: json['insurance'],
      languages: json['languages'],
      is_active: json['is_active'] == 1,
      images: imagesList,
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  // factory Garage.fromJson(Map<String, dynamic> json) {
  //   var imageList = json['images'] as List;
  //   List<GarageImage> imagesList =
  //       imageList.map((i) => GarageImage.fromJson(i)).toList();

  //   return Garage(
  //     id: json['id'],
  //     // userId: json['user_id'],
  //     name: json['name'],
  //     siret: json['siret'],
  //     siren: json['siren'],
  //     nif: json['nif'],
  //     bio: json['bio'],
  //     stat: json['stat'],
  //     codePostal: json['code_postal'],
  //     latitude: json['latitude'] != null
  //         ? double.parse(json['latitude'].toString())
  //         : null,
  //     longitude: json['longitude'] != null
  //         ? double.parse(json['longitude'].toString())
  //         : null,
  //     ville: json['ville'] as String?,
  //     address: json['address'],
  //     phone: json['phone'],
  //     email: json['email'],
  //     openingHours: json['opening_hours'],
  //     closeHours: json['close_hours'],
  //     technician: json['technician'],
  //     responsibleName: json['responsible_name'],
  //     speciality: json['speciality'],
  //     pays: json['pays'],
  //     establishment_date: json['establishment_date'],
  //     certifications: json['certifications'],
  //     insurance: json['insurance'],
  //     languages: json['languages'],
  //     is_active: json['is_active'] == 1,
  //     // user: json['user'] != null ? User.fromJson(json['user']) : null,
  //     images: (json['images'] as List<dynamic>? ?? [])
  //         .map((imageJson) => GarageImage.fromJson(imageJson))
  //         .toList(),
  //   );
  // }

  @override
  String toString() {
    return 'Garage(id: $id, name: $name, siret: $siret, siren: $siren, nif: $nif, bio: $bio, stat: $stat, codePostal: $codePostal, latitude: $latitude, longitude: $longitude, ville: $ville, address: $address, phone: $phone, email: $email, openingHours: $openingHours, closeHours: $closeHours, technician: $technician, responsibleName: $responsibleName, speciality: $speciality, pays: $pays, establishment_date: $establishment_date, certifications: $certifications, insurance: $insurance, languages: $languages, is_active: $is_active, images: $images)';
  }
}
