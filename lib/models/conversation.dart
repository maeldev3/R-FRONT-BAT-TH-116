class Conversation {
  final int id;
  final List<Participant> participants;
  final LastMessage? lastMessage;

  Conversation({
    required this.id,
    required this.participants,
    this.lastMessage,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'],
      participants: (json['participants'] as List)
          .map((participant) => Participant.fromJson(participant))
          .toList(),
      lastMessage: json['last_message'] != null
          ? LastMessage.fromJson(json['last_message'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'participants':
          participants.map((participant) => participant.toJson()).toList(),
      'last_message': lastMessage?.toJson(),
    };
  }
}

class Participant {
  final int id;
  final int conversationId;
  final int userId;
  final User user;

  Participant({
    required this.id,
    required this.conversationId,
    required this.userId,
    required this.user,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      id: json['id'],
      conversationId: json['conversation_id'],
      userId: json['user_id'],
      user: User.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'user_id': userId,
      'user': user.toJson(),
    };
  }
}

class User {
  final int id;
  final String name;
  final String username;
  final List<dynamic> images;

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.images,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      images: json['images'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'images': images,
    };
  }
}

class LastMessage {
  final int id;
  final int conversationId;
  final String content;
  final String createdAt;

  LastMessage({
    required this.id,
    required this.conversationId,
    required this.content,
    required this.createdAt,
  });

  factory LastMessage.fromJson(Map<String, dynamic> json) {
    return LastMessage(
      id: json['id'],
      conversationId: json['conversation_id'],
      content: json['content'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'content': content,
      'created_at': createdAt,
    };
  }
}
