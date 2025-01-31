import 'dart:convert';

import 'package:automoto/config.dart';
import 'package:automoto/pusher_config.dart';
import 'package:automoto/screens/chat/call/videocall_screen.dart';
import 'package:automoto/screens/chat/media/receivecallvideo.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:automoto/src/get_user_media_sample.dart';
import 'package:flutter/material.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import 'package:automoto/api/api_conversations.dart';

class IncomingCallScreen extends StatefulWidget {
  final String? imatReceiver;

  const IncomingCallScreen({
    Key? key,
    required this.imatReceiver,
  }) : super(key: key);

  @override
  State<IncomingCallScreen> createState() => _IncomingCallScreen();
}

class _IncomingCallScreen extends State<IncomingCallScreen> {
// class IncomingCallScreen extends StatelessWidget {
  final String imat = "";
  late final PusherChannelsFlutter pusher;
  final ApiConversations _apiConversations = ApiConversations();
  final AuthService authService = AuthService();
  int? _currentUser;
  bool _isConnected = false; // Suivre manuellement l'état de la connexion
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    initPusher();
    _initializeCurrentUser();
  }

  @override
  void dispose() {
    // Cancel any active streams or operations here
    _isDisposed = true;
    super.dispose();
  }

  // Récupérer l'ID de l'utilisateur connecté
  Future<void> _initializeCurrentUser() async {
    _currentUser = await authService.getUserId();
    setState(() {});
  }

  Future<void> initPusher() async {
    try {
      pusher = PusherChannelsFlutter.getInstance();
      if (!_isConnected) {
        await pusher.init(
          apiKey: PusherConfig.apiKey,
          cluster: PusherConfig.cluster,
          useTLS: PusherConfig.useTLS,
          authEndpoint: '${AppConfig.baseUrl}/pusher/auth',
          onEvent: _onEvent,
        );

        // await pusher.subscribe(channelName: "immatriculations.1");
        await pusher.subscribe(channelName: "channel-call-refused");
        await pusher.subscribe(channelName: "webrtc-signaling.1");
        // await pusher.subscribe(
        //     channelName: "webrtc-signaling.${_currentUser.toString()}");

        await pusher.connect();
        setState(() {
          _isConnected = true; // Mettre à jour l'état de connexion
        });
        // debugPrint('Connected to Pusher on channel-call-refuse');
      } else {
        debugPrint('Already connected to Pusher.');
      }
    } catch (e) {
      debugPrint("Erreur d'initialisation Pusher : $e");
    }
  }

  Future<void> callrefused(
      String callId, String callerId, String receiverId) async {
    final data = {
      'call_id': callId,
      'caller_id': callerId,
      'receiver_id': receiverId,
    };

    try {
      await _apiConversations.callrefused(data); // Requête au backend
      debugPrint("Appel refusé envoyé avec succès");
      resetPusher();
    } catch (e) {
      debugPrint("Erreur lors de l'envoi de l'appel refusé : $e");
    }
  }

  Future<void> _onEvent(PusherEvent event) async {
    print('event incomming $event');
    if (event.eventName == 'call.accepted') {
      print('call accepted');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ReceiveCallVideo(
            isCaller: true,
            userId: _currentUser.toString(),
            peerId: "1",
          ),
        ),
      );
    }

    if (event.eventName == 'webrtc.signal') {
      print('webrtc.signal');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ReceiveCallVideo(
            isCaller: true,
            userId: _currentUser.toString(),
            peerId: "1",
          ),
        ),
      );
    }

    // Vérifiez si l'événement est `call.refused`
    if (event.eventName == 'call.refused') {
      try {
        debugPrint('Event recu incomming call refused: ${event.eventName}');

        Future.delayed(Duration(seconds: 1), () {
          if (mounted && Navigator.canPop(context)) {
            Navigator.pop(context); // Retour à l'écran précédent
          } else {
            debugPrint(
                "Ne peut pas revenir en arrière, la pile de navigation est vide.");
          }
        });

        // Vérifiez et parsez le JSON si nécessaire
        final dynamic rawData = event.data;
        Map<String, dynamic> eventData;

        if (rawData is String) {
          eventData = json.decode(rawData) as Map<String, dynamic>;
        } else if (rawData is Map) {
          eventData = rawData.cast<String, dynamic>();
        } else {
          throw FormatException('Format de données inattendu : $rawData');
        }

        // debugPrint('Appel refusé : $eventData');
      } catch (e, stackTrace) {
        // debugPrint("Erreur lors du traitement de l'événement : $e");
        debugPrint(stackTrace.toString());
      }
    }
  }

  /// **Réinitialisation de Pusher après un refus/acceptation**
  Future<void> resetPusher() async {
    try {
      if (_isConnected) {
        await pusher.unsubscribe(channelName: "immatriculations.$_currentUser");
        await pusher.unsubscribe(channelName: "channel-call-refused");
        await pusher.disconnect();
        _isConnected = false;
      }
      // initPusher();
      debugPrint("Pusher réinitialisé.");
    } catch (e) {
      debugPrint("Erreur lors de la réinitialisation de Pusher : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/car.jpg', // Remplacez avec le chemin de votre image
              fit: BoxFit.cover,
            ),
          ),
          // Background Blur
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.3),
            ),
          ),
          // Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Profile Picture
              CircleAvatar(
                radius: 80,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 75,
                  backgroundImage: AssetImage(
                      'assets/images/logo.png'), // Remplacez par votre image
                ),
              ),
              SizedBox(height: 20),
              // Caller Name
              Text(
                'Mael dev ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              SizedBox(height: 5),
              // Incoming Call Text
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.videocam, color: Colors.grey),
                  SizedBox(width: 5),
                  Text(
                    'appel vidéo entrant',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Audio Button
                  _buildActionButton(
                    icon: Icons.phone,
                    label: 'AUDIO',
                    color: Colors.green,
                    onPressed: () {
                      print('Audio Call');
                      Navigator.push(
                        context,

                        // MaterialPageRoute(
                        //     builder: (context) => AudioCallApp(
                        //         receiverImat: widget.imatReceiver!)),

                        MaterialPageRoute(
                            builder: (context) => GetUserMediaSample(
                                  onCall: () => _makeCall,
                                )),
                      );
                    },
                  ),
                  // Refuse Button
                  _buildActionButton(
                    icon: Icons.phone_disabled,
                    label: 'REFUSER',
                    color: Colors.red,
                    onPressed: () async {
                      print('Call Refused');
                      await callrefused('1', _currentUser.toString(), "1");
                      Future.delayed(Duration(seconds: 1), () {
                        Navigator.pop(context); // Retour à l'écran précédent
                      });
                    },
                  ),
                  // Video Button
                  _buildActionButton(
                    icon: Icons.videocam,
                    label: 'VIDEO',
                    color: Colors.blue,
                    onPressed: () {
                      print('Video Call');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => VideoCallScreen()),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  _makeCall() {}
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onPressed,
          child: Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
        ),
        SizedBox(height: 10),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
