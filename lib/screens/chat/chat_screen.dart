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

// import 'package:automoto/services/pusher_channels_flutter.dart';
// import 'package:flutter/material.dart';
// import 'package:automoto/services/pusher_service.dart';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

// class ChatScreen extends StatefulWidget {
//   final String conversationId;

//   ChatScreen({required this.conversationId});

//   @override
//   _ChatScreenState createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   final PusherService _pusherService = PusherService();
//   List<String> _messages = [];
//   bool _isPusherInitialized = false;

//   @override
//   void initState() {
//     super.initState();
//     // _initializePusher();
//     PusherService.initializePusher();
//   }

//   // void _initializePusher() {
//   //   _pusherService.subscribeToChannel('conversation.1', (data) {
//   //     setState(() {
//   //       _messages.add(data);
//   //     });
//   //   });
//   // }

//   // Future<void> _initializePusher() async {
//   //   try {
//   //     await _pusherService.initializePusher('e4e4cd36b32cce6a4949', 'mt1');

//   //     _pusherService.subscribeToChannel(
//   //       'conversation.1',
//   //       onEvent: (data) {
//   //         print('Event data received: $data');
//   //         if (data['event'] == 'message.sent') {
//   //           setState(() {
//   //             _messages.add(data['content'] ?? '');
//   //           });
//   //         }
//   //       },
//   //       onSubscriptionSucceeded: () {
//   //         print('Subscribed to conversation.${widget.conversationId}');
//   //       },
//   //     );

//   //     setState(() {
//   //       _isPusherInitialized = true;
//   //     });
//   //   } catch (e) {
//   //     print('Error initializing Pusher: $e');
//   //   }
//   // }

//   @override
//   void dispose() {
//     // _pusherService
//     //     .unsubscribeFromChannel('conversation.${widget.conversationId}');
//     // _pusherService.unsubscribeFromChannel('conversation.1');
//     // _pusherService.pusherDisconnect(); // Déconnexion propre

//     // _pusherService.unsubscribeFromChannel('conversation.1');
//     // _pusherService.disconnect();
//     PusherService.disconnectPusher();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Conversation ${widget.conversationId}'),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               itemCount: _messages.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(_messages[index]),
//                 );
//               },
//             ),
//           ),
//           _buildMessageInput(),
//         ],
//       ),
//     );
//   }

//   Widget _buildMessageInput() {
//     final TextEditingController _messageController = TextEditingController();

