// import 'package:automoto/models/client/client_model.dart';
// import 'package:automoto/models/images/images_model.dart';
// import 'package:automoto/models/user_model.dart';

// class Garage {
//   final int? id;
//   // final int? userId;
//   final String? name;
//   final String? siret;
//   final String? siren;
//   final String? nif;
//   final String? bio;
//   final String? stat;
//   final String? codePostal;
//   final double? latitude;
//   final double? longitude;
//   final String? ville;
//   final String? address;
//   final String? phone;
//   final String? email;
//   final String? openingHours;
//   final String? closeHours;
//   final String? technician;
//   final String? responsibleName;
//   final String? speciality;
//   final String? pays;
//   final String? establishment_date;
//   final String? certifications;
//   final String? insurance;
//   final String? languages;
//   final bool is_active; //

//   final List<GarageImage> images;
//   Client? client;
//   User? user;
//   Garage({
//     this.id,
//     // this.userId,
//     this.name,
//     this.siret,
//     this.siren,
//     this.nif,
//     this.bio,
//     this.stat,
//     this.codePostal,
//     this.latitude,
//     this.longitude,
//     this.ville,
//     this.address,
//     this.phone,
//     this.email,
//     this.openingHours,
//     this.closeHours,
//     this.technician,
//     this.responsibleName,
//     this.speciality,
//     this.pays,
//     this.establishment_date,
//     this.certifications,
//     this.insurance,
//     this.languages,
//     required this.is_active,
//     this.user,
//     required this.images,
//     this.client,
//   });

//   Map<String, dynamic> toJson() {
//     return {
//       // 'id': id,
//       // 'user_id': userId,
//       'name': name,
//       'siret': siret,
//       'siren': siren,
//       'nif': nif,
//       'bio': bio,
//       'stat': stat,
//       'code_postal': codePostal,
//       'latitude': latitude,
//       'longitude': longitude,
//       'ville': ville,
//       'address': address,
//       'phone': phone,
//       'email': email,
//       'opening_hours': openingHours,
//       'close_hours': closeHours,
//       'technician': technician,
//       'responsible_name': responsibleName,
//       'speciality': speciality,
//       'pays': pays,
//       'establishment_date': establishment_date,
//       'certifications': certifications,
//       'insurance': insurance,
//       'languages': languages,
//       'is_active': is_active ? 1 : 0,
//       // 'user': user?.toJson(),
//       'images': images.map((image) => image.toJson()).toList(),
//     };
//   }

//   factory Garage.fromJson(Map<String, dynamic> json) {
//     // Vérifiez si 'images' est présent et non null
//     var imageList = json['images'] as List? ?? [];
//     List<GarageImage> imagesList =
//         imageList.map((i) => GarageImage.fromJson(i)).toList();

//     return Garage(
//       id: json['id'],
//       name: json['name'],
//       siret: json['siret'],
//       siren: json['siren'],
//       nif: json['nif'],
//       bio: json['bio'],
//       stat: json['stat'],
//       codePostal: json['code_postal'],
//       latitude: json['latitude'] != null
//           ? double.parse(json['latitude'].toString())
//           : null,
//       longitude: json['longitude'] != null
//           ? double.parse(json['longitude'].toString())
//           : null,
//       ville: json['ville'] as String?,
//       address: json['address'],
//       phone: json['phone'],
//       email: json['email'],
//       openingHours: json['opening_hours'],
//       closeHours: json['close_hours'],
//       technician: json['technician'],
//       responsibleName: json['responsible_name'],
//       speciality: json['speciality'],
//       pays: json['pays'],
//       establishment_date: json['establishment_date'],
//       certifications: json['certifications'],
//       insurance: json['insurance'],
//       languages: json['languages'],
//       is_active: json['is_active'] == 1,
//       images: imagesList,
//       client: json['client'] != null ? Client.fromJson(json['client']) : null,
//       user: json['user'] != null ? User.fromJson(json['user']) : null,
//     );
//   }

//   @override
//   String toString() {
//     return 'Garage(id: $id, name: $name, siret: $siret, siren: $siren, nif: $nif, bio: $bio, stat: $stat, codePostal: $codePostal, latitude: $latitude, longitude: $longitude, ville: $ville, address: $address, phone: $phone, email: $email, openingHours: $openingHours, closeHours: $closeHours, technician: $technician, responsibleName: $responsibleName, speciality: $speciality, pays: $pays, establishment_date: $establishment_date, certifications: $certifications, insurance: $insurance, languages: $languages, is_active: $is_active, images: $images)';
//   }
// }

