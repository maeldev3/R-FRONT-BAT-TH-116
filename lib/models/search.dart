import 'dart:convert';

class Search {
  final int id;
  final int userId;
  final String name;
  final Criteria criteria;
  final dynamic criteriaAnnonce;
  final DateTime createdAt;
  final DateTime updatedAt;

  Search({
    required this.id,
    required this.userId,
    required this.name,
    required this.criteria,
    this.criteriaAnnonce,
    required this.createdAt,
    required this.updatedAt,
  });

  // From JSON
  factory Search.fromJson(Map<String, dynamic> json) {
    return Search(
      id: json['id'],
      userId: json['user_id'],
      name: json['name'],
      criteria: Criteria.fromJson(json['criteria']),
      criteriaAnnonce: json['criteria_annonce'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'criteria': criteria.toJson(),
      'criteria_annonce': criteriaAnnonce,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}

class Criteria {
  final List<String> annee;
  final List<String> critAir;
  final List<String> sellerie;
  final List<String> puissance;
  final List<String> kilometrage;
  final List<String> emissionCo2;
  final List<String> etatVehicule;
  final List<String> typeVehicule;
  final List<String> typeCarburant;
  final List<String> nombreDePlace;
  final List<String> nombreDePorte;
  final List<String> boiteDeVitesse;
  final List<String> couleurExterieur;
  final List<String> couleurInterieur;
  final List<String> puissanceFiscale;

  Criteria({
    required this.annee,
    required this.critAir,
    required this.sellerie,
    required this.puissance,
    required this.kilometrage,
    required this.emissionCo2,
    required this.etatVehicule,
    required this.typeVehicule,
    required this.typeCarburant,
    required this.nombreDePlace,
    required this.nombreDePorte,
    required this.boiteDeVitesse,
    required this.couleurExterieur,
    required this.couleurInterieur,
    required this.puissanceFiscale,
  });

  // From JSON
  factory Criteria.fromJson(Map<String, dynamic> json) {
    return Criteria(
      annee: List<String>.from(json['annee']),
      critAir: List<String>.from(json['crit_air']),
      sellerie: List<String>.from(json['sellerie']),
      puissance: List<String>.from(json['puissance']),
      kilometrage: List<String>.from(json['kilometrage']),
      emissionCo2: List<String>.from(json['emission_c02']),
      etatVehicule: List<String>.from(json['etat_vehicule']),
      typeVehicule: List<String>.from(json['type_vehicule']),
      typeCarburant: List<String>.from(json['type_carburant']),
      nombreDePlace: List<String>.from(json['nombre_de_place']),
      nombreDePorte: List<String>.from(json['nombre_de_porte']),
      boiteDeVitesse: List<String>.from(json['boite_de_vitesse']),
      couleurExterieur: List<String>.from(json['couleur_exterieur']),
      couleurInterieur: List<String>.from(json['couleur_interieur']),
      puissanceFiscale: List<String>.from(json['puissance_fiscale']),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'annee': annee,
      'crit_air': critAir,
      'sellerie': sellerie,
      'puissance': puissance,
      'kilometrage': kilometrage,
      'emission_c02': emissionCo2,
      'etat_vehicule': etatVehicule,
      'type_vehicule': typeVehicule,
      'type_carburant': typeCarburant,
      'nombre_de_place': nombreDePlace,
      'nombre_de_porte': nombreDePorte,
      'boite_de_vitesse': boiteDeVitesse,
      'couleur_exterieur': couleurExterieur,
      'couleur_interieur': couleurInterieur,
      'puissance_fiscale': puissanceFiscale,
    };
  }
}
