// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

// class SignallingService {
//   static final SignallingService _instance = SignallingService._internal();

//   factory SignallingService() => _instance;

//   late PusherChannelsFlutter pusher;

//   SignallingService._internal() {
//     pusher = PusherChannelsFlutter.getInstance();
//   }

//   /// Initialisation de Pusher avec les clés et paramètres requis
//   Future<void> initPusher({
//     required String apiKey,
//     required String cluster,
//     void Function(PusherEvent)? onEvent,
//   }) async {
//     try {
//       await pusher.init(
//         apiKey: apiKey,
//         cluster: cluster,
//         onEvent: onEvent ??
//             (event) {
//               print('Pusher Event: ${event.eventName}, Data: ${event.data}');
//             },
//       );
//       await pusher.connect();
//       print('Pusher connecté avec succès.');
//     } catch (e) {
//       print('Erreur lors de l\'initialisation de Pusher : $e');
//     }
//   }

//   /// Souscription à un canal
//   Future<void> subscribeToChannel(String channelName) async {
//     try {
//       // await pusher.subscribe(channelName);
//       print('Souscrit au canal : $channelName');
//     } catch (e) {
//       print('Erreur lors de la souscription au canal : $e');
//     }
//   }

//   /// Envoi d'un événement à un canal
//   Future<void> sendEvent({
//     required String channelName,
//     required String eventName,
//     required Map<String, dynamic> data,
//   }) async {
//     try {
//       // await pusher.trigger(channelName, eventName, data);
//       print('Événement envoyé : $eventName à $channelName avec $data');
//     } catch (e) {
//       print('Erreur lors de l\'envoi de l\'événement : $e');
//     }
//   }

//   /// Déconnexion et nettoyage
//   Future<void> disconnect() async {
//     try {
//       await pusher.disconnect();
//       print('Pusher déconnecté.');
//     } catch (e) {
//       print('Erreur lors de la déconnexion : $e');
//     }
//   }
// // }

// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

// class SignallingService {
//   static final SignallingService _instance = SignallingService._internal();

//   factory SignallingService() => _instance;

//   late PusherChannelsFlutter pusher;

//   SignallingService._internal() {
//     pusher = PusherChannelsFlutter.getInstance();
//   }

//   Future<void> initPusher({
//     required String apiKey,
//     required String cluster,
//     required String callerId,
//     void Function(String, dynamic)? onCallEvent,
//   }) async {
//     try {
//       await pusher.init(
//         apiKey: apiKey,
//         cluster: cluster,
//         onEvent: (event) {
//           print('Pusher Event: ${event.eventName}, Data: ${event.data}');
//           final eventData = event.data;
//           final eventName = event.eventName;

//           if (onCallEvent != null) {
//             onCallEvent(eventName, eventData);
//           }
//         },
//       );

//       await pusher.connect();
//       // await pusher.subscribe("private-video-call-$callerId");
//       print(
//           'Pusher connecté et souscrit au canal : private-video-call-$callerId');
//     } catch (e) {
//       print('Erreur lors de l\'initialisation de Pusher : $e');
//     }
//   }

//   Future<void> sendEvent({
//     required String channelName,
//     required String eventName,
//     required Map<String, dynamic> data,
//   }) async {
//     try {
//       // await pusher.trigger(channelName, eventName, data);
//       print('Événement envoyé : $eventName à $channelName');
//     } catch (e) {
//       print('Erreur lors de l\'envoi de l\'événement : $e');
//     }
//   }

//   Future<void> disconnect() async {
//     try {
//       await pusher.disconnect();
//       print('Pusher déconnecté.');
//     } catch (e) {
//       print('Erreur lors de la déconnexion : $e');
//     }
//   }
// }
