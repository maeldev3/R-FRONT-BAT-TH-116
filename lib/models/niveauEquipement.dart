class NiveauEquipement {
  int? id;
  String? nom;
  int countVehicle;
  int countAnnonce;
  DateTime? createdAt;
  DateTime? updatedAt;

  // Constructeur
  NiveauEquipement({
    this.id,
    this.nom,
    this.countVehicle = 0,
    this.countAnnonce = 0,
    this.createdAt,
    this.updatedAt,
  });

  // Convertir un objet NiveauEquipement en Map pour l'envoyer dans la base de données
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'count_vehicle': countVehicle,
      'count_annonce': countAnnonce,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Créer un objet NiveauEquipement à partir d'un Map de la base de données
  factory NiveauEquipement.fromMap(Map<String, dynamic> map) {
    return NiveauEquipement(
      id: map['id'],
      nom: map['nom'],
      countVehicle: map['count_vehicle'],
      countAnnonce: map['count_annonce'],
      createdAt:
          map['created_at'] != null ? DateTime.parse(map['created_at']) : null,
      updatedAt:
          map['updated_at'] != null ? DateTime.parse(map['updated_at']) : null,
    );
  }

  // Convertir l'objet en JSON pour l'envoyer via une API
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'count_vehicle': countVehicle,
      'count_annonce': countAnnonce,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Créer un objet NiveauEquipement à partir d'un JSON
  factory NiveauEquipement.fromJson(Map<String, dynamic> json) {
    return NiveauEquipement(
      id: json['id'],
      nom: json['nom'],
      countVehicle: json['count_vehicle'],
      countAnnonce: json['count_annonce'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }
}
