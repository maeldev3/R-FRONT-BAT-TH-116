// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

// // Remplacez ces valeurs par les vôtres
// const String API_KEY = 'e4e4cd36b32cce6a4949';
// const String API_CLUSTER = 'mt1';

// class PusherService {
//   static final PusherChannelsFlutter pusher =
//       PusherChannelsFlutter.getInstance();

//   // Fonction de connexion Pusher
//   static Future<void> initializePusher() async {
//     try {
//       // Initialisation de Pusher
//       await pusher.init(
//         apiKey: API_KEY,
//         cluster: API_CLUSTER,
//         // onConnectionStateChange: (state) {
//         //   print('Pusher connection state changed: $state');
//         // },
//         // onError: (error) {
//         //   print('Pusher error: $error');
//         // },
//         // onSubscriptionSucceeded: (channelName) {
//         //   print('Successfully subscribed to channel: $channelName');
//         // },
//         // onEvent: (event) {
//         //   print('Event received: $event');
//         // },
//         // onSubscriptionError: (error) {
//         //   print('Subscription error: $error');
//         // },
//         // onDecryptionFailure: (error) {
//         //   print('Decryption failure: $error');
//         // },
//         // onMemberAdded: (channelName, member) {
//         //   print('Member added to channel: $channelName, Member: $member');
//         // },
//         // onMemberRemoved: (channelName, member) {
//         //   print('Member removed from channel: $channelName, Member: $member');
//         // },
//       );

//       // Abonnement au canal de chat
//       await pusher.subscribe(channelName: 'presence-chatbox');
//       print('Subscribed to presence-chatbox channel.');

//       // Connexion à Pusher
//       await pusher.connect();
//       print('Connected to Pusher.');
//     } catch (e) {
//       print("ERROR: $e");
//     }
//   }

//   // Fonction pour désabonner et déconnecter Pusher
//   static Future<void> disconnectPusher() async {
//     try {
//       await pusher.unsubscribe(channelName: 'presence-chatbox');
//       print('Unsubscribed from presence-chatbox channel.');

//       await pusher.disconnect();
//       print('Disconnected from Pusher.');
//     } catch (e) {
//       print("ERROR: $e");
//     }
//   }
// }

// // void main() {
// //   runApp(MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Pusher Example',
// //       home: Scaffold(
// //         appBar: AppBar(
// //           title: Text('Pusher Channels Flutter'),
// //         ),
// //         body: Center(
// //           child: ElevatedButton(
// //             onPressed: () {
// //               PusherService.initializePusher();
// //             },
// //             child: Text('Connect to Pusher'),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
