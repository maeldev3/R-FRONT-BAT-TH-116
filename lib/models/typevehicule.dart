// class TypeVehicule {
//   int? id;
//   String? name;
//   bool isFavorite;
//   int countAnnonce;
//   int countPopulate;
//   int viewsCount;
//   int countVehicle;
//   DateTime? createdAt;
//   DateTime? updatedAt;

//   // Constructeur
//   TypeVehicule({
//     this.id,
//     this.name,
//     this.isFavorite = false,
//     this.countAnnonce = 0,
//     this.countPopulate = 0,
//     this.viewsCount = 0,
//     this.countVehicle = 0,
//     this.createdAt,
//     this.updatedAt,
//   });

//   // Convertir un objet TypeVehicule en map pour envoyer vers la base de données
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'name': name,
//       'is_favorite': isFavorite ? 1 : 0,
//       'count_annonce': countAnnonce,
//       'count_populate': countPopulate,
//       'views_count': viewsCount,
//       'count_vehicle': countVehicle,
//       'created_at': createdAt?.toIso8601String(),
//       'updated_at': updatedAt?.toIso8601String(),
//     };
//   }

//   // Créer un objet TypeVehicule à partir d'un map de la base de données
//   factory TypeVehicule.fromMap(Map<String, dynamic> map) {
//     return TypeVehicule(
//       id: map['id'],
//       name: map['name'],
//       isFavorite: map['is_favorite'] == 1,
//       countAnnonce: map['count_annonce'],
//       countPopulate: map['count_populate'],
//       viewsCount: map['views_count'],
//       countVehicle: map['count_vehicle'],
//       createdAt:
//           map['created_at'] != null ? DateTime.parse(map['created_at']) : null,
//       updatedAt:
//           map['updated_at'] != null ? DateTime.parse(map['updated_at']) : null,
//     );
//   }

//   // Convertir l'objet en JSON pour l'envoi via une API
//   Map<String, dynamic> toJson() {
//     return {
//       // 'id': id,
//       'name': name,
//       'is_favorite': isFavorite,
//       'count_annonce': countAnnonce,
//       'count_populate': countPopulate,
//       'views_count': viewsCount,
//       'count_vehicle': countVehicle,
//       'created_at': createdAt?.toIso8601String(),
//       'updated_at': updatedAt?.toIso8601String(),
//     };
//   }

//   // Créer un objet TypeVehicule à partir d'un JSON
//   factory TypeVehicule.fromJson(Map<String, dynamic> json) {
//     return TypeVehicule(
//       id: json['id'],
//       name: json['name'],
//       isFavorite: json['is_favorite'],
//       countAnnonce: json['count_annonce'],
//       countPopulate: json['count_populate'],
//       viewsCount: json['views_count'],
//       countVehicle: json['count_vehicle'],
//       createdAt: json['created_at'] != null
//           ? DateTime.parse(json['created_at'])
//           : null,
//       updatedAt: json['updated_at'] != null
//           ? DateTime.parse(json['updated_at'])
//           : null,
//     );
//   }
// }

class TypeVehicule {
  final int id;
  final String name;
  bool isSelected;

  TypeVehicule({
    required this.id,
    required this.name,
    this.isSelected = false, // Par défaut, non sélectionné
  });

  factory TypeVehicule.fromJson(Map<String, dynamic> json) {
    return TypeVehicule(
      id: json['id'] as int,
      name: json['name'] as String,
      isSelected: json['isSelected'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'isSelected': isSelected,
    };
  }
}
