// import 'package:flutter/material.dart';

// class ConversationScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: Text(
//           'Chats',
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {},
//             child: Text(
//               'All',
//               style: TextStyle(color: Colors.blue, fontSize: 16),
//             ),
//           ),
//           TextButton(
//             onPressed: () {},
//             child: Text(
//               'Scheduled',
//               style: TextStyle(color: Colors.grey, fontSize: 16),
//             ),
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: TextField(
//               decoration: InputDecoration(
//                 prefixIcon: Icon(Icons.search),
//                 hintText: 'Search for messages or users',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(30),
//                   borderSide: BorderSide.none,
//                 ),
//                 filled: true,
//                 fillColor: Colors.grey.shade200,
//               ),
//             ),
//           ),
//           Expanded(
//             child: ListView(
//               children: [
//                 ChatItem(
//                   avatarUrl: 'https://via.placeholder.com/150',
//                   name: 'Patrick Ellis',
//                   message: 'Hey Patrick, can you send me the documents?',
//                   time: '12:48',
//                   isRead: true,
//                   tag: null,
//                 ),
//                 ChatItem(
//                   avatarUrl: 'https://via.placeholder.com/150',
//                   name: 'Rachel Murphy',
//                   message:
//                       'In our next meeting we\'ll discuss about the objectives and...',
//                   time: '12:35',
//                   isRead: false,
//                   tag: 'Business',
//                   tagColor: Colors.green,
//                   isStarred: true,
//                 ),
//                 ChatItem(
//                   avatarUrl: 'https://via.placeholder.com/150',
//                   name: 'Sandra Boyd',
//                   message:
//                       'We need to improve the video and screenshots to App Store...',
//                   time: '12:21',
//                   isRead: false,
//                   tag: 'Draft',
//                   tagColor: Colors.red,
//                 ),
//                 ChatItem(
//                   avatarUrl: '',
//                   name: 'Timothy Ellis',
//                   message:
//                       'A deadline has a wonderful way of concentrating the mind...',
//                   time: '10:12',
//                   isRead: false,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 16.0, vertical: 8.0),
//                   child: Text(
//                     'ARCHIVED',
//                     style: TextStyle(color: Colors.grey, fontSize: 16),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {},
//         backgroundColor: Colors.blue,
//         child: Icon(Icons.chat),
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
//   final String? tag;
//   final Color? tagColor;
//   final bool isStarred;

//   const ChatItem({
//     required this.avatarUrl,
//     required this.name,
//     required this.message,
//     required this.time,
//     required this.isRead,
//     this.tag,
//     this.tagColor,
//     this.isStarred = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       leading: CircleAvatar(
//         backgroundImage: avatarUrl.isNotEmpty ? NetworkImage(avatarUrl) : null,
//         backgroundColor: Colors.orange,
//         child: avatarUrl.isEmpty ? Text(name[0]) : null,
//       ),
//       title: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             name,
//             style: TextStyle(
//               fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
//             ),
//           ),
//           Text(
//             time,
//             style: TextStyle(
//               color: Colors.grey,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//       subtitle: Row(
//         children: [
//           if (tag != null)
//             Container(
//               margin: EdgeInsets.only(right: 8),
//               padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//               decoration: BoxDecoration(
//                 color: tagColor?.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Text(
//                 tag!,
//                 style: TextStyle(
//                   color: tagColor,
//                   fontSize: 12,
//                 ),
//               ),
//             ),
//           Expanded(
//             child: Text(
//               message,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 color: Colors.grey.shade600,
//               ),
//             ),
//           ),
//         ],
//       ),
//       trailing: isStarred
//           ? Icon(
//               Icons.star,
//               color: Colors.orange,
//               size: 20,
//             )
//           : null,
//     );
//   }
// }

import 'package:automoto/screens/chat/chat_screen.dart';
import 'package:flutter/material.dart';

class ConversationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Chats',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          ToggleButtons(
            isSelected: [true, false],
            onPressed: (index) {
              // Gestion du changement d'onglet
            },
            borderColor: Colors.transparent,
            selectedBorderColor: Colors.transparent,
            fillColor: Colors.transparent,
            children: [
              Text(
                'All',
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Scheduled',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                hintText: 'Search for messages or users',
                hintStyle: TextStyle(color: Colors.grey.shade500),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade200,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                ChatItem(
                  avatarUrl: 'https://via.placeholder.com/150',
                  name: 'Patrick Ellis',
                  message: 'Hey Patrick, can you send me the documents?',
                  time: '12:48',
                  isRead: true,
                  tag: null,
                ),
                ChatItem(
                  avatarUrl: 'https://via.placeholder.com/150',
                  name: 'Rachel Murphy',
                  message:
                      'In our next meeting we\'ll discuss about the objectives and...',
                  time: '12:35',
                  isRead: false,
                  tag: 'Business',
                  tagColor: Colors.green,
                  isStarred: true,
                ),
                ChatItem(
                  avatarUrl: 'https://via.placeholder.com/150',
                  name: 'Sandra Boyd',
                  message:
                      'We need to improve the video and screenshots to App Store...',
                  time: '12:21',
                  isRead: false,
                  tag: 'Draft',
                  tagColor: Colors.red,
                ),
                ChatItem(
                  avatarUrl: '',
                  name: 'Timothy Ellis',
                  message:
                      'A deadline has a wonderful way of concentrating the mind...',
                  time: '10:12',
                  isRead: false,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 8.0),
                  child: Text(
                    'ARCHIVED',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.blue,
        child: Icon(Icons.chat),
      ),
    );
  }
}

