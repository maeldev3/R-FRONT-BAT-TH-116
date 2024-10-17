import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/models/user_model.dart';

class Garage {
  final int id;
  final int userId;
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
  final DateTime? establishmentDate;
  final String? certifications;
  final String? insurance;
  final String? languages;
  final bool? isActive;
  final User user;
  final List<ImageModel> images;

  Garage({
    required this.id,
    required this.userId,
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
    this.establishmentDate,
    this.certifications,
    this.insurance,
    this.languages,
    required this.isActive,
    required this.user,
    required this.images,
  });

  factory Garage.fromJson(Map<String, dynamic> json) {
    var imageList = json['images'] as List;
    List<ImageModel> imagesList =
        imageList.map((i) => ImageModel.fromJson(i)).toList();

    return Garage(
      id: json['id'],
      userId: json['user_id'],
      name: json['name'],
      siret: json['siret'],
      siren: json['siren'],
      nif: json['nif'],
      bio: json['bio'],
      stat: json['stat'],
      codePostal: json['code_postal'],
      latitude:
          json['latitude'] != null ? double.parse(json['latitude']) : null,
      longitude:
          json['longitude'] != null ? double.parse(json['longitude']) : null,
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
      establishmentDate: DateTime.parse(json['establishment_date']),
      certifications: json['certifications'],
      insurance: json['insurance'],
      languages: json['languages'],
      isActive: json['is_active'] == 1,
      user: User.fromJson(json['user']),
      images: imagesList,
    );
  }
}
