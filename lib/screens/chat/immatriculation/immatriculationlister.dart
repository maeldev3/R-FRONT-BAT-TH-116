import 'dart:convert';

import 'package:automoto/config.dart';
import 'package:automoto/pusher_config.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

import 'dart:ui';

class ImmatriculationListener extends StatefulWidget {
  @override
  _ImmatriculationListenerState createState() =>
      _ImmatriculationListenerState();
}

class _ImmatriculationListenerState extends State<ImmatriculationListener> {
  late PusherChannelsFlutter pusher;
  String? lastImmatReceiver;
  String? lastEventId;
  bool _isConnected = false; // Suivre manuellement l'état de la connexion
  final AuthService authService = AuthService();
  int? currentUser;
  @override
  void initState() {
    super.initState();
    _initializeCurrentUser();
    initPusher();
  } // Récupérer l'ID de l'utilisateur connecté

  Future<void> _initializeCurrentUser() async {
    currentUser = await authService.getUserId();
    setState(() {});
  }

  void initPusher() async {
    pusher = PusherChannelsFlutter.getInstance();

    try {
      if (!_isConnected) {
        await pusher.init(
          apiKey: PusherConfig.apiKey,
          cluster: PusherConfig.cluster,
          useTLS: PusherConfig.useTLS,
          // proxy: PusherConfig.proxyUrl,
          authEndpoint: '${AppConfig.baseUrl}/pusher/auth',
          onEvent: _onEvent,
        );

        // await pusher.subscribe(channelName: "immatriculations");

        await pusher.subscribe(channelName: "immatriculations.${currentUser}");
        await pusher.connect();
        setState(() {
          _isConnected = true; // Mettre à jour l'état de connexion
        });
        debugPrint('Connected to Pusher on immatriculations.${currentUser}');
      } else {
        debugPrint('Already connected to Pusher.');
      }
    } catch (e) {
      print(e);
    }
  }

  void _onEvent(PusherEvent event) {
    // Vérifiez les doublons en utilisant une propriété unique, comme `validated_at`
    if (event.eventName == 'immatriculation.validated') {
      try {
        // final eventData = jsonDecode(
        //     event.data); // Assurez-vous que les données sont décodées
        // final validatedAt = eventData['validated_at'];
        // final user_id = eventData['user_id'];

        // print('user_id $user_id');
        // // Vérifiez si l'événement est un doublon
        // if (lastEventId == validatedAt) {
        //   print("Événement déjà traité : $validatedAt");
        //   return;
        // }

        // // Mettez à jour le dernier événement traité
        // lastEventId = validatedAt;

        // setState(() {
        //   lastImmatReceiver = eventData['immatData']['receiver'];
        // });

        // print('Nouvelle immatriculation validée : $eventData');
        // showImmatModal(eventData['immatData']);
      } catch (e) {
        print('Erreur lors du traitement des données de l\'événement : $e');
      }
    }
  }
  // void _onEvent(PusherEvent event) {
  //   print('event $event');

  //   if (event.eventName == 'immatriculation.validated') {
  //     try {
  //       // Si event.data est un LinkedMap, le convertir en Map<String, dynamic>
  //       print('ok');
  //       final immatData = event.data;
  //       setState(() {
  //         lastImmatReceiver = immatData['receiver'];
  //       });

  //       showImmatModal(immatData);
  //     } catch (e) {
  //       // Si une erreur se produit lors de la décodification des données
  //       print('Error decoding event data: $e');
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/car.jpg', // Chemin de l'image de fond
              fit: BoxFit.cover,
            ),
          ),
          // Blur Effect
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                color: Colors.black.withOpacity(0.4),
              ),
            ),
          ),
          // Main Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Profile Picture with Circular Border
              CircleAvatar(
                radius: screenWidth * 0.2,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: screenWidth * 0.18,
                  backgroundImage: AssetImage(
                      'assets/images/logo.png'), // Chemin de la photo de profil
                ),
              ),
              SizedBox(height: 20),
              // Caller Name
              Text(
                'Jellal',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              SizedBox(height: 5),
              // Call Status
              Text(
                'appel en cours...',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 50),
              // Action Buttons (Row)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildActionButton(
                    icon: Icons.mic_off,
                    label: 'Couper micro',
                    color: Colors.grey,
                    onPressed: () => print('Couper micro'),
                  ),
                  _buildActionButton(
                    icon: Icons.volume_up,
                    label: 'Amplifier',
                    color: Colors.blue,
                    onPressed: () => print('Amplifier'),
                  ),
                  _buildActionButton(
                    icon: Icons.cameraswitch,
                    label: 'Changer Caméra',
                    color: Colors.grey,
                    onPressed: () => print('Changer Caméra'),
                  ),
                  _buildActionButton(
                    icon: Icons.person_add,
                    label: 'Inviter',
                    color: Colors.grey,
                    onPressed: () => print('Inviter'),
                  ),
                ],
              ),
              SizedBox(height: 30),
              // Hang Up Button
              _buildEndCallButton(
                icon: Icons.call_end,
                label: 'REFUSER',
                color: Colors.red,
                onPressed: () => print('Refuser l\'appel'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Reusable Action Button Widget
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
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // End Call Button
  Widget _buildEndCallButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 35),
          ),
          SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  void showImmatModal(Map<String, dynamic> data) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Nouvelle Immatriculation Validée"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Immatriculation : ${data['immatriculation']}"),
              Text("Propriétaire : ${data['owner']}"),
              Text("Date : ${data['date']}"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Fermer"),
            ),
          ],
        );
      },
    );
  }
}
