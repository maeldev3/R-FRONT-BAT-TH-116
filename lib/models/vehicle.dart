// class Vehicle {
//   final int? clientId;
//   final String? marque;
//   final String? modele;
//   final String? annee;
//   final String immatriculation;
//   final String? kilometrage;
//   final String? moteur;
//   final String? puissance;
//   final String? historique_services;
//   final String? description;
//   final String? imageUrl; // Image principale
//   final List<VehicleImage> images; // Liste des images supplémentaires
//   final Client? client; // Informations du client

//   Vehicle({
//     this.clientId,
//     this.marque,
//     this.modele,
//     this.annee,
//     required this.immatriculation,
//     this.kilometrage,
//     this.moteur,
//     this.puissance,
//     this.historique_services,
//     this.description,
//     this.imageUrl,
//     required this.images, // Assurez-vous que les images sont fournies
//     this.client,
//   });

//   // Méthode toJson
//   Map<String, dynamic> toJson() {
//     return {
//       'marque': marque,
//       'modele': modele,
//       'annee': annee,
//       'immatriculation': immatriculation,
//       'kilometrage': kilometrage,
//       'moteur': moteur,
//       'puissance': puissance,
//       'historique_services': historique_services,
//       'description': description,
//       'imageUrl': imageUrl,
//       'images':
//           images, // Assurez-vous que c'est une liste d'URL ou des chemins d'images
//     };
//   }

//   factory Vehicle.fromJson(Map<String, dynamic> json) {
//     return Vehicle(
//       clientId: json['client_id'],
//       marque: json['marque'],
//       modele: json['modele'],
//       annee: json['annee'],
//       immatriculation: json['immatriculation'],
//       kilometrage: json['kilometrage'],
//       moteur: json['moteur'],
//       puissance: json['puissance'],
//       historique_services: json['historique_services'],
//       description: json['description'],
//       imageUrl: json['image_url'], // Pour une image principale
//       images: (json['images'] as List<dynamic>?)
//               ?.map((imageJson) => VehicleImage.fromJson(imageJson))
//               .toList() ??
//           [], // Convertir les images
//       client: json['client'] != null
//           ? Client.fromJson(json['client'])
//           : null, // Convertir les infos du client
//     );
//   }
// }

// // Classe pour gérer les images des véhicules
// class VehicleImage {
//   final String url;

//   VehicleImage({required this.url});

//   factory VehicleImage.fromJson(Map<String, dynamic> json) {
//     return VehicleImage(
//       url: json['url'],
//     );
//   }
// }

// // Classe pour gérer les informations du client
// class Client {
//   final String? name;
//   final String? firstName;
//   final String? address;
//   final String? ville;
//   final String? phone;

//   Client({
//     this.name,
//     this.firstName,
//     this.address,
//     this.ville,
//     this.phone,
//   });

//   factory Client.fromJson(Map<String, dynamic> json) {
//     return Client(
//       name: json['name'],
//       firstName: json['first_name'],
//       address: json['address'],
//       ville: json['ville'],
//       phone: json['phone'],
//     );
//   }
// }

class Vehicle {
  final int? clientId;
  final String? marque;
  final String? modele;
  final String? annee;
  final String immatriculation;
  final String? kilometrage;
  final String? moteur;
  final String? puissance;
  final String? historique_services;
  final String? description;
  final String? imageUrl; // Image principale
  final List<VehicleImage> images; // Liste des images supplémentaires
  final Client? client; // Informations du client

  Vehicle({
    this.clientId,
    this.marque,
    this.modele,
    this.annee,
    required this.immatriculation,
    this.kilometrage,
    this.moteur,
    this.puissance,
    this.historique_services,
    this.description,
    this.imageUrl,
    required this.images,
    this.client,
  });

  // Méthode toJson
  Map<String, dynamic> toJson() {
    return {
      'marque': marque,
      'modele': modele,
      'annee': annee,
      'immatriculation': immatriculation,
      'kilometrage': kilometrage,
      'moteur': moteur,
      'puissance': puissance,
      'historique_services': historique_services,
      'description': description,
      //'image_url': imageUrl, // Image principale
      'images': images
          .map((image) => image.toJson())
          .toList(), // Convertir en liste d'URL
    };
  }

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      clientId: json['client_id'],
      marque: json['marque'],
      modele: json['modele'],
      annee: json['annee'],
      immatriculation: json['immatriculation'],
      kilometrage: json['kilometrage'],
      moteur: json['moteur'],
      puissance: json['puissance'],
      historique_services: json['historique_services'],
      description: json['description'],
      imageUrl: json['image_url'], // Pour une image principale
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => VehicleImage.fromJson(imageJson))
          .toList(),
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
    );
  }
}

// Classe pour gérer les images des véhicules
class VehicleImage {
  final String url;

  VehicleImage({required this.url});

  factory VehicleImage.fromJson(Map<String, dynamic> json) {
    return VehicleImage(
      url: json['url'],
    );
  }

  // Méthode toJson pour convertir l'image en JSON
  Map<String, dynamic> toJson() {
    return {
      'url': url,
    };
  }
}

// Classe pour gérer les informations du client
class Client {
  final String? name;
  final String? firstName;
  final String? address;
  final String? ville;
  final String? phone;

  Client({
    this.name,
    this.firstName,
    this.address,
    this.ville,
    this.phone,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      name: json['name'],
      firstName: json['first_name'],
      address: json['address'],
      ville: json['ville'],
      phone: json['phone'],
    );
  }
}
