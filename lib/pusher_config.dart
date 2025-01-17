class PusherConfig {
  static const String key = String.fromEnvironment('PUSHER_APP_KEY',
      defaultValue: 'e4e4cd36b32cce6a4949');
  static const String cluster =
      String.fromEnvironment('PUSHER_APP_CLUSTER', defaultValue: 'mt1');
  static const bool useTLS =
      bool.fromEnvironment('PUSHER_USE_TLS', defaultValue: true);
  static const String host =
      String.fromEnvironment('PUSHER_HOST', defaultValue: '127.0.0.1');
  static const int port =
      int.fromEnvironment('PUSHER_PORT', defaultValue: 6001);
  static const bool encrypted =
      bool.fromEnvironment('PUSHER_ENCRYPTED', defaultValue: false);
}



// final pusherOptions = PusherOptions(
//   cluster: PusherConfig.cluster,
//   host: PusherConfig.host,
//   port: PusherConfig.port,
//   encrypted: PusherConfig.encrypted,
// );
// final pusherClient = PusherClient(
//   PusherConfig.key,
//   pusherOptions,
//   autoConnect: true,
// );
