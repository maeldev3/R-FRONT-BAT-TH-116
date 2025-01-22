// import 'package:automoto/pusher_config.dart';
// import 'package:automoto/screens/chat/audiocall.dart';
// import 'package:automoto/screens/chat/videocall.dart';
// import 'package:automoto/services/auth_service.dart';
// import 'package:flutter/material.dart';
// import 'dart:async';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
// import 'package:automoto/models/message.dart';
// import 'package:automoto/repositories/conversations_repository.dart';

// class ChatScreen extends StatefulWidget {
//   final int conversationId;
//   final int receiverId;
//   final String fullName;

//   const ChatScreen(
//       {Key? key,
//       required this.conversationId,
//       required this.receiverId,
//       required this.fullName})
//       : super(key: key);

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   late PusherChannelsFlutter pusher;
//   final TextEditingController _messageController = TextEditingController();
//   final ScrollController _listViewController = ScrollController();
//   final ConversationsRepository repository = ConversationsRepository();
//   PusherConfig _pusherConfig = PusherConfig();

//   List<Message> _messages = [];
//   late String _channelName;
//   final AuthService authService = AuthService();
//   int? _currentUser;
//   String userProfileImageUrl =
//       'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0';

//   @override
//   void initState() {
//     super.initState();
//     _channelName = 'conversation.${widget.conversationId}';
//     _initializePusher();
//     _loadInitialMessages();
//     _initializeCurrentUser();
//     print('receiverId ${widget.receiverId}');
//   }

// // Récupérer l'ID de l'utilisateur connecté
//   Future<void> _initializeCurrentUser() async {
//     _currentUser = await authService.getUserId();
//     setState(() {});
//   }

//   Future<void> _initializePusher() async {
//     try {
//       pusher = PusherChannelsFlutter.getInstance();

//       await pusher.init(
//         apiKey: PusherConfig.apiKey,
//         cluster: PusherConfig.cluster,
//         useTLS: PusherConfig.useTLS,
//         proxy: PusherConfig.proxyUrl,
//         onEvent: _onEvent,
//       );

//       await pusher.subscribe(channelName: _channelName);

//       await pusher.connect();

//       debugPrint('Connected to Pusher on $_channelName');
//     } catch (e) {
//       debugPrint("Error initializing Pusher: $e");
//     }
//   }

//   Future<void> _loadInitialMessages() async {
//     try {
//       final messages = await repository.fetchMessage(widget.conversationId);
//       setState(() {
//         _messages = messages;
//       });
//     } catch (e) {
//       debugPrint("Error loading initial messages: $e");
//     }
//   }

//   void _onEvent(PusherEvent event) {
//     // Vérifie si l'événement est de type 'message.sent'
//     print('event ${event}');
//     if (event.eventName == 'message.sent') {
//       try {
//         // Si event.data est un LinkedMap, le convertir en Map<String, dynamic>
//         final Map<String, dynamic> data = Map<String, dynamic>.from(event.data);

//         // Décode les données en un objet Message
//         final newMessage = Message.fromJson(data);

//         // Vérifie si le message existe déjà dans la liste
//         final isMessageExists =
//             _messages.any((message) => message.id == newMessage.id);

//         if (!isMessageExists) {
//           // Si le message n'existe pas, on l'ajoute
//           setState(() {
//             _messages.add(newMessage);
//           });

//           // Fait défiler l'écran vers le bas pour afficher le message reçu
//           _scrollToBottom();
//         }
//       } catch (e) {
//         // Si une erreur se produit lors de la décodification des données
//         print('Error decoding event data: $e');
//       }
//     }
//   }

//   void _scrollToBottom() {
//     Timer(
//       const Duration(milliseconds: 100),
//       () => _listViewController.jumpTo(
//         _listViewController.position.maxScrollExtent,
//       ),
//     );
//   }

//   void _sendMessage() async {
//     // Vérifie si le champ de texte est vide
//     if (_messageController.text.trim().isEmpty) return;

//     // Crée un nouveau message à partir du contenu du champ de texte
//     final content = _messageController.text.trim();
//     final newMessage = Message(
//       content: content,
//       senderId: _currentUser,
//       receiverId: widget.receiverId,
//       conversationId: widget.conversationId,
//       // id: 159,
//       isRead: false,
//     );

