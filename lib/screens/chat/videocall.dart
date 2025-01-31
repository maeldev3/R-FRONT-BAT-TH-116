// import 'package:flutter/material.dart';
// import 'package:agora_rtc_engine/agora_rtc_engine.dart';

// class VideoCallScreen extends StatefulWidget {
//   final String channelName;
//   final String appId;
//   final String token;

//   const VideoCallScreen({
//     Key? key,
//     required this.channelName,
//     required this.appId,
//     required this.token,
//   }) : super(key: key);

//   @override
//   State<VideoCallScreen> createState() => _VideoCallScreenState();
// }

// class _VideoCallScreenState extends State<VideoCallScreen> {
//   late AgoraRtcEngine _engine;
//   bool _localUserJoined = false;

//   @override
//   void initState() {
//     super.initState();
//     _initializeAgora();
//   }

//   Future<void> _initializeAgora() async {
//     // Initialiser Agora SDK
//     _engine = createAgoraRtcEngine();
//     await _engine.initialize(RtcEngineContext(appId: widget.appId));

//     // Activer la vidéo
//     await _engine.enableVideo();

//     // Joindre le canal
//     _engine.registerEventHandler(
//       RtcEngineEventHandler(
//         onJoinChannelSuccess: (channel, uid, elapsed) {
//           setState(() {
//             _localUserJoined = true;
//           });
//         },
//         onUserJoined: (uid, elapsed) {
//           print('Remote user $uid joined');
//         },
//       ),
//     );

//     await _engine.joinChannel(
//       token: widget.token,
//       channelId: widget.channelName,
//       uid: 0,
//       options: const ChannelMediaOptions(),
//     );
//   }

//   @override
//   void dispose() {
//     _engine.leaveChannel();
//     _engine.release();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Video Call'),
//       ),
//       body: Stack(
//         children: [
//           // Vue vidéo de l'utilisateur distant
//           AgoraVideoView(
//             controller: VideoViewController.remote(
//               rtcEngine: _engine,
//               canvas: const VideoCanvas(uid: 1),
//               connection: const RtcConnection(channelId: 'test'),
//             ),
//           ),
//           // Vue vidéo de l'utilisateur local (en superposition)
//           if (_localUserJoined)
//             Positioned(
//               bottom: 10,
//               right: 10,
//               child: SizedBox(
//                 width: 120,
//                 height: 160,
//                 child: AgoraVideoView(
//                   controller: VideoViewController(
//                     rtcEngine: _engine,
//                     canvas: const VideoCanvas(uid: 0),
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class VideoCallScreen extends StatelessWidget {
  final String callerName;
  final String callerImage;

  const VideoCallScreen({
    Key? key,
    required this.callerName,
    required this.callerImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Affichage plein écran du flux vidéo de l'appelant
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(callerImage),
                fit: BoxFit.cover,
                onError: (exception, stackTrace) {
                  print('Erreur lors du chargement de l\'image');
                },
              ),
            ),
          ),

          // Aperçu de la caméra locale
          Positioned(
            top: 40,
            right: 20,
            child: Container(
              width: 100,
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white, width: 2),
                image: const DecorationImage(
                  image: AssetImage('assets/local_camera_preview.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Informations sur l'appelant
          Positioned(
            bottom: 140,
            left: 20,
            right: 20,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  callerName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Calling...",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),

          // Contrôles de l'appel
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Couper/Ajouter le micro
                _buildControlButton(
                  icon: Icons.mic,
                  backgroundColor: Colors.green,
                  onPressed: () {
                    print("Microphone activé/désactivé");
                  },
                ),
                // Raccrocher l'appel
                _buildControlButton(
                  icon: Icons.call_end,
                  backgroundColor: Colors.red,
                  onPressed: () {
                    print("Appel terminé");
                    Navigator.pop(context);
                  },
                ),
                // Basculer la caméra
                _buildControlButton(
                  icon: Icons.switch_camera,
                  backgroundColor: Colors.blue,
                  onPressed: () {
                    print("Caméra basculée");
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget pour un bouton de contrôle
  Widget _buildControlButton({
    required IconData icon,
    required Color backgroundColor,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: CircleAvatar(
        radius: 30,
        backgroundColor: backgroundColor,
        child: Icon(
          icon,
          color: Colors.white,
          size: 28,
        ),
      ),
    );
  }
}
