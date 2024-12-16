class CritAir {
  int? id;
  String? label;
  int countVehicle;
  int countAnnonce;
  DateTime? createdAt;
  DateTime? updatedAt;

  // Constructeur
  CritAir({
    this.id,
    this.label,
    this.countVehicle = 0,
    this.countAnnonce = 0,
    this.createdAt,
    this.updatedAt,
  });

  // Convertir un objet CritAir en map pour envoyer vers la base de données
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'label': label,
      'count_vehicle': countVehicle,
      'count_annonce': countAnnonce,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Créer un objet CritAir à partir d'un map de la base de données
  factory CritAir.fromMap(Map<String, dynamic> map) {
    return CritAir(
      id: map['id'],
      label: map['label'],
      countVehicle: map['count_vehicle'],
      countAnnonce: map['count_annonce'],
      createdAt:
          map['created_at'] != null ? DateTime.parse(map['created_at']) : null,
      updatedAt:
          map['updated_at'] != null ? DateTime.parse(map['updated_at']) : null,
    );
  }

  // Convertir l'objet en JSON pour l'envoi via une API
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'count_vehicle': countVehicle,
      'count_annonce': countAnnonce,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Créer un objet CritAir à partir d'un JSON
  factory CritAir.fromJson(Map<String, dynamic> json) {
    return CritAir(
      id: json['id'],
      label: json['label'],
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
