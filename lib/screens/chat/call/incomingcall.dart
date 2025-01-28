import 'package:automoto/pusher_config.dart';
import 'package:automoto/screens/chat/call/videocall_screen.dart';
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

  @override
  void initState() {
    super.initState();
    initPusher();
    _initializeCurrentUser();
  }

  // Récupérer l'ID de l'utilisateur connecté
  Future<void> _initializeCurrentUser() async {
    _currentUser = await authService.getUserId();
    setState(() {});
  }

  Future<void> initPusher() async {
    try {
      pusher = PusherChannelsFlutter.getInstance();

      await pusher.init(
        apiKey: PusherConfig.apiKey,
        cluster: PusherConfig.cluster,
        useTLS: PusherConfig.useTLS,
        proxy: PusherConfig.proxyUrl,
        onEvent: _onEvent,
      );

      await pusher.subscribe(channelName: "channel-call-refused");
      await pusher.connect();
      debugPrint('Connected to Pusher on channel-call-refuse');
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
    } catch (e) {
      debugPrint("Erreur lors de l'envoi de l'appel refusé : $e");
    }
  }

  void _onEvent(PusherEvent event) {
    debugPrint('Event reçu : ${event.eventName}');
    debugPrint('Données de l\'événement : ${event.data}');

    // Vérifiez si l'événement est `call.refused`
    if (event.eventName == 'call.refused') {
      try {
        Future.delayed(Duration(seconds: 1), () {
          Navigator.pop(context); // Retour à l'écran précédent
        });
        final Map<String, dynamic> eventData =
            Map<String, dynamic>.from(event.data);
        debugPrint('Appel refusé : $eventData');
      } catch (e) {
        debugPrint("Erreur lors du traitement de l'événement : $e");
      }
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