// import 'package:automoto/models/client/client_model.dart';
// import 'package:automoto/models/commune.dart';
// import 'package:automoto/models/departement.dart';
// import 'package:automoto/models/feature.dart';
// import 'package:automoto/models/images/images_model.dart';
// import 'package:automoto/models/region.dart';
// import 'package:automoto/models/user_model.dart';

// class Garage {
//   final int? id;
//   final String? name;
//   final String? siret;
//   final String? siren;
//   final String? nif;
//   final String? bio;
//   final String? stat;
//   final String? codePostal;
//   final double? latitude;
//   final double? longitude;
//   final String? ville;
//   final String? address;
//   final String? phone;
//   final String? email;
//   final String? openingHours;
//   final String? closeHours;
//   final String? technician;
//   final String? responsibleName;
//   final String? speciality;
//   // final int? type_vehicule_id;
//   final List<int>? type_vehicule_id;
//   final String? pays;
//   final String? establishment_date;
//   final String? certifications;
//   final String? insurance;
//   final String? languages;
//   final double? distance;
//   final double? totalTarif;
//   final Region? region;
//   final Departement? department;
//   final Commune? municipality;
//   // final Feature? features;
//   List<String>? features;
//   List<String>? featuresmapMada;
//   final Map<String, dynamic>? properties;
//   final Map<String, dynamic>? geometry;
//   final int? regionId;
//   final int? municipalId;
//   final int? departmentId;
//   final int? cityId;
//   final int countAnnonce;
//   final bool is_active;

//   final List<GarageImage> images;
//   Client? client;
//   User? user;
//   final String? regionMada;
//   final String? departementMada;
//   final String? communeMada;
//   final String? quartierMada;
//   Garage({
//     this.id,
//     this.name,
//     this.siret,
//     this.siren,
//     this.nif,
//     this.bio,
//     this.stat,
//     this.codePostal,
//     this.latitude,
//     this.longitude,
//     this.ville,
//     this.address,
//     this.phone,
//     this.email,
//     this.openingHours,
//     this.closeHours,
//     this.technician,
//     this.responsibleName,
//     this.speciality,
//     this.type_vehicule_id,
//     this.pays,
//     this.establishment_date,
//     this.certifications,
//     this.insurance,
//     this.languages,
//     this.region,
//     this.department,
//     this.municipality,
//     this.features,
//     this.featuresmapMada,
//     this.properties,
//     this.geometry,
//     this.regionId,
//     this.municipalId,
//     this.departmentId,
//     this.cityId,
//     this.countAnnonce = 0,
//     this.is_active = true,
//     this.user,
//     required this.images,
//     this.client,
//     this.regionMada,
//     this.departementMada,
//     this.communeMada,
//     this.quartierMada,
//     this.distance,
//     this.totalTarif,
//   });

//   Map<String, dynamic> toJson() {
//     return {
//       // 'id': id,
//       'name': name,
//       'siret': siret,
//       'siren': siren,
//       'nif': nif,
//       'bio': bio,
//       'stat': stat,
//       'code_postal': codePostal,
//       'latitude': latitude,
//       'longitude': longitude,
//       'ville': ville,
//       'address': address,
//       'phone': phone,
//       'email': email,
//       'opening_hours': openingHours,
//       'close_hours': closeHours,
//       'technician': technician,
//       'responsible_name': responsibleName,
//       'speciality': speciality,
//       'type_vehicule_id': type_vehicule_id,
//       'pays': pays,
//       'establishment_date': establishment_date,
//       'certifications': certifications,
//       'insurance': insurance,
//       'languages': languages,
//       'region': region?.toCustomJson(),
//       'department': department?.toCustomJson(),
//       'municipality': municipality?.toCustomJson(),
//       // 'features': features?.toCustomJson(),
//       'features': features,
//       'featuresmapMada': featuresmapMada,
//       'count_annonce': countAnnonce,
//       'is_active': is_active ? 1 : 0,
//       'images': images.map((image) => image.toJson()).toList(),
//       'regionMada': regionMada,
//       'departementMada': departementMada,
//       'communeMada': communeMada,
//       'quartierMada': quartierMada
//     };
//   }

