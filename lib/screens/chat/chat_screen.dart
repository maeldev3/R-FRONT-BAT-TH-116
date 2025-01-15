// import 'package:flutter/material.dart';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

// class ChatScreenApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//       ),
//       home: ChatScreen(),
//     );
//   }
// }

// class ChatScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.blueAccent,
//         elevation: 1,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//           splashRadius: 24,
//         ),
//         title: Row(
//           children: [
//             CircleAvatar(
//               radius: 20,
//               backgroundImage: NetworkImage(
//                   'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg'),
//             ),
//             SizedBox(width: 10),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "Zuhayr Rayyan",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//                 Text(
//                   "En ligne",
//                   style: TextStyle(
//                     color: Colors.white70,
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.phone, color: Colors.white),
//             onPressed: () {},
//             splashRadius: 24,
//           ),
//           IconButton(
//             icon: Icon(Icons.videocam, color: Colors.white),
//             onPressed: () {},
//             splashRadius: 24,
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.symmetric(horizontal: 10),
//               children: [
//                 ChatBubble(
//                   text: "Bonjour, comment puis-je vous aider aujourd'hui ?",
//                   isSender: false,
//                   time: "08:04 PM",
//                 ),
//                 ChatBubble(
//                   text: "Bonjour, j'aimerais avoir plus d'informations.",
//                   isSender: true,
//                   time: "08:05 PM",
//                 ),
//                 ChatBubble(
//                   text: "Bien sûr, voici les détails que vous avez demandés.",
//                   isSender: false,
//                   time: "08:06 PM",
//                 ),
//                 ChatBubble(
//                   text: "Merci beaucoup, c'est très clair.",
//                   isSender: true,
//                   time: "08:07 PM",
//                 ),
//               ],
//             ),
//           ),
//           _buildMessageInput(),
//         ],
//       ),
//     );
//   }

//   Widget _buildMessageInput() {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: "Tapez un message...",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(30),
//                   borderSide: BorderSide.none,
//                 ),
//                 filled: true,
//                 fillColor: Colors.grey[200],
//                 contentPadding:
//                     EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//               ),
//             ),
//           ),
//           SizedBox(width: 8),
//           Container(
//             decoration: BoxDecoration(
//               color: Colors.blueAccent,
//               shape: BoxShape.circle,
//             ),
//             child: IconButton(
//               icon: Icon(Icons.attach_file, color: Colors.white),
//               onPressed: () {},
//               splashRadius: 24,
//             ),
//           ),
//           SizedBox(width: 8),
//           Container(
//             decoration: BoxDecoration(
//               color: Colors.blueAccent,
//               shape: BoxShape.circle,
//             ),
//             child: IconButton(
//               icon: Icon(Icons.camera_alt, color: Colors.white),
//               onPressed: () {},
//               splashRadius: 24,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class ChatBubble extends StatelessWidget {
//   final String text;
//   final bool isSender;
//   final String time;

//   const ChatBubble({
//     required this.text,
//     required this.isSender,
//     required this.time,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: 8),
//         padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
//         decoration: BoxDecoration(
//           color: isSender ? Colors.blueAccent : Colors.grey[300],
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(15),
//             topRight: Radius.circular(15),
//             bottomLeft: isSender ? Radius.circular(15) : Radius.zero,
//             bottomRight: isSender ? Radius.zero : Radius.circular(15),
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               offset: Offset(0, 2),
//               blurRadius: 5,
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             Text(
//               text,
//               style: TextStyle(
//                 color: isSender ? Colors.white : Colors.black87,
//                 fontSize: 15,
//               ),
//             ),
//             SizedBox(height: 5),
//             Text(
//               time,
//               style: TextStyle(
//                 color: isSender ? Colors.white70 : Colors.black54,
//                 fontSize: 12,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:automoto/services/pusher_service.dart';
import 'package:flutter/material.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

class ChatScreen extends StatefulWidget {
  final String conversationId;

  ChatScreen({required this.conversationId});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final PusherService _pusherService = PusherService();
  List<String> _messages = []; // Liste des messages affichés
  bool _isPusherInitialized = false; // Flag pour vérifier l'initialisation

  @override
  void initState() {
    super.initState();
    _initializePusher();
  }

  // Initialisation de Pusher
  Future<void> _initializePusher() async {
    await _pusherService.initialize(
      apiKey: 'e4e4cd36b32cce6a4949',
      cluster: 'mt1',
      onEvent: _onPusherEvent,
    );
    setState(() {
      _isPusherInitialized = true; // Mise à jour du flag
    });

    if (_isPusherInitialized) {
      await _pusherService.subscribeToChannel('conversation.1');
    }
  }

  // Callback pour écouter les événements Pusher
  void _onPusherEvent(PusherEvent event) {
    if (event.eventName == 'message.sent') {
      // Extraction du message depuis l'événement
      print('data ${event.data}');
      final message = event.data;
      setState(() {
        _messages.add(message['content']); // Ajout du message à la liste
      });
    }
  }

  @override
  void dispose() {
    _pusherService.disconnect(); // Déconnexion de Pusher
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Conversation'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_messages[index]),
                );
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  // Construction du champ de saisie de message
  Widget _buildMessageInput() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Tapez un message...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 5),
              ),
              onSubmitted: (text) {
                // Envoyer le message ici si nécessaire
              },
            ),
          ),
          SizedBox(width: 8),
          IconButton(
            icon: Icon(Icons.send, color: Colors.blue),
            onPressed: () {
              // Envoyer le message ici si nécessaire
            },
          ),
        ],
      ),
    );
  }
}
