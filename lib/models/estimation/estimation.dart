class Estimation {
  final int id; // Doit être obligatoire
  final String? comments;
  double? prix;

  Estimation({
    required this.id, // Rendre id obligatoire
    this.comments,
    this.prix,
  });

  // Méthode pour créer une instance de Estimation à partir d'une map JSON
  factory Estimation.fromJson(Map<String, dynamic> json) {
    return Estimation(
      id: json['id'] as int, // Assurez-vous que l'id est récupéré
      comments: json['comments'] as String?,
      prix: (json['prix'] != null)
          ? double.tryParse(json['prix'].toString())
          : 0.0,
    );
  }

  // Méthode pour convertir une instance de Estimation en map JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id, // Inclure l'id dans la conversion
      'name': comments,
      'prix': prix,
    };
  }
}

// class Estimation {
//   final int? id;
//   final int? inspectionId;
//   final int? categoryId;
//   final double prix;
//   final String? comments;

//   Estimation({
//     this.id,
//     this.inspectionId,
//     this.categoryId,
//     required this.prix,
//     this.comments,
//   });

//   // Conversion vers un Map pour l'insertion dans la base de données
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'inspection_id': inspectionId,
//       'category_id': categoryId,
//       'prix': prix,
//       'comments': comments,
//     };
//   }

//   // Création depuis un Map pour la récupération de la base de données
//   factory Estimation.fromMap(Map<String, dynamic> map) {
//     return Estimation(
//       id: map['id'],
//       inspectionId: map['inspection_id'],
//       categoryId: map['category_id'],
//       prix: map['prix'],
//       comments: map['comments'],
//     );
//   }
// }
