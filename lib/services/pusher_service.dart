import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

class PusherService {
  late PusherChannelsFlutter _pusher;
  Function(PusherEvent)? _onEventCallback;

  PusherService() {
    _pusher = PusherChannelsFlutter();
  }

  Future<void> initialize({
    required String apiKey,
    required String cluster,
    Function(PusherEvent)? onEvent,
  }) async {
    _onEventCallback = onEvent;

    await _pusher.init(
      apiKey: apiKey,
      cluster: cluster,
      onEvent: _onEventCallback,
    );

    await _pusher.connect();
  }

  Future<void> subscribeToChannel(String channelName) async {
    await _pusher.subscribe(channelName: channelName);
  }

  Future<void> unsubscribeFromChannel(String channelName) async {
    await _pusher.unsubscribe(channelName: channelName);
  }

  void disconnect() {
    _pusher.disconnect();
  }
}
