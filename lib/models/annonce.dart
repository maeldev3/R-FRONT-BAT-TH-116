// import 'package:automoto/models/automoto.dart';
// import 'package:automoto/models/client/client_model.dart';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:automoto/models/vehicle.dart';

// class Annonce {
//   final int? id;
//   final String? title;
//   final String? description;
//   final String? type;
//   final String? transactionType;
//   final String? status;
//   final double? price;
//   final bool? isSold;
//   int? client_id;
//   int? automoto_id;
//   int? garage_id;
//   final String? exchangeItem;
//   final bool? isExchanged;
//   final bool? isDeposited;
//   final DateTime? datePublication;
//   final DateTime? dateExpiration;
//   final bool isActive;
//   String? imageUrl;
//   List<String>? additionalImages;
//   Client? client;
//   Vehicle? vehicle;
//   Garage? garage;
//   Automoto? automoto;

//   Annonce(
//       {required this.id,
//       required this.title,
//       required this.description,
//       required this.type,
//       required this.transactionType,
//       this.price,
//       this.client_id,
//       this.automoto_id,
//       this.garage_id,
//       this.isSold = false,
//       this.exchangeItem,
//       this.isExchanged = false,
//       this.isDeposited = false,
//       this.datePublication,
//       this.dateExpiration,
//       this.isActive = false,
//       this.imageUrl,
//       this.additionalImages,
//       this.client, // Initialisation du client
//       this.automoto,
//       this.garage,
//       this.status,
//       this.vehicle});

//   factory Annonce.fromJson(Map<String, dynamic> json) {
//     return Annonce(
//       id: json['id'] as int?,
//       title: json['title'] as String? ?? 'Titre non défini',
//       description: json['description'] as String? ?? 'Aucune description',
//       type: json['type'] as String? ?? 'Type inconnu',
//       transactionType: json['transaction_type'] as String? ?? 'Non spécifié',
//       status: json['status'] as String? ?? 'Non spécifié',
//       client_id: json['client_id'] as int?,
//       automoto_id: json['automoto_id'] as int?,
//       garage_id: json['garage_id'] as int?,
//       price: json['price'] != null
//           ? double.tryParse(json['price'].toString())
//           : null,
//       isSold:
//           (json['is_sold'] is bool) ? json['is_sold'] : (json['is_sold'] == 1),
//       exchangeItem: json['exchange_item'] as String? ?? '',
//       isExchanged: (json['is_exchanged'] is bool)
//           ? json['is_exchanged']
//           : (json['is_exchanged'] == 1),
//       isDeposited: (json['is_deposited'] is bool)
//           ? json['is_deposited']
//           : (json['is_deposited'] == 1),
//       datePublication: json['date_publication'] != null
//           ? DateTime.tryParse(json['date_publication'])
//           : null,
//       dateExpiration: json['date_expiration'] != null
//           ? DateTime.tryParse(json['date_expiration'])
//           : null,
//       isActive: (json['is_active'] is bool)
//           ? json['is_active']
//           : (json['is_active'] == 1),
//       client: json['client'] != null ? Client.fromJson(json['client']) : null,
//       vehicle:
//           json['vehicle'] != null ? Vehicle.fromJson(json['vehicle']) : null,
//       garage: json['garage'] != null ? Garage.fromJson(json['garage']) : null,
//       automoto:
//           json['automoto'] != null ? Automoto.fromJson(json['automoto']) : null,
//     );
//   }

//   // factory Annonce.fromJson(Map<String, dynamic> json) {
//   //   return Annonce(
//   //     id: json['id'] as int?,
//   //     title: json['title'] as String?,
//   //     description: json['description'] as String?,
//   //     type: json['type'] as String?,
//   //     transactionType: json['transaction_type'] as String?,
//   //     client_id: json['client_id'] as int?,
//   //     automoto_id: json['automoto_id'] as int?,
//   //     garage_id: json['garage_id'] as int?,
//   //     price: json['price'] != null
//   //         ? double.tryParse(json['price'].toString())
//   //         : null,
//   //     isSold:
//   //         (json['is_sold'] is bool) ? json['is_sold'] : (json['is_sold'] == 1),
//   //     exchangeItem: json['exchange_item'] as String?,
//   //     isExchanged: (json['is_exchanged'] is bool)
//   //         ? json['is_exchanged']
//   //         : (json['is_exchanged'] == 1),
//   //     isDeposited: (json['is_deposited'] is bool)
//   //         ? json['is_deposited']
//   //         : (json['is_deposited'] == 1),
//   //     datePublication: json['date_publication'] != null
//   //         ? DateTime.tryParse(json['date_publication'])
//   //         : null,
//   //     dateExpiration: json['date_expiration'] != null
//   //         ? DateTime.tryParse(json['date_expiration'])
//   //         : null,
//   //     isActive: (json['is_active'] is bool)
//   //         ? json['is_active']
//   //         : (json['is_active'] == 1),
//   //     client: json['client'] != null ? Client.fromJson(json['client']) : null,
//   //     vehicle:
//   //         json['vehicle'] != null ? Vehicle.fromJson(json['vehicle']) : null,
//   //     garage: json['garage'] != null ? Garage.fromJson(json['garage']) : null,
//   //     automoto:
//   //         json['automoto'] != null ? Automoto.fromJson(json['automoto']) : null,

