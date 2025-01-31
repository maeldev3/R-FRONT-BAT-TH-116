// import 'package:pusher_client/pusher_client.dart';

// class PusherService {
//   late PusherClient pusher;
//   late Channel channel;

//   PusherService() {
//     PusherOptions options = PusherOptions(
//       cluster: 'your_cluster',
//       encrypted: true,
//     );

//     pusher = PusherClient(
//       'your_pusher_key',
//       options,
//       enableLogging: true,
//     );

//     _connect();
//   }

//   void _connect() {
//     pusher.connect();
//     channel = pusher.subscribe('calls');

//     channel.bind('App\\Events\\CallEvent', (event) {
//       print('New Call Event: ${event?.data}');
//     });
//   }
// }
