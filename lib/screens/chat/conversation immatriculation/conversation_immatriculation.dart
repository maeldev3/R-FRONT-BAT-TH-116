import 'package:automoto/models/chat/conversation_immatriculation.dart';
import 'package:automoto/screens/chat/conversation%20immatriculation/message_immatriculation.dart';
import 'package:flutter/material.dart';
import 'package:automoto/models/conversation.dart';
import 'package:automoto/repositories/conversations_repository.dart';
import 'package:automoto/screens/chat/chat_screen.dart';
import 'package:intl/intl.dart';

class ConversationPlateScreen extends StatefulWidget {
  final String immatriculation;

  const ConversationPlateScreen({
    Key? key,
    required this.immatriculation,
  }) : super(key: key);

  @override
  _ConversationPlateScreen createState() => _ConversationPlateScreen();
}

class _ConversationPlateScreen extends State<ConversationPlateScreen> {
  final ConversationsRepository repository = ConversationsRepository();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Conversation d\'imatriculation',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: FutureBuilder<List<ConversationImmatriculation>>(
        future: repository.fetchConversationsByPlate(widget.immatriculation),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
            // return "456";
          } else if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          } else {
            final conversations = snapshot.data!;
            return ListView.builder(
              itemCount: conversations!.length,
              itemBuilder: (context, index) {
                final conversation = conversations![index];

                // Handle potential null values for lastMessage and participant name
                final lastMessage =
                    conversation.lastMessagePlate?.content ?? 'Pas de message';
                final participantName =
                    conversation.participantsPlate?.isNotEmpty == true
                        ? conversation
                            .participantsPlate.first.vehicule.immatriculation
                        : 'Inconnu';

                return ChatItem(
                    avatarUrl: '',
                    name: participantName,
                    message: lastMessage,
                    time: '2h',
                    isRead: true,
                    conversationId: conversation.id,
                    receiverId: conversation?.participantsPlate?.isNotEmpty ==
                            true
                        ? conversation?.participantsPlate?.first?.vehicule.id
                        : null,
                    fullName: conversation!
                        .participantsPlate!.first.vehicule!.immatriculation!,
                    immatriculation: widget.immatriculation);
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action lors du clic sur le bouton
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.chat),
      ),
    );
  }
}

class ChatItem extends StatelessWidget {
  final String avatarUrl;
  final String name;
  final String message;
  final String time;
  final bool isRead;
  final int? conversationId;
  final int? receiverId;
  final String fullName;
  final String immatriculation;
  const ChatItem(
      {required this.avatarUrl,
      required this.name,
      required this.message,
      required this.time,
      required this.isRead,
      required this.conversationId,
      required this.receiverId,
      required this.fullName,
      required this.immatriculation});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (conversationId != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MessageImmatriculation(
                  conversationId: conversationId!,
                  receiverId: receiverId!,
                  senderVehiculeId: immatriculation,
                  // receiverVehiculeId: immatriculation,
                  fullName: fullName),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('ID de conversation introuvable')),
          );
        }
      },
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage:
              avatarUrl.isNotEmpty ? NetworkImage(avatarUrl) : null,
          backgroundColor: Colors.orange,
          child: avatarUrl.isEmpty
              ? Text(name[0] + name[1],
                  style: const TextStyle(color: Colors.white))
              : null,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: TextStyle(
                fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              time,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        subtitle: Text(
          message,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.grey.shade600,
          ),
        ),
      ),
    );
  }
}

String _formatTime(DateTime time) {
  final now = DateTime.now();
  final difference = now.difference(time);

  if (difference.inDays >= 1) {
    // Show date if it's more than a day ago
    return DateFormat('dd/MM/yyyy').format(time);
  } else if (difference.inHours >= 1) {
    // Show hours if it's more than an hour ago
    return '${difference.inHours}h';
  } else if (difference.inMinutes >= 1) {
    // Show minutes if it's more than a minute ago
    return '${difference.inMinutes}m';
  } else {
    // Show "Just now" for recent messages
    return 'À l\'instant';
  }
}