//   //   );
//   // }

//   Map<String, dynamic> toJson() {
//     return {
//       'title': title,
//       'description': description,
//       'type': type,
//       // 'client_id': client_id,
//       'automoto_id': automoto_id,
//       // 'garage_id': garage_id,
//       'transaction_type': transactionType,
//       'price': price,
//       'is_sold': isSold,
//       'exchange_item': exchangeItem,
//       'is_exchanged': isExchanged,
//       'is_deposited': isDeposited,
//       'date_publication': datePublication?.toIso8601String(),
//       'date_expiration': dateExpiration?.toIso8601String(),
//       'is_active': isActive ? 1 : 0,
//     };
//   }

//   @override
//   String toString() {
//     return 'Annonce(title: $title, description: $description, price: $price,Garages: ${garage.toString()}, automoto: ${automoto.toString()}, client: ${client?.toString()})';
//   }
// }

import 'package:automoto/models/automoto.dart';
import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/vehicle.dart';

class Annonce {
  final int? id;
  final String? title;
  final String? description;
  final String? type;
  final String? transactionType;
  final String? status;
  final double? price;
  final bool? isSold;
  int? client_id;
  int? automoto_id;
  int? garage_id;
  final String? exchangeItem;
  final bool? isExchanged;
  final bool? isDeposited;
  final DateTime? datePublication;
  final DateTime? dateExpiration;
  final DateTime? createdAt; // Champ pour la date de création
  final DateTime? updatedAt; // Champ pour la date de mise à jour
  final bool isActive;
  String? imageUrl;
  List<String>? additionalImages;
  Client? client;
  Vehicle? vehicle;
  Garage? garage;
  Automoto? automoto;

  Annonce({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.transactionType,
    this.price,
    this.client_id,
    this.automoto_id,
    this.garage_id,
    this.isSold = false,
    this.exchangeItem,
    this.isExchanged = false,
    this.isDeposited = false,
    this.datePublication,
    this.dateExpiration,
    this.createdAt, // Initialisation dans le constructeur
    this.updatedAt, // Initialisation dans le constructeur
    this.isActive = false,
    this.imageUrl,
    this.additionalImages,
    this.client,
    this.automoto,
    this.garage,
    this.status,
    this.vehicle,
  });

  factory Annonce.fromJson(Map<String, dynamic> json) {
    return Annonce(
      id: json['id'] as int?,
      title: json['title'] as String? ?? 'Titre non défini',
      description: json['description'] as String? ?? 'Aucune description',
      type: json['type'] as String? ?? 'Type inconnu',
      transactionType: json['transaction_type'] as String? ?? 'Non spécifié',
      status: json['status'] as String? ?? 'Non spécifié',
      client_id: json['client_id'] as int?,
      automoto_id: json['automoto_id'] as int?,
      garage_id: json['garage_id'] as int?,
      price: json['price'] != null
          ? double.tryParse(json['price'].toString())
          : null,
      isSold:
          (json['is_sold'] is bool) ? json['is_sold'] : (json['is_sold'] == 1),
      exchangeItem: json['exchange_item'] as String? ?? '',
      isExchanged: (json['is_exchanged'] is bool)
          ? json['is_exchanged']
          : (json['is_exchanged'] == 1),
      isDeposited: (json['is_deposited'] is bool)
          ? json['is_deposited']
          : (json['is_deposited'] == 1),
      datePublication: json['date_publication'] != null
          ? DateTime.tryParse(json['date_publication'])
          : null,
      dateExpiration: json['date_expiration'] != null
          ? DateTime.tryParse(json['date_expiration'])
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'])
          : null,
      isActive: (json['is_active'] is bool)
          ? json['is_active']
          : (json['is_active'] == 1),
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
      vehicle:
          json['vehicle'] != null ? Vehicle.fromJson(json['vehicle']) : null,
      garage: json['garage'] != null ? Garage.fromJson(json['garage']) : null,
      automoto:
          json['automoto'] != null ? Automoto.fromJson(json['automoto']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'type': type,
      'automoto_id': automoto_id,
      'garage_id': garage_id,
      'transaction_type': transactionType,
      'price': price,
      'is_sold': isSold,
      'exchange_item': exchangeItem ?? "",
      'is_exchanged': isExchanged,
      'is_deposited': isDeposited,
      'date_publication': datePublication?.toIso8601String(),
      'date_expiration': dateExpiration?.toIso8601String(),
      // 'created_at': createdAt?.toIso8601String(), // Ajouté ici
      // 'updated_at': updatedAt?.toIso8601String(), // Ajouté ici
      'is_active': isActive ? 1 : 0,
    };
  }

  @override
  String toString() {
    return 'Annonce(title: $title, description: $description, price: $price, Garages: ${garage.toString()}, automoto: ${automoto.toString()}, client: ${client?.toString()}, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}