//   factory Garage.fromJson(Map<String, dynamic> json) {
//     return Garage(
//       id: json['id'],
//       name: json['name'],
//       siret: json['siret'],
//       siren: json['siren'],
//       distance: json['distance'],
//       totalTarif: json['totalTarif'],
//       nif: json['nif'],
//       bio: json['bio'],
//       stat: json['stat'],
//       codePostal: json['code_postal'],
//       latitude: json['latitude'] != null
//           ? double.parse(json['latitude'].toString())
//           : null,
//       longitude: json['longitude'] != null
//           ? double.parse(json['longitude'].toString())
//           : null,
//       ville: json['ville'],
//       address: json['address'],
//       phone: json['phone'],
//       email: json['email'],
//       openingHours: json['opening_hours'],
//       closeHours: json['close_hours'],
//       technician: json['technician'],
//       responsibleName: json['responsible_name'],
//       speciality: json['speciality'],
//       type_vehicule_id: json['type_vehicule_id'],
//       pays: json['pays'],
//       establishment_date: json['establishment_date'],
//       certifications: json['certifications'],
//       insurance: json['insurance'],
//       languages: json['languages'],
//       regionMada: json['regionMada'],
//       departementMada: json['departementMada'],
//       communeMada: json['communeMada'],
//       quartierMada: json['quartierMada'],

//       // region: json['region'] != null ? Region.fromJson(json['region']) : null,
//       // department: json['department'] != null
//       //     ? Departement.fromJson(json['department'])
//       //     : null,
//       // municipality: json['municipality'] != null
//       //     ? Commune.fromJson(json['municipality'])
//       //     : null,

//       region: json['region'] is Map<String, dynamic>
//           ? Region.fromJson(json['region'])
//           : null,
//       department: json['department'] is Map<String, dynamic>
//           ? Departement.fromJson(json['region'])
//           : null,
//       municipality: json['municipality'] is Map<String, dynamic>
//           ? Commune.fromJson(json['municipality'])
//           : null,

//       features:
//           json['features'] != null ? List<String>.from(json['features']) : null,
//       featuresmapMada: json['featuresmapMada'] != null
//           ? List<String>.from(json['featuresmapMada'])
//           : null,
//       properties: json['properties'],
//       geometry: json['geometry'],
//       regionId: json['region_id'],
//       municipalId: json['municipal_id'],
//       departmentId: json['department_id'],
//       cityId: json['city_id'],
//       countAnnonce: json['count_annonce'] ?? 0,
//       is_active: json['is_active'] == 1,
//       images: (json['images'] as List? ?? [])
//           .map((image) => GarageImage.fromJson(image))
//           .toList(),
//       client: json['client'] != null ? Client.fromJson(json['client']) : null,
//       user: json['user'] != null ? User.fromJson(json['user']) : null,
//     );
//   }

//   @override
//   String toString() {
//     return 'Garage(id: $id, name: $name, siret: $siret, siren: $siren, nif: $nif, bio: $bio, stat: $stat, codePostal: $codePostal, latitude: $latitude, longitude: $longitude, ville: $ville, address: $address, phone: $phone, email: $email, openingHours: $openingHours, closeHours: $closeHours, technician: $technician, responsibleName: $responsibleName, speciality: $speciality,type_vehicule_id: $type_vehicule_id , pays: $pays, establishmentDate: $establishment_date, certifications: $certifications, insurance: $insurance, languages: $languages, region: $region, department: $department, municipality: $municipality, features: $features, properties: $properties, geometry: $geometry, regionId: $regionId, municipalId: $municipalId, departmentId: $departmentId, cityId: $cityId, countAnnonce: $countAnnonce, isActive: $is_active, images: $images)';
//   }
// }

import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/commune.dart';
import 'package:automoto/models/departement.dart';
import 'package:automoto/models/feature.dart';
import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/models/region.dart';
import 'package:automoto/models/user_model.dart';

class Garage {
  final int? id;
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
  final List<int>? type_vehicule_id;
  final List<int>? brand_id;
  final List<int>? model_id;
  final List<int>? motif_id;
  final String? pays;
  final String? establishment_date;
  final String? certifications;
  final String? insurance;
  final String? languages;
  final double? distance;
  final double? totalTarif;
  final Region? region;
  final Departement? department;
  final Commune? municipality;
  List<String>? features;
  List<String>? featuresmapMada;
  final Map<String, dynamic>? properties;
  final Map<String, dynamic>? geometry;
  final int? regionId;
  final int? municipalId;
  final int? departmentId;
  final int? cityId;
  final int countAnnonce;
  final bool is_active;

