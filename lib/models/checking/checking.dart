// import 'dart:io';

// class Checking {
//   int? id;
//   String? status;
//   String? color;
//   String? observation;
//   int? categoryId;
//   int? inspectionId;
//   int? parentId;
//   List<File> mediaFiles;

//   // Liste des valeurs possibles pour 'status' et 'color'
//   static const List<String> statusOptions = [
//     'OK',
//     'Attention',
//     'require immediate attention'
//   ];
//   static const List<String> colorOptions = ['green', 'yellow', 'red'];

//   Checking({
//     this.id,
//     this.status,
//     this.color,
//     this.observation,
//     this.categoryId,
//     this.inspectionId,
//     this.parentId,
//     List<File>? mediaFiles, // Paramètre optionnel
//   }) : mediaFiles = mediaFiles ?? [];

//   // Méthode pour créer une instance de Checking à partir d'une map JSON
//   factory Checking.fromJson(Map<String, dynamic> json) {
//     return Checking(
//       // status: json['status'] as String?,
//       color: json['color'] as String?,
//       parentId: json['parentId'] as int?,
//       observation: json['observation'] as String?,
//       categoryId: json['category_id'] as int?,
//       inspectionId: json['inspection_id'] as int?,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'color': color,
//       'observation': observation,
//       'category_id': categoryId,
//       'inspection_id': inspectionId,
//       'file': mediaFiles
//     };
//   }

//   // Méthode pour ajouter des fichiers médias
//   void addMediaFile(File file) {
//     mediaFiles.add(file);
//     print('Ajout de fichier: ${file.path}');
//   }

//   // Méthode pour supprimer un fichier média
//   void removeMediaFile(File file) {
//     mediaFiles?.remove(file);
//   }

//   String get mediaType =>
//       mediaFiles?.first.path.endsWith('.mp4') == true ? 'video' : 'image';
// }

// import 'dart:io';
// import 'package:automoto/models/category/category.dart';

// class Checking {
//   int? id;
//   String? status;
//   String? color;
//   String? observation;
//   int? categoryId;
//   int? inspectionId;
//   int? parentId;
//   List<File> mediaFiles;
//   Category? category; // Nouvelle propriété pour inclure la catégorie

//   // Liste des valeurs possibles pour 'status' et 'color'
//   static const List<String> statusOptions = [
//     'OK',
//     'Attention',
//     'require immediate attention'
//   ];
//   static const List<String> colorOptions = ['green', 'yellow', 'red'];

//   Checking({
//     this.id,
//     this.status,
//     this.color,
//     this.observation,
//     this.categoryId,
//     this.inspectionId,
//     this.parentId,
//     this.category,
//     List<File>? mediaFiles, // Paramètre optionnel
//   }) : mediaFiles = mediaFiles ?? [];

//   // Méthode pour créer une instance de Checking à partir d'une map JSON
//   factory Checking.fromJson(Map<String, dynamic> json) {
//     return Checking(
//       id: json['id'] as int?,
//       status: json['status'] as String?,
//       color: json['color'] as String?,
//       observation: json['observation'] as String?,
//       categoryId: json['category_id'] as int?,
//       inspectionId: json['inspection_id'] as int?,
//       parentId: json['parentId'] as int?,
//       category:
//           json['category'] != null ? Category.fromJson(json['category']) : null,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'status': status,
//       'color': color,
//       'observation': observation,
//       'category_id': categoryId,
//       'inspection_id': inspectionId,
//       'parent_id': parentId,
//       'category': category != null ? category!.toJson() : null,
//       'file': mediaFiles,
//     };
//   }

//   // Méthode pour ajouter des fichiers médias
//   void addMediaFile(File file) {
//     mediaFiles.add(file);
//     print('Ajout de fichier: ${file.path}');
//   }

//   // Méthode pour supprimer un fichier média
//   void removeMediaFile(File file) {
//     mediaFiles.remove(file);
//   }

//   String get mediaType =>
//       mediaFiles.isNotEmpty && mediaFiles.first.path.endsWith('.mp4')
//           ? 'video'
//           : 'image';
// }

import 'dart:io';
import 'package:automoto/models/category/category.dart';

class Checking {
  int? id;
  String? status;
  String? color;
  String? observation;
  int? categoryId;
  int? inspectionId;
  int? parentId;
  List<File> mediaFiles;
  Category? category;
  double? price;

  static const List<String> statusOptions = [
    'OK',
    'Attention',
    'require immediate attention'
  ];
  static const List<String> colorOptions = ['green', 'yellow', 'red'];

  Checking({
    this.id,
    this.status,
    this.color,
    this.observation,
    this.categoryId,
    this.inspectionId,
    this.parentId,
    this.category,
    this.price,
    List<File>? mediaFiles,
  }) : mediaFiles = mediaFiles ?? [];

  factory Checking.fromJson(Map<String, dynamic> json) {
    return Checking(
      id: json['id'] as int?,
      status: json['status'] as String?,
      color: json['color'] as String?,
      observation: json['observation'] as String?,
      categoryId: json['category_id'] as int?,
      inspectionId: json['inspection_id'] as int?,
      parentId: json['parentId'] as int?,
      price: json['price'] as double?,

      category:
          json['category'] != null ? Category.fromJson(json['category']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status,
      'color': color,
      'observation': observation,
      'category_id': categoryId,
      'inspection_id': inspectionId,
      'parent_id': parentId,
      'category': category != null ? category!.toJson() : null,
      'price': price ?? 0,
      'file': mediaFiles,
    };
  }

  void addMediaFile(File file) {
    mediaFiles.add(file);
    print('Ajout de fichier: ${file.path}');
  }

  void removeMediaFile(File file) {
    mediaFiles.remove(file);
  }

  String get mediaType =>
      mediaFiles.isNotEmpty && mediaFiles.first.path.endsWith('.mp4')
          ? 'video'
          : 'image';
}
