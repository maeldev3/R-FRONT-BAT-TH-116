// import 'package:automoto/models/client/client_model.dart';

// class Vehicle {
//   final int? id;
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
//   final int? modelId;
//   // final int? brandId;

//   Vehicle({
//     this.id,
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
//     required this.images,
//     this.client,
//     this.modelId,
//     // this.brandId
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
//       'model_id': modelId,
//       // 'brand_id': brandId,
//       //'image_url': imageUrl, // Image principale
//       'images': images
//           .map((image) => image.toJson())
//           .toList(), // Convertir en liste d'URL
//     };
//   }

//   factory Vehicle.fromJson(Map<String, dynamic> json) {
//     return Vehicle(
//       id: json['id'], // Ajoutez cette ligne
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
//       images: (json['images'] as List<dynamic>? ?? [])
//           .map((imageJson) => VehicleImage.fromJson(imageJson))
//           .toList(),
//       client: json['client'] != null ? Client.fromJson(json['client']) : null,
//       modelId: json['model_id'],
//       // brandId: json['brand_id']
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

//   // Méthode toJson pour convertir l'image en JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'url': url,
//     };
//   }
// }

// import 'package:automoto/models/client/client_model.dart';

// class Vehicle {
//   final int? id;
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
//   final String? imageUrl; // Main image URL
//   final List<VehicleImage> images; // List of additional images
//   final Client? client; // Client information
//   final int? modelId; // Model ID

//   // New fields added to the Vehicle class
//   final String? typePort; // Type of vehicle port
//   final String? viteAutomatique; // Automatic speed
//   final String? reference; // Reference
//   final String? couleur; // Color
//   final int? nombreDePlace; // Number of seats
//   final String? puissanceFiscale; // Fiscal power
//   final String? carrosserie; // Body type
//   final String? transmission; // Type of transmission
//   final String? couleurInterieur; // Interior color
//   final String? nombreDePorte; // Number of doors
// final String? emissionCO2; // CO2 emissions
// final DateTime? dateAchat; // Purchase date
// final String? garantie; // Warranty details
// final String? equipements; // Equipment/features
//   final String? typeCarburant; // Fuel type
//   final String? notes; // Additional notes

//   Vehicle({
//     this.id,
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
//     required this.images,
//     this.client,
//     this.modelId,
//     // New fields
//     this.typePort,
//     this.viteAutomatique,
//     this.reference,
//     this.couleur,
//     this.nombreDePlace,
//     this.puissanceFiscale,
//     this.carrosserie,
//     this.transmission,
//     this.couleurInterieur,
//     this.nombreDePorte,
// this.emissionCO2,
// this.dateAchat,
// this.garantie,
// this.equipements,
//     this.typeCarburant,
//     this.notes,
//   });

//   // Method to convert to JSON
//   Map<String, dynamic> toJson() {
//     return {
//       // 'id': id,
//       'client_id': clientId,
//       'marque': marque,
//       'modele': modele,
//       'annee': annee,
//       'immatriculation': immatriculation,
//       'kilometrage': kilometrage,
//       'moteur': moteur,
//       'puissance': puissance,
//       'historique_services': historique_services,
//       'description': description,
//       'image_url': imageUrl, // Main image
//       'model_id': modelId,
//       'type_port': typePort,
//       'vite_automatique': viteAutomatique,
//       'reference': reference,
//       'couleur': couleur,
//       'nombre_de_place': nombreDePlace,
//       'puissance_fiscale': puissanceFiscale,
//       'carrosserie': carrosserie,
//       'transmission': transmission,
//       'couleur_interieur': couleurInterieur,
//       'nombre_de_porte': nombreDePorte,
// 'emission_co2': emissionCO2,
// 'date_achat': dateAchat?.toIso8601String(),
// 'garantie': garantie,
// 'equipements': equipements,
//       'type_carburant': typeCarburant,
//       'notes': notes,
//       'images': images
//           .map((image) => image.toJson())
//           .toList(), // Convert to list of URLs
//     };
//   }

//   factory Vehicle.fromJson(Map<String, dynamic> json) {
//     return Vehicle(
//       id: json['id'],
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
//       imageUrl: json['image_url'],
//       images: (json['images'] as List<dynamic>? ?? [])
//           .map((imageJson) => VehicleImage.fromJson(imageJson))
//           .toList(),
//       client: json['client'] != null ? Client.fromJson(json['client']) : null,
//       modelId: json['model_id'],
//       // New fields
//       typePort: json['type_port'],
//       viteAutomatique: json['vite_automatique'],
//       reference: json['reference'],
//       couleur: json['couleur'],
//       nombreDePlace: json['nombre_de_place'],
//       puissanceFiscale: json['puissance_fiscale'],
//       carrosserie: json['carrosserie'],
//       transmission: json['transmission'],
//       couleurInterieur: json['couleur_interieur'],
//       nombreDePorte: json['nombre_de_porte'],
// emissionCO2: json['emission_co2'],
// dateAchat: json['date_achat'] != null
//     ? DateTime.parse(json['date_achat'])
//     : null,
// garantie: json['garantie'],
// equipements: json['equipements'],
//       typeCarburant: json['type_carburant'],
//       notes: json['notes'],
//     );
//   }
// }

// // Class to manage vehicle images
// class VehicleImage {
//   final String url;

//   VehicleImage({required this.url});

//   factory VehicleImage.fromJson(Map<String, dynamic> json) {
//     return VehicleImage(
//       url: json['url'],
//     );
//   }

//   // Method to convert image to JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'url': url,
//     };
//   }
// }

import 'package:automoto/models/client/client_model.dart';
import 'dart:convert'; // Assurez-vous d'importer ceci

