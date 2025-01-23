import 'package:intl/intl.dart';

class Message {
  final int? id;
  final int? conversationId;
  final int? senderId;
  final int? receiverId; // Receveur peut être null
  final String? content;
  final String? attachment;
  final String? type; // 'text', 'image', 'video', 'file', 'audio'
  final bool? isRead;
  final String? createdAt;
  final String? updatedAt;
  final String? immatriculation;
  Message(
      {this.id,
      this.conversationId,
      this.senderId,
      this.receiverId,
      this.content,
      this.attachment,
      this.type,
      this.isRead,
      this.createdAt,
      this.updatedAt,
      this.immatriculation});

  // Fonction de conversion depuis le JSON
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
        id: json['id'],
        conversationId: json['conversation_id'],
        senderId: json['sender_id'],
        receiverId: json['receiver_id'],
        content: json['content'],
        attachment: json['attachment'],
        type: json['type'],
        isRead: json['is_read'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        immatriculation: json['immatriculation']);
  }

  // Fonction de conversion en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'sender_id': senderId,
      'receiver_id': receiverId,
      'content': content,
      'attachment': attachment,
      'type': type,
      'is_read': isRead,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'immatriculation': 'immatriculation'
    };
  }

  // Implémentation de toString
  @override
  String toString() {
    return 'immatriculation :$immatriculation Message{id: $id, conversationId: $conversationId, senderId: $senderId, receiverId: $receiverId, content: $content, attachment: $attachment, type: $type, isRead: $isRead, createdAt: $createdAt, updatedAt: $updatedAt}';
  }

  // Méthode pour formater la date
  String get formattedTimestamp {
    try {
      final dateTime = DateTime.parse(createdAt!);
      final formattedDate =
          DateFormat('HH:mm').format(dateTime); // Format d'affichage
      return formattedDate;
    } catch (e) {
      return 'Invalid date';
    }
  }
}
