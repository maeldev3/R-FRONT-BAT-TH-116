import 'dart:convert';

import 'package:automoto/models/imageInfo.dart';

class Automoto {
  final int? id;
  final int? clientId;
  final int? modelId;
  final String? marque;
  final String? modele;
  final String? annee;
  final String? immatriculation;
  final String? kilometrage;
  final String? moteur;
  final String? puissance;
  final String? historiqueServices;
  final String? description;
  final String? reference;
  final String? couleur;
  final int? nombreDePlace;
  final String? puissanceFiscale;
  final String? carrosserie;
  final String? transmission;
  final String? couleurInterieur;
  final String? nombreDePorte;
  final String? emissionCo2;
  final String? dateAchat;
  final String? garantie;
  final String? equipements;
  final String? security;
  final String? typeCarburant;
  final String? notes;
  final String? boite_de_vitesse;
  final bool? rechargeable;
  final String? capacite_batterie;
  final double? intensiteBatterie;
  final double? consoBatterie;
  final double? prixInclusBatterie;
  final String? sellerie;
  final double? primeConversion;
  final int? critAir;
  final String? optionIncluse;
  final String? consommation;
  final String? assurance;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<ImageInfo> images;

  Automoto({
    this.id,
    this.clientId,
    this.modelId,
    this.marque,
    this.modele,
    this.annee,
    this.immatriculation,
    this.kilometrage,
    this.moteur,
    this.puissance,
    this.historiqueServices,
    this.description,
    this.reference,
    this.couleur,
    this.nombreDePlace,
    this.puissanceFiscale,
    this.carrosserie,
    this.transmission,
    this.couleurInterieur,
    this.nombreDePorte,
    this.emissionCo2,
    this.dateAchat,
    this.garantie,
    this.equipements,
    this.security,
    this.typeCarburant,
    this.notes,
    this.boite_de_vitesse,
    this.rechargeable,
    this.capacite_batterie,
    this.intensiteBatterie,
    this.consoBatterie,
    this.prixInclusBatterie,
    this.sellerie,
    this.primeConversion,
    this.critAir,
    this.optionIncluse,
    this.consommation,
    this.assurance,
    this.createdAt,
    this.updatedAt,
    required this.images,
  });

  // Méthode pour convertir l'objet Automoto en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'client_id': clientId,
      'model_id': modelId,
      'marque': marque,
      'modele': modele,
      'annee': annee,
      'immatriculation': immatriculation,
      'kilometrage': kilometrage,
      'moteur': moteur,
      'puissance': puissance,
      'historique_services': historiqueServices,
      'description': description,
      'reference': reference,
      'couleur': couleur,
      'nombre_de_place': nombreDePlace,
      'puissance_fiscale': puissanceFiscale,
      'carrosserie': carrosserie,
      'transmission': transmission,
      'couleur_interieur': couleurInterieur,
      'nombre_de_porte': nombreDePorte,
      'emission_co2': emissionCo2,
      'date_achat': dateAchat,
      'garantie': garantie,
      'equipements': equipements,
      'security': security,
      'type_carburant': typeCarburant,
      'notes': notes,
      'boite_de_vitesse': boite_de_vitesse,
      'rechargeable': rechargeable,
      'capacite_batterie': capacite_batterie,
      'intensite_batterie': intensiteBatterie,
      'conso_batterie': consoBatterie,
      'prix_inclus_batterie': prixInclusBatterie,
      'sellerie': sellerie,
      'prime_conversion': primeConversion,
      'crit_air': critAir,
      'option_incluse': optionIncluse,
      'consommation': consommation,
      'assurance': assurance,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Méthode pour créer un objet Automoto à partir du JSON
  factory Automoto.fromJson(Map<String, dynamic> json) {
    return Automoto(
      id: json['id'],
      clientId: json['client_id'],
      modelId: json['model_id'],
      marque: json['marque'],
      modele: json['modele'],
      annee: json['annee'],
      immatriculation: json['immatriculation'],
      kilometrage: json['kilometrage'],
      moteur: json['moteur'],
      puissance: json['puissance'],
      historiqueServices: json['historique_services'],
      description: json['description'],
      reference: json['reference'],
      couleur: json['couleur'],
      nombreDePlace: json['nombre_de_place'],
      puissanceFiscale: json['puissance_fiscale'],
      carrosserie: json['carrosserie'],
      transmission: json['transmission'],
      couleurInterieur: json['couleur_interieur'],
      nombreDePorte: json['nombre_de_porte'],
      emissionCo2: json['emission_co2'],
      dateAchat: json['date_achat'],
      garantie: json['garantie'],
      equipements: json['equipements'],
      security: json['security'],
      typeCarburant: json['type_carburant'],
      notes: json['notes'],
      boite_de_vitesse: json['boite_de_vitesse'],
      capacite_batterie: json['capacite_batterie'],
      rechargeable: json['rechargeable'] == 1, // Convertir 1 ou 0 en booléen
      // // Safely convert the field to a double, if the value is not null
      // capaciteBatterie:
      //     json['capacite_batterie'] != null ? json['capacite_batterie'] : null,
      // intensiteBatterie: json['intensite_batterie'] != null
      //     ? json['intensite_batterie']
      //     : null,
      // consoBatterie:
      //     json['conso_batterie'] != null ? json['conso_batterie'] : null,
      // prixInclusBatterie: json['prix_inclus_batterie'] != null
      //     ? json['prix_inclus_batterie'].toDouble()
      //     : null,
      // primeConversion:
      //     json['prime_conversion'] != null ? json['prime_conversion'] : null,

      critAir: json['crit_air'],
      optionIncluse: json['option_incluse'],
      consommation: json['consommation'],
      assurance: json['assurance'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      images: (json['images'] as List<dynamic>? ?? [])
          .map((imageJson) => ImageInfo.fromJson(imageJson))
          .toList(),
    );
  }

  @override
  String toString() {
    return 'Automoto(id: $id, marque: $marque, modele: $modele, annee: $annee, immatriculation: $immatriculation, kilometrage: $kilometrage, moteur: $moteur, puissance: $puissance, couleur: $couleur, nombreDePlace: $nombreDePlace, boiteDeVitesse: $boite_de_vitesse, rechargeable: $rechargeable, capaciteBatterie: $capacite_batterie, intensiteBatterie: $intensiteBatterie, consoBatterie: $consoBatterie, prixInclusBatterie: $prixInclusBatterie, critAir: $critAir, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}
