import 'package:automoto/models/category/category.dart';
import 'package:automoto/models/category/parentCategory.dart';
import 'package:automoto/models/checking/checking.dart';

// class CheckingCategory {
//   final Category parentCategory;
//   final List<Checking> checkings;

//   CheckingCategory({
//     required this.parentCategory,
//     required this.checkings,
//   });

//   factory CheckingCategory.fromJson(Map<String, dynamic> json) {
//     List<Checking> checkingsList = [];

//     // Si 'checkings' est une liste
//     if (json['checkings'] is List) {
//       checkingsList = (json['checkings'] as List)
//           .map((checking) => Checking.fromJson(checking))
//           .toList();
//     }
//     // Si 'checkings' est un objet/dictionnaire
//     else if (json['checkings'] is Map) {
//       checkingsList = (json['checkings'] as Map<String, dynamic>)
//           .values
//           .map((checking) => Checking.fromJson(checking))
//           .toList();
//     }

//     return CheckingCategory(
//       parentCategory: Category.fromJson(json['parent_category']),
//       checkings: checkingsList,
//     );
//   }
// }

class CheckingCategory {
  final ParentCategory parentCategory;
  final List<Checking> checkings;

  CheckingCategory({required this.parentCategory, required this.checkings});

  factory CheckingCategory.fromJson(Map<String, dynamic> json) {
    final parentCategory = ParentCategory.fromJson(json['parent_category']);
    final checkingsList = <Checking>[];

    // Vérifie si 'checkings' est une liste ou un dictionnaire
    if (json['checkings'] is List) {
      checkingsList.addAll(
        (json['checkings'] as List).map((e) => Checking.fromJson(e)),
      );
    } else if (json['checkings'] is Map) {
      checkingsList.addAll(
        (json['checkings'] as Map).values.map((e) => Checking.fromJson(e)),
      );
    }

    return CheckingCategory(
      parentCategory: parentCategory,
      checkings: checkingsList,
    );
  }
}
