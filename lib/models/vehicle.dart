import 'package:automoto/models/client/client_model.dart';
import 'dart:convert'; // Assurez-vous d'importer ceci

class Vehicule {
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
  final String? assurance;
  final String? status;
  final String? nombre_de_porte;
  final List<Map<String, dynamic>> equipements;
  final List<Map<String, dynamic>> security;
  Vehicule(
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
      this.status,
      // this.equipements,
      this.emissionCO2,
      this.dateAchat,
      this.notes,
      this.assurance,
      this.nombre_de_porte,
      required this.equipements,
      required this.security,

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
      'nombre_de_porte': nombre_de_porte,
      // 'historique_services': historique_services,
      // 'description': description,
      'model_id': modelId,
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
      'status': status,
      'nombre_de_porte': nombre_de_porte,
      // 'emission_co2': emissionCO2,
      'date_achat': dateAchat,
      // 'notes': notes,
      'equipements': jsonEncode(equipements), // Ajouter ici
      'security': jsonEncode(security)
    };
  }

  factory Vehicule.fromJson(Map<String, dynamic> json) {
    return Vehicule(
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
      status: json['status'],
      // description: json['description'],
      imageUrl: json['image_url'], // Pour une image principale
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => VehicleImage.fromJson(imageJson))
          .toList(),
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
      modelId: json['model_id'],
      // brandId: json['brand_id']
      typeCarburant: json['type_carburant'],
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

  // Méthode toString
  @override
  String toString() {
    return 'Vehicle(id: $id, clientId: $clientId, marque: $marque, modele: $modele, annee: $annee, immatriculation: $immatriculation, kilometrage: $kilometrage, moteur: $moteur, boite_de_vitesse: $boite_de_vitesse, puissance: $puissance, consommation: $consommation, historique_services: $historique_services, description: $description, imageUrl: $imageUrl, images: $images, client: $client, modelId: $modelId, typeCarburant: $typeCarburant, typePort: $typePort, puissanceFiscale: $puissanceFiscale, capacite_batterie: $capacite_batterie, intensite_batterie: $intensite_batterie, conso_batterie: $conso_batterie, transmission: $transmission, nombreDePlace: $nombreDePlace, carrosserie: $carrosserie, couleur: $couleur, garantie: $garantie, emissionCO2: $emissionCO2, dateAchat: $dateAchat, notes: $notes, assurance: $assurance, status: $status, equipements: $equipements, security: $security)';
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