//     // Ajoute le message temporairement à la liste avant envoi
//     setState(() {
//       _messages.add(newMessage);
//       _messageController.clear(); // Vide le champ de texte
//     });

//     try {
//       // Envoi du message via le repository
//       final savedMessage = await repository.sendMessage(newMessage);
//       // Si l'envoi réussit, mets à jour le message dans la liste avec l'ID généré et autres données
//       setState(() {
//         final index = _messages.indexOf(newMessage);
//         print('index ${index}');
//         if (index != -1) {
//           _messages[index] = savedMessage; // Remplace le message temporaire
//         }

//         print('_messages ${_messages}');
//       });
//     } catch (e) {
//       // Si une erreur se produit, retire le message temporaire de la liste
//       debugPrint("Error sending message: $e");
//       setState(() {
//         _messages.remove(
//             newMessage); // Retirer le message temporaire si l'envoi échoue
//       });
//     }

//     // Fait défiler l'écran vers le bas pour afficher le message envoyé
//     _scrollToBottom();
//   }

//   @override
//   void dispose() {
//     pusher.disconnect();
//     pusher.unsubscribe(channelName: _channelName);

//     _messageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 1,
//         backgroundColor: Colors.white,
//         leadingWidth: 60, // Augmente la largeur pour inclure l'icône et l'image

//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//           // splashRadius: 24,
//         ),

//         title: Row(
//           children: [
//             CircleAvatar(
//               radius: 20,
//               backgroundImage: NetworkImage(userProfileImageUrl),
//             ),
//             SizedBox(width: 10),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   widget.fullName,
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//                 Row(
//                   children: [
//                     Icon(
//                       Icons.circle, // Icône en forme de cercle
//                       color: Colors.green, // Couleur pour indiquer "en ligne"
//                       size: 12, // Taille de l'icône
//                     ),
//                     SizedBox(width: 4), // Espacement entre l'icône et le texte
//                     Text(
//                       "En ligne",
//                       style: TextStyle(
//                         color: Colors.black,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.phone, color: Colors.black),
//             onPressed: () {},
//             splashRadius: 24,
//           ),
//           IconButton(
//             icon: Icon(Icons.videocam, color: Colors.black),
//             onPressed: () {},
//             splashRadius: 24,
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               controller: _listViewController,
//               itemCount: _messages.length,
//               itemBuilder: (context, index) {
//                 final message = _messages[index];
//                 final isSentByUser = message.senderId == _currentUser;

//                 return Padding(
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
//                   child: Align(
//                     alignment: isSentByUser
//                         ? Alignment.centerRight
//                         : Alignment.centerLeft,
//                     child: Container(
//                       constraints: BoxConstraints(
//                         maxWidth: MediaQuery.of(context).size.width * 0.7,
//                       ),
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: isSentByUser
//                             ? const Color(0xFF1E88E5) // Bleu métallique
//                             : const Color(0xFFCFD8DC), // Gris acier
//                         borderRadius: BorderRadius.only(
//                           topLeft: const Radius.circular(12),
//                           topRight: const Radius.circular(12),
//                           bottomLeft: isSentByUser
//                               ? const Radius.circular(12)
//                               : const Radius.circular(0),
//                           bottomRight: isSentByUser
//                               ? const Radius.circular(0)
//                               : const Radius.circular(12),
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             offset: Offset(0, 1),
//                             blurRadius: 3,
//                           ),
//                         ],
//                       ),
//                       child: Text(
//                         message.content!,
//                         style: TextStyle(
//                           color: isSentByUser ? Colors.white : Colors.black,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _messageController,
//                     decoration: InputDecoration(
//                       hintText: 'Type a message',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(25.0),
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(25.0),
//                         borderSide: const BorderSide(
//                           color: Colors.grey,
//                         ),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(25.0),
//                         borderSide: const BorderSide(
//                           color: Colors.blue,
//                         ),
//                       ),
//                       prefixIcon: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           IconButton(
//                             icon: const Icon(Icons.image, color: Colors.grey),
//                             onPressed: _pickFile,
//                           ),
//                           IconButton(
//                             icon: const Icon(Icons.attach_file,
//                                 color: Colors.grey),
//                             onPressed: _pickFile,
//                           ),
//                         ],
//                       ),
//                       contentPadding:
//                           const EdgeInsets.symmetric(vertical: 10.0),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 CircleAvatar(
//                   radius: 22,
//                   backgroundColor: Colors.blueAccent,
//                   child: IconButton(
//                     icon: const Icon(Icons.send, color: Colors.white),
//                     onPressed: _sendMessage,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Fonction pour sélectionner un fichier
//   Future<void> _pickFile() async {
//     // Ajoutez ici votre code pour sélectionner un fichier
//     // (Par exemple, utilisez un package comme `file_picker` ou `flutter_document_picker` pour sélectionner des fichiers)
//   }
// }