class Vehicle {
  final int? id;
  final int? clientId;
  final String? marque;
  final String? modele;
  final String? annee;
  final String immatriculation;
  final String? kilometrage;
  final String? moteur;
  final String? boite_de_vitesse;
  final String? puissance;
  final String? consommation;
  final String? historique_services;
  final String? description;
  final String? imageUrl; // Image principale
  final List<VehicleImage> images; // Liste des images supplémentaires
  final Client? client; // Informations du client
  final int? modelId;
  // final int? brandId;
  final String? typeCarburant; // Fuel type
  final String? typePort; // Type of vehicle port
  final String? puissanceFiscale;
  final String? capacite_batterie;
  final String? intensite_batterie;
  final String? conso_batterie;
  final String? transmission;
  final int? nombreDePlace; // Number of seats
  final String? carrosserie;
  final String? couleur;
  final String? garantie; // Warranty details
  final String? emissionCO2; // CO2 emissions
  final String? dateAchat;
  final String? notes;
  final String? consommation;
  final String? assurance;
  final String? boite_de_vitesse;
  final double? capacite_batterie;

  final List<Map<String, dynamic>> equipements;
  final List<Map<String, dynamic>> security;
  Vehicle(
      {this.id,
      this.clientId,
      this.marque,
      this.modele,
      this.annee,
      required this.immatriculation,
      this.kilometrage,
      this.moteur,
      this.puissance,
      this.consommation,
      this.boite_de_vitesse,
      this.historique_services,
      this.description,
      this.imageUrl,
      required this.images,
      this.client,
      this.modelId,
      // this.brandId
      this.typeCarburant,
      this.puissanceFiscale,
      this.capacite_batterie,
      this.intensite_batterie,
      this.conso_batterie,
      this.transmission,
      this.nombreDePlace,
      this.carrosserie,
      this.couleur,
      this.garantie,
      // this.equipements,
      this.emissionCO2,
      this.dateAchat,
      this.notes,
      this.consommation,
      this.assurance,
      required this.equipements,
      this.capacite_batterie,
      required this.security,
      this.boite_de_vitesse,

      // this.serviceIds, // Ajout de l'attribut pour les services
      this.typePort});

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
      'consommation': consommation,
      'boite_de_vitesse': boite_de_vitesse,
      // 'historique_services': historique_services,
      // 'description': description,
      'model_id': modelId,
      'consommation': consommation,
      'assurance': assurance,
      // 'brand_id': brandId,
      //'image_url': imageUrl, // Image principale
      'images': images
          .map((image) => image.toJson())
          .toList(), // Convertir en liste d'URL
      'type_carburant': typeCarburant,
      'nombre_de_porte': typePort,
      'puissance_fiscale': puissanceFiscale,
      'capacite_batterie': capacite_batterie,
      'intensite_batterie': intensite_batterie,
      'conso_batterie': conso_batterie,
      'transmission': transmission,
      'nombre_de_place': nombreDePlace,
      'carrosserie': carrosserie,
      'couleur': couleur,
      'garantie': garantie,
      // 'emission_co2': emissionCO2,
      'date_achat': dateAchat,
      'boite_de_vitesse': boite_de_vitesse,
      // 'notes': notes,
      'capacite_batterie': capacite_batterie,
      'equipements': jsonEncode(equipements), // Ajouter ici
      'security': jsonEncode(security)
    };
  }

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'], // Ajoutez cette ligne
      clientId: json['client_id'],
      marque: json['marque'],
      modele: json['modele'],
      annee: json['annee'],
      immatriculation: json['immatriculation'],
      kilometrage: json['kilometrage'],
      moteur: json['moteur'],
      puissance: json['puissance'],
      consommation: json['consommation'],
      boite_de_vitesse: json['boite_de_vitesse'],
      historique_services: json['historique_services'],
      // description: json['description'],
      consommation: json['consommation'],
      imageUrl: json['image_url'], // Pour une image principale
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => VehicleImage.fromJson(imageJson))
          .toList(),
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
      modelId: json['model_id'],
      // brandId: json['brand_id']
      typeCarburant: json['type_carburant'],
      boite_de_vitesse: json['boite_de_vitesse'],
      typePort: json['type_port'],
      puissanceFiscale: json['puissance_fiscale'],
      capacite_batterie: json['capacite_batterie'],
      intensite_batterie: json['intensite_batterie'],
      conso_batterie: json['conso_batterie'],
      transmission: json['transmission'],
      nombreDePlace: json['nombre_de_place'],
      carrosserie: json['carrosserie'],
      couleur: json['couleur'],
      garantie: json['garantie'],
      // equipements: json['equipements'],
      emissionCO2: json['emission_co2'],
      dateAchat: json['date_achat'],
      assurance: json['assurance'],
      notes: json['notes'],
      capacite_batterie: json['capacite_batterie'],

      equipements: (json['equipements'] is String)
          ? List<Map<String, dynamic>>.from(
              jsonDecode(json['equipements']) // Décode la chaîne JSON
              )
          : (json['equipements'] as List<dynamic>? ?? [])
                  .map((e) => {
                        'id': e['id'],
                        'name': e['name'],
                      })
                  .toList() ??
              [],

      security: (json['security'] is String)
          ? List<Map<String, dynamic>>.from(
              jsonDecode(json['security']) // Décode la chaîne JSON
              )
          : (json['security'] as List<dynamic>? ?? [])
                  .map((e) => {
                        'id': e['id'],
                        'name': e['name'],
                      })
                  .toList() ??
              [],

      // dateAchat: json['date_achat'] != null
      //     ? DateTime.parse(json['date_achat'])
      //     : null,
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
