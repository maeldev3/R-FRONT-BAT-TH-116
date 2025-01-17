// import 'package:pusher_client/pusher_client.dart';

// class WebSocketService {
//   late PusherClient pusher;
//   late Channel channel;

//   WebSocketService() {
//     // Configuration de Pusher
//     pusher = PusherClient(
//       'e4e4cd36b32cce6a4949', // Clé App Key Pusher
//       PusherOptions(
//         cluster: 'mt1', // Cluster
//         wsPort: 6001, // Port WebSocket
//         encrypted: false, // Correspond à la configuration
//         host: '127.0.0.1', // Nom de domaine ou IP de votre serveur Laravel
//       ),
//       enableLogging: true, // Activer les logs pour débogage
//     );

//     // Connexion à Pusher
//     pusher.connect();

//     // Abonnement à un canal
//     channel = pusher.subscribe('test-channel');

//     // Écoute des événements
//     channel.bind('App\\Events\\TestEvent', (PusherEvent? event) {
//       print('Événement reçu : ${event?.data}');
//     });

//     // Gestion des changements d'état de connexion
//     pusher.onConnectionStateChange((state) {
//       print("État de connexion : ${state?.currentState}");
//     });

//     // Gestion des erreurs de connexion
//     pusher.onConnectionError((error) {
//       print("Erreur de connexion : ${error?.message}");
//     });
//   }

//   // Déconnexion et désabonnement
//   void disconnect() {
//     channel.unbind('App\\Events\\TestEvent');
//     pusher.unsubscribe('test-channel');
//     pusher.disconnect();
//   }
// }

// import 'package:pusher_client/pusher_client.dart';

// class WebSocketService {
//   late PusherClient pusher;
//   late Channel channel;

//   WebSocketService() {
//     // Configuration de Pusher
//     pusher = PusherClient(
//       'e4e4cd36b32cce6a4949', // Clé App Key Pusher
//       PusherOptions(
//         cluster: 'mt1', // Cluster
//         wsPort: 6001, // Port WebSocket
//         encrypted: false, // Correspond à la configuration
//         host: '127.0.0.1', // Nom de domaine ou IP de votre serveur Laravel
//       ),
//       enableLogging: true, // Activer les logs pour débogage
//     );

//     // Connexion à Pusher
//     pusher.connect();

//     // Gestion des changements d'état de connexion
//     pusher.onConnectionStateChange((state) {
//       print("État de connexion : ${state?.currentState}");

//       // Une fois connecté, abonnez-vous au canal
//       if (state?.currentState == ConnectionState.connected) {
//         _subscribeToChannel();
//       }
//     });

//     // Gestion des erreurs de connexion
//     pusher.onConnectionError((error) {
//       print("Erreur de connexion : ${error?.message}");
//     });
//   }

//   // Méthode pour s'abonner au canal
//   void _subscribeToChannel() {
//     // Abonnement à un canal
//     channel = pusher.subscribe('test-channel');

//     // Écoute des événements
//     channel.bind('App\\Events\\TestEvent', (PusherEvent? event) {
//       print('Événement reçu : ${event?.data}');
//     });
//   }

//   // Déconnexion et désabonnement
//   void disconnect() {
//     channel.unbind('App\\Events\\TestEvent');
//     pusher.unsubscribe('test-channel');
//     pusher.disconnect();
//   }
// }


// import 'package:pusher_client/pusher_client.dart';

// class WebSocketService {
//   late PusherClient pusher;
//   late Channel channel;

//   WebSocketService() {
//     pusher = PusherClient(
//       'your-app-key',
//       PusherOptions(
//         cluster: 'mt1',
//         wsPort: 6001,
//         encrypted: false,
//         host: '127.0.0.1', // Utilisez '127.0.0.1' pour éviter des problèmes de CORS avec 'localhost'
//       ),
//       enableLogging: true,
//     );

//     pusher.connect();
//     channel = pusher.subscribe('test-channel');

//     channel.bind('App\\Events\\TestEvent', (PusherEvent? event) {
//       print('Événement reçu : ${event?.data}');
//     });

//     pusher.onConnectionStateChange((state) {
//       print("État de connexion : ${state?.currentState}");
//     });

//     pusher.onConnectionError((error) {
//       print("Erreur de connexion : ${error?.message}");
//     });
//   }

//   void disconnect() {
//     channel.unbind('App\\Events\\TestEvent');
//     pusher.unsubscribe('test-channel');
//     pusher.disconnect();
//   }
// }
