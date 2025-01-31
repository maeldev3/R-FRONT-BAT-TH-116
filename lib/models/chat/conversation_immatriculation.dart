// import 'package:automoto/models/conversation.dart';
// import 'package:flutter/foundation.dart';

// class ConversationImmatriculation {
//   final int id;
//   final List<Participant> participantsPlate;
//   final LastMessage? lastMessagePlate;

//   ConversationImmatriculation({
//     required this.id,
//     required this.participantsPlate,
//     this.lastMessagePlate,
//   });

//   factory ConversationImmatriculation.fromJson(Map<String, dynamic> json) {
//     return ConversationImmatriculation(
//       id: json['id'],
//       participantsPlate: (json['participants_plate'] as List)
//           .map((participant) => Participant.fromJson(participant))
//           .toList(),
//       lastMessagePlate: json['last_message_plate'] != null
//           ? LastMessage.fromJson(json['last_message_plate'])
//           : null,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'participants_plate':
//           participantsPlate.map((participant) => participant.toJson()).toList(),
//       'last_message_plate': lastMessagePlate?.toJson(),
//     };
//   }
// }

class ConversationImmatriculation {
  final int id;
  final List<ParticipantPlate> participantsPlate;
  final LastMessagePlate? lastMessagePlate;

  ConversationImmatriculation({
    required this.id,
    required this.participantsPlate,
    this.lastMessagePlate,
  });

  factory ConversationImmatriculation.fromJson(Map<String, dynamic> json) {
    return ConversationImmatriculation(
      id: json['id'],
      participantsPlate: (json['participants_plate'] as List)
          .map((item) => ParticipantPlate.fromJson(item))
          .toList(),
      lastMessagePlate: json['last_message_plate'] != null
          ? LastMessagePlate.fromJson(json['last_message_plate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'participants_plate': participantsPlate.map((p) => p.toJson()).toList(),
      'last_message_plate': lastMessagePlate?.toJson(),
    };
  }
}

class ParticipantPlate {
  final int id;
  final int conversationId;
  final int vehiculeId;
  final Vehicule vehicule;

  ParticipantPlate({
    required this.id,
    required this.conversationId,
    required this.vehiculeId,
    required this.vehicule,
  });

  factory ParticipantPlate.fromJson(Map<String, dynamic> json) {
    return ParticipantPlate(
      id: json['id'],
      conversationId: json['conversation_id'],
      vehiculeId: json['vehicule_id'],
      vehicule: Vehicule.fromJson(json['vehicule']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'vehicule_id': vehiculeId,
      'vehicule': vehicule.toJson(),
    };
  }
}

class Vehicule {
  final int id;
  final String immatriculation;

  Vehicule({
    required this.id,
    required this.immatriculation,
  });

  factory Vehicule.fromJson(Map<String, dynamic> json) {
    return Vehicule(
      id: json['id'],
      immatriculation: json['immatriculation'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'immatriculation': immatriculation,
    };
  }
}

class LastMessagePlate {
  final int id;
  final int conversationId;
  final String content;
  final DateTime createdAt;

  LastMessagePlate({
    required this.id,
    required this.conversationId,
    required this.content,
    required this.createdAt,
  });

  factory LastMessagePlate.fromJson(Map<String, dynamic> json) {
    return LastMessagePlate(
      id: json['id'],
      conversationId: json['conversation_id'],
      content: json['content'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'content': content,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