//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: _messageController,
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
//           IconButton(
//             icon: Icon(Icons.send, color: Colors.blue),
//             onPressed: () async {
//               if (_messageController.text.trim().isNotEmpty) {
//                 final message = _messageController.text.trim();
//                 // await _pusherService.sendMessage(
//                 //   'conversation.${widget.conversationId}',
//                 //   message,
//                 // );
//                 setState(() {
//                   _messages
//                       .add(message); // Ajouter immédiatement le message envoyé
//                 });
//                 _messageController.clear();
//               }
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'dart:async';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ChatScreen extends StatefulWidget {
//   const ChatScreen({Key? key}) : super(key: key);

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();
//   String _log = 'output:\n';
//   final _channelName = 'presence-chatbox';
//   final _messageController = TextEditingController();

//   final _listViewController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     initPlatformState();
//   }

//   Future<void> initPlatformState() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       // Initialize Pusher connection with saved preferences if available
//     });

//     // Initialize Pusher
//     try {
//       await pusher.init(
//         apiKey: 'e4e4cd36b32cce6a4949',
//         cluster: 'mt1',
//         onConnectionStateChange: onConnectionStateChange,
//         onError: onError,
//         onSubscriptionSucceeded: onSubscriptionSucceeded,
//         onEvent: onEvent,
//         onSubscriptionError: onSubscriptionError,
//         onDecryptionFailure: onDecryptionFailure,
//         onMemberAdded: onMemberAdded,
//         onMemberRemoved: onMemberRemoved,
//       );
//       await pusher.subscribe(channelName: _channelName);
//       await pusher.connect();
//       print('Connected to Pusher on $_channelName');
//     } catch (e) {
//       log("ERROR: $e");
//     }
//   }

//   void onConnectionStateChange(dynamic currentState, dynamic previousState) {
//     log("Connection state: $currentState");
//   }

//   void onError(String message, int? code, dynamic e) {
//     log("onError: $message, code: $code, exception: $e");
//   }

//   void onEvent(PusherEvent event) {
//     log("Received event: $event");
//   }

//   void onSubscriptionSucceeded(String channelName, dynamic data) {
//     log("Subscription succeeded: $channelName, data: $data");
//   }

//   void onSubscriptionError(String message, dynamic e) {
//     log("Subscription error: $message, exception: $e");
//   }

//   void onDecryptionFailure(String event, String reason) {
//     log("Decryption failure: $event, reason: $reason");
//   }

//   void onMemberAdded(String channelName, PusherMember member) {
//     log("Member added: $channelName, Member: $member");
//   }

//   void onMemberRemoved(String channelName, PusherMember member) {
//     log("Member removed: $channelName, Member: $member");
//   }

//   void log(String text) {
//     setState(() {
//       _log += text + "\n";
//       Timer(
//           const Duration(milliseconds: 100),
//           () => _listViewController
//               .jumpTo(_listViewController.position.maxScrollExtent));
//     });
//   }

//   void sendMessage() async {
//     if (_messageController.text.isEmpty) return;
//     try {
//       // Trigger the message event to Pusher
//       pusher.trigger(PusherEvent(
//         channelName: _channelName,
//         eventName: 'message.sent',
//         data: _messageController.text,
//       ));
//       log("Sent message: ${_messageController.text}");
//     } catch (e) {
//       log("Error sending message: $e");
//     }
//   }

//   @override
//   void dispose() {
//     _messageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Message"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 controller: _listViewController,
//                 children: [
//                   Text(_log),
//                 ],
//               ),
//             ),
//             TextField(
//               controller: _messageController,
//               decoration: InputDecoration(
//                 labelText: 'Type a message',
//                 suffixIcon: IconButton(
//                   icon: Icon(Icons.send),
//                   onPressed: sendMessage,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'dart:async';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ChatScreen extends StatefulWidget {
//   const ChatScreen({Key? key}) : super(key: key);

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();
//   String _log = 'output:\n';
//   final _apiKey = TextEditingController();
//   final _cluster = TextEditingController();
//   final _channelName = TextEditingController();
//   final _eventName = TextEditingController();
//   final _channelFormKey = GlobalKey<FormState>();
//   final _eventFormKey = GlobalKey<FormState>();
//   final _listViewController = ScrollController();
//   final _data = TextEditingController();

//   void log(String text) {
//     print("LOG: $text");
//     setState(() {
//       _log += text + "\n";
//       Timer(
//           const Duration(milliseconds: 100),
//           () => _listViewController
//               .jumpTo(_listViewController.position.maxScrollExtent));
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     initPlatformState();
//   }

//   void onConnectPressed() async {
//     if (!_channelFormKey.currentState!.validate()) {
//       return;
//     }
//     // Remove keyboard
//     FocusScope.of(context).requestFocus(FocusNode());
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     prefs.setString("apiKey", _apiKey.text);
//     prefs.setString("cluster", _cluster.text);
//     prefs.setString("channelName", _channelName.text);

//     try {
//       await pusher.init(
//         apiKey: _apiKey.text,
//         cluster: _cluster.text,
//         onConnectionStateChange: onConnectionStateChange,
//         onError: onError,
//         onSubscriptionSucceeded: onSubscriptionSucceeded,
//         onEvent: onEvent,
//         onSubscriptionError: onSubscriptionError,
//         onDecryptionFailure: onDecryptionFailure,
//         onMemberAdded: onMemberAdded,
//         onMemberRemoved: onMemberRemoved,
//         onSubscriptionCount: onSubscriptionCount,
//         // authEndpoint: "<Your Authendpoint Url>",
//         // onAuthorizer: onAuthorizer
//       );
//       await pusher.subscribe(channelName: _channelName.text);
//       await pusher.connect();
//     } catch (e) {
//       log("ERROR: $e");
//     }
//   }

//   void onConnectionStateChange(dynamic currentState, dynamic previousState) {
//     log("Connection: $currentState");
//   }

//   void onError(String message, int? code, dynamic e) {
//     log("onError: $message code: $code exception: $e");
//   }

//   void onEvent(PusherEvent event) {
//     log("onEvent: $event");
//   }

//   void onSubscriptionSucceeded(String channelName, dynamic data) {
//     log("onSubscriptionSucceeded: $channelName data: $data");
//     final me = pusher.getChannel(channelName)?.me;
//     log("Me: $me");
//   }

//   void onSubscriptionError(String message, dynamic e) {
//     log("onSubscriptionError: $message Exception: $e");
//   }

//   void onDecryptionFailure(String event, String reason) {
//     log("onDecryptionFailure: $event reason: $reason");
//   }

//   void onMemberAdded(String channelName, PusherMember member) {
//     log("onMemberAdded: $channelName user: $member");
//   }

//   void onMemberRemoved(String channelName, PusherMember member) {
//     log("onMemberRemoved: $channelName user: $member");
//   }

//   void onSubscriptionCount(String channelName, int subscriptionCount) {
//     log("onSubscriptionCount: $channelName subscriptionCount: $subscriptionCount");
//   }

//   dynamic onAuthorizer(String channelName, String socketId, dynamic options) {
//     return {
//       "auth": "foo:bar",
//       "channel_data": '{"user_id": 1}',
//       "shared_secret": "foobar"
//     };
//   }

//   void onTriggerEventPressed() async {
//     var eventFormValidated = _eventFormKey.currentState!.validate();

//     if (!eventFormValidated) {
//       return;
//     }
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     prefs.setString("eventName", _eventName.text);
//     prefs.setString("data", _data.text);
//     pusher.trigger(PusherEvent(
//         channelName: _channelName.text,
//         eventName: _eventName.text,
//         data: _data.text));
//   }

//   // Platform messages are asynchronous, so we initialize in an async method.
//   Future<void> initPlatformState() async {
//     // If the widget was removed from the tree while the asynchronous platform
//     // message was in flight, we want to discard the reply rather than calling
//     // setState to update our non-existent appearance.
//     if (!mounted) return;
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _apiKey.text = prefs.getString("apiKey") ?? '';
//       _cluster.text = prefs.getString("cluster") ?? 'eu';
//       _channelName.text = prefs.getString("channelName") ?? 'my-channel';
//       _eventName.text = prefs.getString("eventName") ?? 'client-event';
//       _data.text = prefs.getString("data") ?? 'test';
//     });
//   }

//   @override
//   void dispose() {
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text(pusher.connectionState == 'DISCONNECTED'
//               ? 'Pusher Channels Example'
//               : _channelName.text),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: ListView(
//               controller: _listViewController,
//               scrollDirection: Axis.vertical,
//               shrinkWrap: true,
//               children: <Widget>[
//                 if (pusher.connectionState != 'CONNECTED')
//                   Form(
//                       key: _channelFormKey,
//                       child: Column(children: <Widget>[
//                         TextFormField(
//                           controller: _apiKey,
//                           validator: (String? value) {
//                             return (value != null && value.isEmpty)
//                                 ? 'Please enter your API key.'
//                                 : null;
//                           },
//                           decoration:
//                               const InputDecoration(labelText: 'API Key'),
//                         ),
//                         TextFormField(
//                           controller: _cluster,
//                           validator: (String? value) {
//                             return (value != null && value.isEmpty)
//                                 ? 'Please enter your cluster.'
//                                 : null;
//                           },
//                           decoration: const InputDecoration(
//                             labelText: 'Cluster',
//                           ),
//                         ),
//                         TextFormField(
//                           controller: _channelName,
//                           validator: (String? value) {
//                             return (value != null && value.isEmpty)
//                                 ? 'Please enter your channel name.'
//                                 : null;
//                           },
//                           decoration: const InputDecoration(
//                             labelText: 'Channel',
//                           ),
//                         ),
//                         ElevatedButton(
//                           onPressed: onConnectPressed,
//                           child: const Text('Connect'),
//                         )
//                       ]))
//                 else
//                   Form(
//                     key: _eventFormKey,
//                     child: Column(children: <Widget>[
//                       ListView.builder(
//                           scrollDirection: Axis.vertical,
//                           shrinkWrap: true,
//                           itemCount: pusher
//                               .channels[_channelName.text]?.members.length,
//                           itemBuilder: (context, index) {
//                             final member = pusher
//                                 .channels[_channelName.text]!.members.values
//                                 .elementAt(index);

//                             return ListTile(
//                                 title: Text(member.userInfo.toString()),
//                                 subtitle: Text(member.userId));
//                           }),
//                       TextFormField(
//                         controller: _eventName,
//                         validator: (String? value) {
//                           return (value != null && value.isEmpty)
//                               ? 'Please enter your event name.'
//                               : null;
//                         },
//                         decoration: const InputDecoration(
//                           labelText: 'Event',
//                         ),
//                       ),
//                       TextFormField(
//                         controller: _data,
//                         decoration: const InputDecoration(
//                           labelText: 'Data',
//                         ),
//                       ),
//                       ElevatedButton(
//                         onPressed: onTriggerEventPressed,
//                         child: const Text('Trigger Event'),
//                       ),
//                     ]),
//                   ),
//                 SingleChildScrollView(
//                     scrollDirection: Axis.vertical, child: Text(_log)),
//               ]),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'dart:async';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ChatScreen extends StatefulWidget {
//   // final String conversationId; // ID de la conversation à écouter
//   final int conversationId;
//   const ChatScreen({Key? key, required this.conversationId}) : super(key: key);

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();
//   String _log = 'output:\n';
//   late String _channelName;
//   final _messageController = TextEditingController();
//   final _listViewController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _channelName =
//         'conversation.${widget.conversationId}'; // Canal privé pour la conversation
//     initPlatformState();
//     print('conversationId ${widget.conversationId}');
//   }

//   Future<void> initPlatformState() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       // Initialisez Pusher avec les préférences sauvegardées si nécessaire
//     });

//     try {
//       await pusher.init(
//         apiKey: 'e4e4cd36b32cce6a4949',
//         cluster: 'mt1',
//         onConnectionStateChange: onConnectionStateChange,
//         onError: onError,
//         onSubscriptionSucceeded: onSubscriptionSucceeded,
//         onEvent: onEvent,
//         onSubscriptionError: onSubscriptionError,
//         onDecryptionFailure: onDecryptionFailure,
//         onMemberAdded: onMemberAdded,
//         onMemberRemoved: onMemberRemoved,
//       );

//       // Souscrire au canal privé de la conversation
//       await pusher.subscribe(channelName: _channelName);
//       await pusher.connect();
//       print('Connected to Pusher on $_channelName');
//     } catch (e) {
//       log("ERROR: $e");
//     }
//   }

//   void onConnectionStateChange(dynamic currentState, dynamic previousState) {
//     log("Connection state: $currentState");
//   }

//   void onError(String message, int? code, dynamic e) {
//     log("onError: $message, code: $code, exception: $e");
//   }

//   // Ajoutez le gestionnaire pour les événements Pusher
//   void onEvent(PusherEvent event) {
//     if (event.eventName == 'message.sent') {
//       // Traitez le message reçu (affichage dans l'interface, ajout à l'historique de la conversation, etc.)
//       log("Message reçu: ${event.data}");
//     }
//   }

//   void onSubscriptionSucceeded(String channelName, dynamic data) {
//     log("Subscription succeeded: $channelName, data: $data");
//   }

//   void onSubscriptionError(String message, dynamic e) {
//     log("Subscription error: $message, exception: $e");
//   }

//   void onDecryptionFailure(String event, String reason) {
//     log("Decryption failure: $event, reason: $reason");
//   }

//   void onMemberAdded(String channelName, PusherMember member) {
//     log("Member added: $channelName, Member: $member");
//   }

//   void onMemberRemoved(String channelName, PusherMember member) {
//     log("Member removed: $channelName, Member: $member");
//   }

//   void log(String text) {
//     setState(() {
//       _log += text + "\n";
//       Timer(
//           const Duration(milliseconds: 100),
//           () => _listViewController
//               .jumpTo(_listViewController.position.maxScrollExtent));
//     });
//   }

//   void sendMessage() async {
//     if (_messageController.text.isEmpty) return;
//     try {
//       // Trigger the message event to Pusher
//       pusher.trigger(PusherEvent(
//         channelName: _channelName,
//         eventName: 'message.sent',
//         data: _messageController.text,
//       ));
//       log("Sent message: ${_messageController.text}");
//     } catch (e) {
//       log("Error sending message: $e");
//     }
//   }

//   @override
//   void dispose() {
//     _messageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Message"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 controller: _listViewController,
//                 children: [
//                   Text(_log),
//                 ],
//               ),
//             ),
//             TextField(
//               controller: _messageController,
//               decoration: InputDecoration(
//                 labelText: 'Type a message',
//                 suffixIcon: IconButton(
//                   icon: Icon(Icons.send),
//                   onPressed: sendMessage,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:automoto/screens/chat/audiocall.dart';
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
  List<Message> _messages = [];
  late String _channelName;
  final AuthService authService = AuthService();
  int? _currentUser;
  String userProfileImageUrl =
      'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0'; // Remplacez par l'URL réelle ou par une logique pour obtenir l'image de profil de l'utilisateur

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
        apiKey: 'e4e4cd36b32cce6a4949',
        cluster: 'mt1',
        useTLS: false,
        proxy: 'http://192.168.88.23:6001',
        onEvent: _onEvent,
      );

      await pusher.subscribe(channelName: _channelName);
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
    print('event ${event}');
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
    // pusher.disconnect();
    // pusher.unsubscribe(channelName: _channelName);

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
                      Icons.circle, // Icône en forme de cercle
                      color: Colors.green, // Couleur pour indiquer "en ligne"
                      size: 12, // Taille de l'icône
                    ),
                    SizedBox(width: 4), // Espacement entre l'icône et le texte
                    Text(
                      "En ligne",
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
            onPressed: () {},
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
                final isSentByUser =
                    message.senderId == 1; // Replace with actual user ID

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
                        color:
                            isSentByUser ? Colors.blueAccent : Colors.grey[300],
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