import 'package:automoto/pusher_config.dart';
import 'package:automoto/screens/chat/audiocall.dart';
import 'package:automoto/screens/chat/call/incomingcall.dart';
import 'package:automoto/screens/chat/calls.dart';
import 'package:automoto/screens/chat/videocall.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import 'package:automoto/models/message.dart';
import 'package:automoto/repositories/conversations_repository.dart';

class ChatScreen extends StatefulWidget {
  final int conversationId;
  final int receiverId;
  final String fullName;

  const ChatScreen(
      {Key? key,
      required this.conversationId,
      required this.receiverId,
      required this.fullName})
      : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late PusherChannelsFlutter pusher;
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _listViewController = ScrollController();
  final ConversationsRepository repository = ConversationsRepository();
  PusherConfig _pusherConfig = PusherConfig();

  List<Message> _messages = [];
  late String _channelName;
  final AuthService authService = AuthService();
  int? _currentUser;
  String userProfileImageUrl =
      'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0';
  Set<String> onlineUsers = {};

  @override
  void initState() {
    super.initState();
    _channelName = 'conversation.${widget.conversationId}';
    _initializePusher();
    _loadInitialMessages();
    _initializeCurrentUser();
    print('receiverId ${widget.receiverId}');
  }

// Récupérer l'ID de l'utilisateur connecté
  Future<void> _initializeCurrentUser() async {
    _currentUser = await authService.getUserId();
    setState(() {});
  }

  Future<void> _initializePusher() async {
    try {
      pusher = PusherChannelsFlutter.getInstance();

      await pusher.init(
        apiKey: PusherConfig.apiKey,
        cluster: PusherConfig.cluster,
        useTLS: PusherConfig.useTLS,
        proxy: PusherConfig.proxyUrl,
        onEvent: _onEvent,
      );

      await pusher.subscribe(channelName: _channelName);

      await pusher.subscribe(
        channelName: 'presence-online-users',
        onMemberAdded: (member) {
          setState(() {
            // Handle member added (user is online)
            print('User online: ${member.userInfo['name']}');
            onlineUsers.add(member.userInfo['name']);

            // Optionally store the online users in a list to display them in your UI
          });
        },
        onMemberRemoved: (member) {
          setState(() {
            // Handle member removed (user is offline)
            print('User offline: ${member.userInfo['name']}');
            onlineUsers.remove(member.userInfo['name']);

            // Optionally update the UI when the user goes offline
          });
        },
      );

      await pusher.connect();

      debugPrint('Connected to Pusher on $_channelName');
    } catch (e) {
      debugPrint("Error initializing Pusher: $e");
    }
  }

  Future<void> _loadInitialMessages() async {
    try {
      final messages = await repository.fetchMessage(widget.conversationId);
      setState(() {
        _messages = messages;
      });
    } catch (e) {
      debugPrint("Error loading initial messages: $e");
    }
  }

  void _onEvent(PusherEvent event) {
    // Vérifie si l'événement est de type 'message.sent'
    if (event.eventName == 'message.sent') {
      try {
        // Si event.data est un LinkedMap, le convertir en Map<String, dynamic>
        final Map<String, dynamic> data = Map<String, dynamic>.from(event.data);

        // Décode les données en un objet Message
        final newMessage = Message.fromJson(data);

        // Vérifie si le message existe déjà dans la liste
        final isMessageExists =
            _messages.any((message) => message.id == newMessage.id);

        if (!isMessageExists) {
          // Si le message n'existe pas, on l'ajoute
          setState(() {
            _messages.add(newMessage);
          });

          // Fait défiler l'écran vers le bas pour afficher le message reçu
          _scrollToBottom();
        }
      } catch (e) {
        // Si une erreur se produit lors de la décodification des données
        print('Error decoding event data: $e');
      }
    }
  }

