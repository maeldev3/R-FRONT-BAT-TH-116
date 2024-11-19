// import 'package:flutter/material.dart';

// class ChatScreenApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: ChatScreen(),
//     );
//   }
// }

// class ChatScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         title: Row(
//           children: [
//             CircleAvatar(
//               backgroundImage: NetworkImage(
//                   'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg'), // Remplacez par l'image de profil
//             ),
//             SizedBox(width: 10),
//             Text("Zuhayr Rayyan", style: TextStyle(color: Colors.black)),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.phone, color: Colors.black),
//             onPressed: () {
//               // Fonctionnalité d'appel
//             },
//           ),
//           IconButton(
//             icon: Icon(Icons.videocam, color: Colors.black),
//             onPressed: () {
//               // Fonctionnalité de vidéo
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView(
//               children: [
//                 ChatBubble(
//                   text:
//                       "Lorem ipsum is simply dummy text of the printing and typesetting industry.",
//                   isSender: false,
//                   time: "08:04 PM",
//                 ),
//                 ChatBubble(
//                   text:
//                       "Lorem ipsum is simply dummy text of the printing and typesetting industry.",
//                   isSender: true,
//                   time: "08:04 PM",
//                 ),
//                 ChatBubble(
//                   text:
//                       "Lorem ipsum is simply dummy text of the printing and typesetting industry.",
//                   isSender: false,
//                   time: "08:05 PM",
//                 ),
//                 ChatBubble(
//                   text:
//                       "Lorem ipsum is simply dummy text of the printing and typesetting industry.",
//                   isSender: true,
//                   time: "08:05 PM",
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     decoration: InputDecoration(
//                       hintText: "Type a message",
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(30),
//                         borderSide: BorderSide.none,
//                       ),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                       contentPadding:
//                           EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                   icon: Icon(Icons.attach_file, color: Colors.blue),
//                   onPressed: () {
//                     // Fonctionnalité de pièce jointe
//                   },
//                 ),
//                 IconButton(
//                   icon: Icon(Icons.camera_alt, color: Colors.blue),
//                   onPressed: () {
//                     // Fonctionnalité de caméra
//                   },
//                 ),
//               ],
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
//         margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
//         padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
//         decoration: BoxDecoration(
//           color: isSender ? Colors.blue : Colors.grey[300],
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(15),
//             topRight: Radius.circular(15),
//             bottomLeft: isSender ? Radius.circular(15) : Radius.circular(0),
//             bottomRight: isSender ? Radius.circular(0) : Radius.circular(15),
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             Text(
//               text,
//               style: TextStyle(
//                 color: isSender ? Colors.white : Colors.black,
//               ),
//             ),
//             SizedBox(height: 5),
//             Text(
//               time,
//               style: TextStyle(
//                 color: isSender ? Colors.white70 : Colors.black54,
//                 fontSize: 10,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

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
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           splashRadius: 24,
//         ),
//         title: Row(
//           children: [
//             CircleAvatar(
//               radius: 18,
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
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     decoration: InputDecoration(
//                       hintText: "Tapez un message...",
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(30),
//                         borderSide: BorderSide.none,
//                       ),
//                       filled: true,
//                       fillColor: Colors.grey[200],
//                       contentPadding:
//                           EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                   icon: Icon(Icons.attach_file, color: Colors.blueAccent),
//                   onPressed: () {},
//                   splashRadius: 24,
//                 ),
//                 IconButton(
//                   icon: Icon(Icons.camera_alt, color: Colors.blueAccent),
//                   onPressed: () {},
//                   splashRadius: 24,
//                 ),
//               ],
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
//         margin: EdgeInsets.symmetric(vertical: 5),
//         padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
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
//               offset: Offset(0, 1),
//               blurRadius: 3,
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
//                 fontSize: 16,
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

import 'package:flutter/material.dart';

class ChatScreenApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
          splashRadius: 24,
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(
                  'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg'),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Zuhayr Rayyan",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "En ligne",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.phone, color: Colors.white),
            onPressed: () {},
            splashRadius: 24,
          ),
          IconButton(
            icon: Icon(Icons.videocam, color: Colors.white),
            onPressed: () {},
            splashRadius: 24,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 10),
              children: [
                ChatBubble(
                  text: "Bonjour, comment puis-je vous aider aujourd'hui ?",
                  isSender: false,
                  time: "08:04 PM",
                ),
                ChatBubble(
                  text: "Bonjour, j'aimerais avoir plus d'informations.",
                  isSender: true,
                  time: "08:05 PM",
                ),
                ChatBubble(
                  text: "Bien sûr, voici les détails que vous avez demandés.",
                  isSender: false,
                  time: "08:06 PM",
                ),
                ChatBubble(
                  text: "Merci beaucoup, c'est très clair.",
                  isSender: true,
                  time: "08:07 PM",
                ),
              ],
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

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
            ),
          ),
          SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(Icons.attach_file, color: Colors.white),
              onPressed: () {},
              splashRadius: 24,
            ),
          ),
          SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(Icons.camera_alt, color: Colors.white),
              onPressed: () {},
              splashRadius: 24,
            ),
          ),
        ],
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String text;
  final bool isSender;
  final String time;

  const ChatBubble({
    required this.text,
    required this.isSender,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 15),
        decoration: BoxDecoration(
          color: isSender ? Colors.blueAccent : Colors.grey[300],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
            bottomLeft: isSender ? Radius.circular(15) : Radius.zero,
            bottomRight: isSender ? Radius.zero : Radius.circular(15),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              offset: Offset(0, 2),
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              text,
              style: TextStyle(
                color: isSender ? Colors.white : Colors.black87,
                fontSize: 15,
              ),
            ),
            SizedBox(height: 5),
            Text(
              time,
              style: TextStyle(
                color: isSender ? Colors.white70 : Colors.black54,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
