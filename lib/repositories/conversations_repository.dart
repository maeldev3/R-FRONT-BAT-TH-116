import 'package:automoto/api/api_conversations.dart';
import 'package:automoto/models/conversation.dart';
import 'package:automoto/models/message.dart';

class ConversationsRepository {
  final ApiConversations api = ApiConversations();

  Future<List<Conversation>> fetchConversations() async {
    List<dynamic> data = await api.fetchConversations();
    return data.map((item) => Conversation.fromJson(item)).toList();
  }

  Future<List<Message>> fetchMessage(id) async {
    List<dynamic> data = await api.fetchMessage(id);
    return data.map((item) => Message.fromJson(item)).toList();
  }

  Future<Message> sendMessage(Message data) async {
    try {
      // Appel de l'API pour envoyer le message
      final savedMessage = await api.sendMessage(data);
      return savedMessage; // Retourne le message sauvegardé
    } catch (e) {
      // Gère les erreurs si l'envoi échoue
      throw Exception('Error sending message: $e');
    }
  }
}