  void _scrollToBottom() {
    Timer(
      const Duration(milliseconds: 100),
      () => _listViewController.jumpTo(
        _listViewController.position.maxScrollExtent,
      ),
    );
  }

  void _sendMessage() async {
    // Vérifie si le champ de texte est vide
    if (_messageController.text.trim().isEmpty) return;

    // Crée un nouveau message à partir du contenu du champ de texte
    final content = _messageController.text.trim();
    final newMessage = Message(
      content: content,
      senderId: _currentUser,
      receiverId: widget.receiverId,
      conversationId: widget.conversationId,
      // id: 159,
      isRead: false,
    );

    // Ajoute le message temporairement à la liste avant envoi
    setState(() {
      _messages.add(newMessage);
      _messageController.clear(); // Vide le champ de texte
    });

    try {
      // Envoi du message via le repository
      final savedMessage = await repository.sendMessage(newMessage);
      // Si l'envoi réussit, mets à jour le message dans la liste avec l'ID généré et autres données
      setState(() {
        final index = _messages.indexOf(newMessage);
        print('index ${index}');
        if (index != -1) {
          _messages[index] = savedMessage; // Remplace le message temporaire
        }

        print('_messages ${_messages}');
      });
    } catch (e) {
      // Si une erreur se produit, retire le message temporaire de la liste
      debugPrint("Error sending message: $e");
      setState(() {
        _messages.remove(
            newMessage); // Retirer le message temporaire si l'envoi échoue
      });
    }

    // Fait défiler l'écran vers le bas pour afficher le message envoyé
    _scrollToBottom();
  }

  @override
  void dispose() {
    pusher.disconnect();
    pusher.unsubscribe(channelName: _channelName);

    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Colors.white,
        leadingWidth: 60, // Augmente la largeur pour inclure l'icône et l'image

        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
          // splashRadius: 24,
        ),

        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(userProfileImageUrl),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.fullName,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      color: onlineUsers.contains(widget.fullName)
                          ? Colors.green
                          : Colors.grey,
                      size: 12,
                    ),
                    SizedBox(width: 4),
                    Text(
                      onlineUsers.contains(widget.fullName)
                          ? "En ligne"
                          : "Hors ligne",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.phone, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InitiateCallScreen()),
                // MaterialPageRoute(builder: (context) => IncomingCallScreen()),
              );
            },
            splashRadius: 24,
          ),
          IconButton(
            icon: Icon(Icons.videocam, color: Colors.black),
            onPressed: () {},
            splashRadius: 24,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _listViewController,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isSentByUser = message.senderId == _currentUser;

                return Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: Align(
                    alignment: isSentByUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.7,
                      ),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSentByUser
                            ? const Color(0xFF1E88E5) // Bleu métallique
                            : const Color(0xFFCFD8DC), // Gris acier
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(12),
                          topRight: const Radius.circular(12),
                          bottomLeft: isSentByUser
                              ? const Radius.circular(12)
                              : const Radius.circular(0),
                          bottomRight: isSentByUser
                              ? const Radius.circular(0)
                              : const Radius.circular(12),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            offset: Offset(0, 1),
                            blurRadius: 3,
                          ),
                        ],
                      ),
                      child: Text(
                        message.content!,
                        style: TextStyle(
                          color: isSentByUser ? Colors.white : Colors.black,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type a message',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.0),
                        borderSide: const BorderSide(
                          color: Colors.grey,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25.0),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                        ),
                      ),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.image, color: Colors.grey),
                            onPressed: _pickFile,
                          ),
                          IconButton(
                            icon: const Icon(Icons.attach_file,
                                color: Colors.grey),
                            onPressed: _pickFile,
                          ),
                        ],
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 10.0),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.blueAccent,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Fonction pour sélectionner un fichier
  Future<void> _pickFile() async {
    // Ajoutez ici votre code pour sélectionner un fichier
    // (Par exemple, utilisez un package comme `file_picker` ou `flutter_document_picker` pour sélectionner des fichiers)
  }
}