  final List<GarageImage> images;
  Client? client;
  User? user;
  final String? regionMada;
  final String? departementMada;
  final String? communeMada;
  final String? quartierMada;

  Garage({
    this.id,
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
    this.type_vehicule_id,
    this.brand_id,
    this.model_id,
    this.motif_id,
    this.pays,
    this.establishment_date,
    this.certifications,
    this.insurance,
    this.languages,
    this.region,
    this.department,
    this.municipality,
    this.features,
    this.featuresmapMada,
    this.properties,
    this.geometry,
    this.regionId,
    this.municipalId,
    this.departmentId,
    this.cityId,
    this.countAnnonce = 0,
    this.is_active = true,
    this.user,
    required this.images,
    this.client,
    this.regionMada,
    this.departementMada,
    this.communeMada,
    this.quartierMada,
    this.distance,
    this.totalTarif,
  });

  /// **Conversion en JSON avec `type_vehicule_id` en format indexé**
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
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
      'region': region?.toCustomJson(),
      'department': department?.toCustomJson(),
      'municipality': municipality?.toCustomJson(),
      'features': features,
      'featuresmapMada': featuresmapMada,
      'count_annonce': countAnnonce,
      'is_active': is_active ? 1 : 0,
      'images': images.map((image) => image.toJson()).toList(),
      'regionMada': regionMada,
      'departementMada': departementMada,
      'communeMada': communeMada,
      'quartierMada': quartierMada,
    };

    // Vérification et conversion des listes `type_vehicule_id` et `brand_id`
    if (type_vehicule_id != null) {
      for (int i = 0; i < type_vehicule_id!.length; i++) {
        data['type_vehicule_id[$i]'] = type_vehicule_id![i];
      }
    }

    if (brand_id != null) {
      for (int i = 0; i < brand_id!.length; i++) {
        data['brand_id[$i]'] = brand_id![i];
      }
    }

    if (model_id != null) {
      for (int i = 0; i < model_id!.length; i++) {
        data['model_id[$i]'] = model_id![i];
      }
    }

    if (motif_id != null) {
      for (int i = 0; i < motif_id!.length; i++) {
        data['motif_id[$i]'] = motif_id![i];
      }
    }

    return data;
  }

  /// **Création d'un objet `Garage` à partir d'un JSON**
  factory Garage.fromJson(Map<String, dynamic> json) {
    return Garage(
      id: json['id'],
      name: json['name'],
      siret: json['siret'],
      siren: json['siren'],
      distance: json['distance'],
      totalTarif: json['totalTarif'],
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
      ville: json['ville'],
      address: json['address'],
      phone: json['phone'],
      email: json['email'],
      openingHours: json['opening_hours'],
      closeHours: json['close_hours'],
      technician: json['technician'],
      responsibleName: json['responsible_name'],
      speciality: json['speciality'],
      type_vehicule_id: json['type_vehicule_id'] != null
          ? List<int>.from(json['type_vehicule_id'])
          : null,
      brand_id:
          json['brand_id'] != null ? List<int>.from(json['brand_id']) : null,
      model_id:
          json['model_id'] != null ? List<int>.from(json['model_id']) : null,
      motif_id:
          json['motif_id'] != null ? List<int>.from(json['motif_id']) : null,
      pays: json['pays'],
      establishment_date: json['establishment_date'],
      certifications: json['certifications'],
      insurance: json['insurance'],
      languages: json['languages'],
      regionMada: json['regionMada'],
      departementMada: json['departementMada'],
      communeMada: json['communeMada'],
      quartierMada: json['quartierMada'],
      region: json['region'] is Map<String, dynamic>
          ? Region.fromJson(json['region'])
          : null,
      department: json['department'] is Map<String, dynamic>
          ? Departement.fromJson(json['department'])
          : null,
      municipality: json['municipality'] is Map<String, dynamic>
          ? Commune.fromJson(json['municipality'])
          : null,
      features:
          json['features'] != null ? List<String>.from(json['features']) : null,
      featuresmapMada: json['featuresmapMada'] != null
          ? List<String>.from(json['featuresmapMada'])
          : null,
      properties: json['properties'],
      geometry: json['geometry'],
      regionId: json['region_id'],
      municipalId: json['municipal_id'],
      departmentId: json['department_id'],
      cityId: json['city_id'],
      countAnnonce: json['count_annonce'] ?? 0,
      is_active: json['is_active'] == 1,
      images: (json['images'] as List? ?? [])
          .map((image) => GarageImage.fromJson(image))
          .toList(),
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }
}
