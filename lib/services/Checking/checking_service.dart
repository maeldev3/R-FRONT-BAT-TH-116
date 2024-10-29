// import 'dart:convert';
// import 'dart:io';
// import 'package:automoto/config.dart';
// import 'package:automoto/models/checking/checking.dart';
// import 'package:http/http.dart' as http;
// import 'package:http_parser/http_parser.dart';

// class CheckingService {
//   final String apiUrl = AppConfig.baseUrl;

//   //Service pour lister les chacking par inspection
//   Future<List<Checking>> fetchAllCheckingByInspectioId(int inspectionId) async {
//     try {
//       final response = await http
//           .get(Uri.parse('$apiUrl/checking/inspection/$inspectionId'));
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         List<dynamic> jsonResponse = json.decode(response.body);

//         if (jsonResponse.isEmpty) {
//           return [];
//         }

//         return jsonResponse
//             .map((checking) => Checking.fromJson(checking))
//             .toList();
//       } else {
//         throw Exception("Failed to load checking: ${response.statusCode}");
//       }
//     } catch (e) {
//       throw Exception("Error fetching checking: $e");
//     }
//   }
// }

import 'dart:convert';
import 'package:automoto/config.dart';
import 'package:automoto/models/category/checkingCategory.dart';
import 'package:http/http.dart' as http;
import 'package:automoto/models/checking/checking.dart';

class CheckingService {
  final String apiUrl = AppConfig.baseUrl;

  // Future<List<Checking>> fetchAllCheckingByInspectionId(
  //     int inspectionId) async {
  //   try {
  //     final response = await http
  //         .get(Uri.parse('$apiUrl/checking/inspection/$inspectionId'));
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       List<dynamic> jsonResponse = json.decode(response.body);
  //       print("RESPONSE===$jsonResponse");

  //       if (jsonResponse.isEmpty) {
  //         return [];
  //       }

  //       return jsonResponse
  //           .map((checking) => Checking.fromJson(checking))
  //           .toList();
  //     } else {
  //       throw Exception("Failed to load checkings: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     throw Exception("Error fetching checkings: $e");
  //   }
  // }

  // Future<List<CheckingCategory>> fetchAllCheckingByInspectionId(
  //     int inspectionId) async {
  //   try {
  //     final response = await http
  //         .get(Uri.parse('$apiUrl/checking/inspection/$inspectionId'));

  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       List<dynamic> jsonResponse = json.decode(response.body);

  //       if (jsonResponse.isEmpty) {
  //         return [];
  //       }

  //       return jsonResponse
  //           .map((category) => CheckingCategory.fromJson(category))
  //           .toList();
  //     } else {
  //       throw Exception("Failed to load checking: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     throw Exception("Error fetching checking: $e");
  //   }
  // }

  Future<List<CheckingCategory>> fetchAllCheckingByInspectionId(
      int inspectionId) async {
    try {
      final response = await http
          .get(Uri.parse('$apiUrl/checking/inspection/$inspectionId'));

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        return jsonResponse
            .map((entry) => CheckingCategory.fromJson(entry))
            .toList();
      } else {
        throw Exception("Failed to load checkings: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching checkings: $e");
    }
  }
}
