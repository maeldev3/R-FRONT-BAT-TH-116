// import 'package:flutter/material.dart';
// import 'package:automoto/models/conversation.dart';
// import 'package:automoto/repositories/conversations_repository.dart';
// import 'package:automoto/screens/chat/chat_screen.dart';

// class ConversationImmatriculation extends StatefulWidget {
//   final String plate;

//   const ConversationImmatriculation({super.key, required this.plate});

//   @override
//   _ConversationImmatriculationState createState() =>
//       _ConversationImmatriculationState();
// }

// class _ConversationImmatriculationState
//     extends State<ConversationImmatriculation> {
//   final ConversationsRepository repository = ConversationsRepository();
//   late Future<List<Conversation>> _conversationsFuture;

//   @override
//   void initState() {
//     super.initState();
//     // _conversationsFuture = _fetchImmatriculation();
//     print('_conversationsFuture $_conversationsFuture');
//   }

//   // Future<List<ConversationImmatriculation>> _fetchImmatriculation() async {
//   //   try {
//   //     return await repository.fetchConversationsPalte(widget.plate);
//   //   } catch (e) {
//   //     debugPrint("Erreur lors de la récupération des conversations: $e");
//   //     return [];
//   //   }
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Text(
//           'Liste conversations',
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: FutureBuilder<List<Conversation>>(
//         future: _conversationsFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(
//               child: Text(
//                 "Une erreur s'est produite",
//                 style: TextStyle(color: Colors.red, fontSize: 16),
//               ),
//             );
//           } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return const Center(
//               child: Text(
//                 "Aucune conversation trouvée",
//                 style: TextStyle(color: Colors.grey, fontSize: 16),
//               ),
//             );
//           } else {
//             final conversations = snapshot.data!;
//             return ListView.builder(
//               itemCount: conversations.length,
//               itemBuilder: (context, index) {
//                 final conversation = conversations[index];
//                 return ChatItem(
//                   avatarUrl: 'conversation',
//                   name: 'conversation.name',
//                   message: 'conversation.lastMessage',
//                   time: 'conversation',
//                   isRead: false,
//                   conversationId: conversation.id,
//                   receiverId: 1,
//                   fullName: 'conversation.fullName',
//                 );
//               },
//             );
//           }
//         },
//       ),
//     );
//   }
// }

// class ChatItem extends StatelessWidget {
//   final String avatarUrl;
//   final String name;
//   final String message;
//   final String time;
//   final bool isRead;
//   final int? conversationId;
//   final int? receiverId;
//   final String fullName;

//   const ChatItem({
//     super.key,
//     required this.avatarUrl,
//     required this.name,
//     required this.message,
//     required this.time,
//     required this.isRead,
//     required this.conversationId,
//     required this.receiverId,
//     required this.fullName,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         if (conversationId != null) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ChatScreen(
//                 conversationId: conversationId!,
//                 receiverId: receiverId!,
//                 fullName: fullName,
//               ),
//             ),
//           );
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('ID de conversation introuvable')),
//           );
//         }
//       },
//       child: ListTile(
//         leading: CircleAvatar(
//           backgroundImage:
//               avatarUrl.isNotEmpty ? NetworkImage(avatarUrl) : null,
//           backgroundColor: Colors.orange,
//           child: avatarUrl.isEmpty
//               ? Text(
//                   name[0],
//                   style: const TextStyle(color: Colors.white),
//                 )
//               : null,
//         ),
//         title: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               name,
//               style: TextStyle(
//                 fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
//                 fontSize: 16,
//               ),
//             ),
//             Text(
//               time,
//               style: const TextStyle(
//                 color: Colors.grey,
//                 fontSize: 12,
//               ),
//             ),
//           ],
//         ),
//         subtitle: Text(
//           message,
//           overflow: TextOverflow.ellipsis,
//           style: TextStyle(
//             color: Colors.grey.shade600,
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:automoto/models/conversation.dart';
import 'package:automoto/repositories/conversations_repository.dart';
import 'package:automoto/screens/chat/chat_screen.dart';

class ConversationPlateScreen extends StatelessWidget {
  final String immatriculation;

  ConversationPlateScreen({required this.immatriculation});

  final ConversationsRepository repository = ConversationsRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Chats',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: FutureBuilder<List<Conversation>>(
        future: repository.fetchConversations(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(
              child: Text('Erreur de chargement des conversations'),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('Aucune conversation disponible'),
            );
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final conversation = snapshot.data![index];
                final lastMessage =
                    conversation.lastMessage?.content ?? 'Pas de message';
                final participantName = conversation.participants.isNotEmpty
                    ? conversation.participants.first.user.name
                    : 'Inconnu';

                return ChatItem(
                    avatarUrl: '',
                    name: participantName,
                    message: lastMessage,
                    time:
                        conversation.lastMessage?.createdAt.substring(11, 16) ??
                            '',
                    isRead: true,
                    conversationId: conversation.id,
                    receiverId: conversation.participants.first.user.id,
                    fullName: conversation.participants.first.user.name);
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
  const ChatItem(
      {required this.avatarUrl,
      required this.name,
      required this.message,
      required this.time,
      required this.isRead,
      required this.conversationId,
      required this.receiverId,
      required this.fullName});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (conversationId != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatScreen(
                  conversationId: conversationId!,
                  receiverId: receiverId!,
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
              ? Text(name[0], style: const TextStyle(color: Colors.white))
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