// class ChatItem extends StatelessWidget {
//   final String avatarUrl;
//   final String name;
//   final String message;
//   final String time;
//   final bool isRead;
//   final String? tag;
//   final Color? tagColor;
//   final bool isStarred;

//   const ChatItem({
//     required this.avatarUrl,
//     required this.name,
//     required this.message,
//     required this.time,
//     required this.isRead,
//     this.tag,
//     this.tagColor,
//     this.isStarred = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       leading: CircleAvatar(
//         backgroundImage: avatarUrl.isNotEmpty ? NetworkImage(avatarUrl) : null,
//         backgroundColor: Colors.orange,
//         child: avatarUrl.isEmpty
//             ? Text(name[0], style: TextStyle(color: Colors.white))
//             : null,
//       ),
//       title: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             name,
//             style: TextStyle(
//               fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
//               fontSize: 16,
//             ),
//           ),
//           Text(
//             time,
//             style: TextStyle(
//               color: Colors.grey,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//       subtitle: Row(
//         children: [
//           if (tag != null)
//             Container(
//               margin: EdgeInsets.only(right: 8),
//               padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//               decoration: BoxDecoration(
//                 color: tagColor?.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Text(
//                 tag!,
//                 style: TextStyle(
//                   color: tagColor,
//                   fontSize: 12,
//                 ),
//               ),
//             ),
//           Expanded(
//             child: Text(
//               message,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 color: Colors.grey.shade600,
//               ),
//             ),
//           ),
//         ],
//       ),
//       trailing: isStarred
//           ? Icon(
//               Icons.star,
//               color: Colors.orange,
//               size: 20,
//             )
//           : null,
//     );
//   }
// }

class ChatItem extends StatelessWidget {
  final String avatarUrl;
  final String name;
  final String message;
  final String time;
  final bool isRead;
  final String? tag;
  final Color? tagColor;
  final bool isStarred;

  const ChatItem({
    required this.avatarUrl,
    required this.name,
    required this.message,
    required this.time,
    required this.isRead,
    this.tag,
    this.tagColor,
    this.isStarred = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(),
            // builder: (context) => ChatScreen(conversationId: "1"),
          ),
        );
      },
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage:
              avatarUrl.isNotEmpty ? NetworkImage(avatarUrl) : null,
          backgroundColor: Colors.orange,
          child: avatarUrl.isEmpty
              ? Text(name[0], style: TextStyle(color: Colors.white))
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
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        subtitle: Row(
          children: [
            if (tag != null)
              Container(
                margin: EdgeInsets.only(right: 8),
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: tagColor?.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  tag!,
                  style: TextStyle(
                    color: tagColor,
                    fontSize: 12,
                  ),
                ),
              ),
            Expanded(
              child: Text(
                message,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          ],
        ),
        trailing: isStarred
            ? Icon(
                Icons.star,
                color: Colors.orange,
                size: 20,
              )
            : null,
      ),
    );
  }
}
