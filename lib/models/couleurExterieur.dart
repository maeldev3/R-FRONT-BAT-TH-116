class CouleurExterieur {
  int? id;
  String? name;
  String? code;
  int countVehicle;
  int countAnnonce;
  DateTime? createdAt;
  DateTime? updatedAt;

  // Constructeur
  CouleurExterieur({
    this.id,
    this.name,
    this.code,
    this.countVehicle = 0,
    this.countAnnonce = 0,
    this.createdAt,
    this.updatedAt,
  });

  // Convertir un objet CouleurExterieur en map pour l'envoyer dans la base de données
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'count_vehicle': countVehicle,
      'count_annonce': countAnnonce,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Créer un objet CouleurExterieur à partir d'un map de la base de données
  factory CouleurExterieur.fromMap(Map<String, dynamic> map) {
    return CouleurExterieur(
      id: map['id'],
      name: map['name'],
      code: map['code'],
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
      'name': name,
      'code': code,
      'count_vehicle': countVehicle,
      'count_annonce': countAnnonce,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Créer un objet CouleurExterieur à partir d'un JSON
  factory CouleurExterieur.fromJson(Map<String, dynamic> json) {
    return CouleurExterieur(
      id: json['id'],
      name: json['name'],
      code: json['code'],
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
