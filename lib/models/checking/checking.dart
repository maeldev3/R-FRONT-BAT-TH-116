import 'dart:io';

class Checking {
  String? status;
  String? color;
  int? categoryId;
  int? inspectionId;
  List<File>? mediaFiles;

  // Liste des valeurs possibles pour 'status' et 'color'
  static const List<String> statusOptions = [
    'OK',
    'Attention',
    'require immediate attention'
  ];
  static const List<String> colorOptions = ['green', 'yellow', 'red', 'black'];

  Checking({
    this.status,
    this.color,
    this.categoryId,
    this.inspectionId,
    this.mediaFiles, // Initialiser avec des fichiers médias si nécessaire
  });

  // Méthode pour créer une instance de Checking à partir d'une map JSON
  factory Checking.fromJson(Map<String, dynamic> json) {
    return Checking(
      status: json['status'] as String?,
      color: json['color'] as String?,
      categoryId: json['category_id'] as int?,
      inspectionId: json['inspection_id'] as int?,
    );
  }

  // Méthode pour convertir une instance de Checking en map JSON
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'color': color,
      'category_id': categoryId,
      'inspection_id': inspectionId,
      // Les fichiers ne sont pas inclus dans le JSON
    };
  }

  // Méthode pour ajouter des fichiers médias
  void addMediaFile(File file) {
    mediaFiles ??= []; // Initialiser la liste si elle est vide
    mediaFiles!.add(file);
  }

  // Méthode pour supprimer un fichier média
  void removeMediaFile(File file) {
    mediaFiles?.remove(file);
  }
}
