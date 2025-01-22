class PusherConfig {
  // Load configuration values from environment variables with sensible defaults.
  static const String apiKey = String.fromEnvironment(
    'PUSHER_APP_KEY',
    defaultValue: 'e4e4cd36b32cce6a4949',
  );
  static const String cluster = String.fromEnvironment(
    'PUSHER_APP_CLUSTER',
    defaultValue: 'mt1',
  );
  static const bool useTLS = bool.fromEnvironment(
    'PUSHER_USE_TLS',
    defaultValue: true,
  );
  static const String host = String.fromEnvironment(
    'PUSHER_HOST',
    defaultValue: '192.168.88.23',
  );
  static const int port = int.fromEnvironment(
    'PUSHER_PORT',
    defaultValue: 6001,
  );
  static const bool encrypted = bool.fromEnvironment(
    'PUSHER_ENCRYPTED',
    defaultValue: false,
  );

  // Return the proxy URL based on host and port.
  static String get proxyUrl =>
      '${useTLS ? "https" : "http"}://$host:$port/laravel-websockets';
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
