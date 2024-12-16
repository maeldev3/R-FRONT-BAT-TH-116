// class Equipement {
//   final int? id; // Utilisé pour le champ `id` de la table
//   final String? name; // Utilisé pour le champ `name` de la table
//   final String? description; // Utilisé pour le champ `description` de la table

//   Equipement({
//     this.id,
//     this.name,
//     this.description,
//   });

//   // Méthode pour créer un objet Equipement à partir d'une Map (par exemple, d'une réponse d'API)
//   factory Equipement.fromJson(Map<String, dynamic> json) {
//     return Equipement(
//       id: json['id'] as int?,
//       name: json['name'] as String?,
//       description: json['description'] as String?,
//     );
//   }

//   // Méthode pour convertir un objet Equipement en Map
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'description': description,
//     };
//   }
// }

// class Equipement {
//   int? id;
//   String? nom;
//   String? description;
//   int countVehicle;
//   int countAnnonce;
//   int? parentId;
//   DateTime? createdAt;
//   DateTime? updatedAt;

//   // Constructeur
//   Equipement({
//     this.id,
//     this.nom,
//     this.description,
//     this.countVehicle = 0,
//     this.countAnnonce = 0,
//     this.parentId,
//     this.createdAt,
//     this.updatedAt,
//   });

//   // Convertir un objet Equipement en Map pour l'envoyer dans la base de données
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'nom': nom,
//       'description': description,
//       'count_vehicle': countVehicle,
//       'count_annonce': countAnnonce,
//       'parent_id': parentId,
//       'created_at': createdAt?.toIso8601String(),
//       'updated_at': updatedAt?.toIso8601String(),
//     };
//   }

//   // Créer un objet Equipement à partir d'un Map de la base de données
//   factory Equipement.fromMap(Map<String, dynamic> map) {
//     return Equipement(
//       id: map['id'],
//       nom: map['nom'],
//       description: map['description'],
//       countVehicle: map['count_vehicle'],
//       countAnnonce: map['count_annonce'],
//       parentId: map['parent_id'],
//       createdAt:
//           map['created_at'] != null ? DateTime.parse(map['created_at']) : null,
//       updatedAt:
//           map['updated_at'] != null ? DateTime.parse(map['updated_at']) : null,
//     );
//   }

//   // Convertir l'objet en JSON pour l'envoyer via une API
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'nom': nom,
//       'description': description,
//       'count_vehicle': countVehicle,
//       'count_annonce': countAnnonce,
//       'parent_id': parentId,
//       'created_at': createdAt?.toIso8601String(),
//       'updated_at': updatedAt?.toIso8601String(),
//     };
//   }

//   // Créer un objet Equipement à partir d'un JSON
//   factory Equipement.fromJson(Map<String, dynamic> json) {
//     return Equipement(
//       id: json['id'],
//       nom: json['nom'],
//       description: json['description'],
//       countVehicle: json['count_vehicle'],
//       countAnnonce: json['count_annonce'],
//       parentId: json['parent_id'],
//       createdAt: json['created_at'] != null
//           ? DateTime.parse(json['created_at'])
//           : null,
//       updatedAt: json['updated_at'] != null
//           ? DateTime.parse(json['updated_at'])
//           : null,
//     );
//   }

//     @override
//   String toString() {
//     return 'Equipement { '
//         'id: $id, '
//         'nom: $nom, '
//         'description: $description, '
//         'countVehicle: $countVehicle, '
//         'countAnnonce: $countAnnonce, '
//         'parentId: $parentId, '
//         'createdAt: ${createdAt?.toIso8601String()}, '
//         'updatedAt: ${updatedAt?.toIso8601String()} '
//         '}';
//   }
// }

class Equipement {
  int? id;
  String? nom;
  String? description;
  int countVehicle;
  int countAnnonce;
  int? parentId;
  DateTime? createdAt;
  DateTime? updatedAt;

  // Constructeur
  Equipement({
    this.id,
    this.nom,
    this.description,
    this.countVehicle = 0,
    this.countAnnonce = 0,
    this.parentId,
    this.createdAt,
    this.updatedAt,
  });

  // Convertir un objet Equipement en Map pour l'envoyer dans la base de données
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
      'count_vehicle': countVehicle,
      'count_annonce': countAnnonce,
      'parent_id': parentId,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Créer un objet Equipement à partir d'un Map de la base de données
  factory Equipement.fromMap(Map<String, dynamic> map) {
    return Equipement(
      id: map['id'],
      nom: map['nom'],
      description: map['description'],
      countVehicle: map['count_vehicle'],
      countAnnonce: map['count_annonce'],
      parentId: map['parent_id'],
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
      'description': description,
      'count_vehicle': countVehicle,
      'count_annonce': countAnnonce,
      'parent_id': parentId,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Créer un objet Equipement à partir d'un JSON
  factory Equipement.fromJson(Map<String, dynamic> json) {
    return Equipement(
      id: json['id'],
      nom: json['nom'],
      description: json['description'],
      countVehicle: json['count_vehicle'],
      countAnnonce: json['count_annonce'],
      parentId: json['parent_id'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  // Convertir l'objet en chaîne lisible
  @override
  String toString() {
    return 'Equipement { '
        'id: $id, '
        'nom: $nom, '
        'description: $description, '
        'countVehicle: $countVehicle, '
        'countAnnonce: $countAnnonce, '
        'parentId: $parentId, '
        'createdAt: ${createdAt?.toIso8601String()}, '
        'updatedAt: ${updatedAt?.toIso8601String()} '
        '}';
  }
}
