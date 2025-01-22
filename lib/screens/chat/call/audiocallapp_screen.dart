// import 'dart:async';
// import 'package:flutter/material.dart';

// class AudioCallApp extends StatelessWidget {
//   const AudioCallApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: AudioCallScreen(),
//     );
//   }
// }

// class AudioCallScreen extends StatefulWidget {
//   @override
//   _AudioCallScreenState createState() => _AudioCallScreenState();
// }

// class _AudioCallScreenState extends State<AudioCallScreen> {
//   bool isMicMuted = false;
//   bool isSpeakerOn = false;
//   String callDuration = "00:00";
//   Timer? callTimer;
//   int secondsElapsed = 0;

//   @override
//   void initState() {
//     super.initState();
//     startCallTimer();
//   }

//   @override
//   void dispose() {
//     callTimer?.cancel();
//     super.dispose();
//   }

//   void startCallTimer() {
//     callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       setState(() {
//         secondsElapsed++;
//         final minutes = (secondsElapsed ~/ 60).toString().padLeft(2, '0');
//         final seconds = (secondsElapsed % 60).toString().padLeft(2, '0');
//         callDuration = "$minutes:$seconds";
//       });
//     });
//   }

//   void toggleMic() {
//     setState(() {
//       isMicMuted = !isMicMuted;
//     });
//   }

//   void toggleSpeaker() {
//     setState(() {
//       isSpeakerOn = !isSpeakerOn;
//     });
//   }

//   void changeCamera() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Changement de caméra...")),
//     );
//   }

//   void inviteUser() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Invitation envoyée.")),
//     );
//   }

//   void endCall() {
//     callTimer?.cancel();
//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // Background Image
//             Positioned.fill(
//               child: Image.asset(
//                 'assets/images/car.jpg', // Remplacez par votre image
//                 fit: BoxFit.cover,
//               ),
//             ),
//             Column(
//               children: [
//                 const HeaderSection(),
//                 const Expanded(child: MainContent()),
//                 FooterSection(
//                   callDuration: callDuration,
//                   isMicMuted: isMicMuted,
//                   isSpeakerOn: isSpeakerOn,
//                   onToggleMic: toggleMic,
//                   onToggleSpeaker: toggleSpeaker,
//                   onChangeCamera: changeCamera,
//                   onInviteUser: inviteUser,
//                   onEndCall: endCall,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class HeaderSection extends StatelessWidget {
//   const HeaderSection({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           CircleAvatar(
//             radius: 24,
//             backgroundImage: AssetImage(
//                 'assets/images/logo.png'), // Remplacez par l'image de profil
//           ),
//         ],
//       ),
//     );
//   }
// }

// class MainContent extends StatelessWidget {
//   const MainContent({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         // Floating small video
//         Stack(
//           children: [
//             CircleAvatar(
//               radius: 70,
//               backgroundImage: AssetImage(
//                   'assets/images/logo.png'), // Remplacez par la vidéo
//             ),
//             Positioned(
//               top: 8,
//               right: 8,
//               child: Icon(
//                 Icons.fullscreen,
//                 color: Colors.white,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class FooterSection extends StatelessWidget {
//   final String callDuration;
//   final bool isMicMuted;
//   final bool isSpeakerOn;
//   final VoidCallback onToggleMic;
//   final VoidCallback onToggleSpeaker;
//   final VoidCallback onChangeCamera;
//   final VoidCallback onInviteUser;
//   final VoidCallback onEndCall;

//   const FooterSection({
//     Key? key,
//     required this.callDuration,
//     required this.isMicMuted,
//     required this.isSpeakerOn,
//     required this.onToggleMic,
//     required this.onToggleSpeaker,
//     required this.onChangeCamera,
//     required this.onInviteUser,
//     required this.onEndCall,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               _buildIconButton(
//                 icon: isMicMuted ? Icons.mic_off : Icons.mic,
//                 label: 'Couper\nmicro',
//                 onPressed: onToggleMic,
//               ),
//               _buildIconButton(
//                 icon: isSpeakerOn ? Icons.volume_up : Icons.volume_off,
//                 label: 'Amplifier',
//                 onPressed: onToggleSpeaker,
//               ),
//               _buildIconButton(
//                 icon: Icons.cameraswitch,
//                 label: 'Changer\nCaméra',
//                 onPressed: onChangeCamera,
//               ),
//               _buildIconButton(
//                 icon: Icons.person_add,
//                 label: 'Inviter',
//                 onPressed: onInviteUser,
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           // Hangup Button
//           ElevatedButton(
//             onPressed: onEndCall,
//             style: ElevatedButton.styleFrom(
//               shape: const CircleBorder(),
//               backgroundColor: Colors.red,
//               padding: const EdgeInsets.all(16),
//             ),
//             child: const Icon(Icons.call_end, color: Colors.white, size: 32),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             callDuration,
//             style: const TextStyle(color: Colors.white, fontSize: 16),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildIconButton({
//     required IconData icon,
//     required String label,
//     required VoidCallback onPressed,
//   }) {
//     return Column(
//       children: [
//         IconButton(
//           icon: Icon(icon, color: Colors.white, size: 28),
//           onPressed: onPressed,
//         ),
//         Text(
//           label,
//           textAlign: TextAlign.center,
//           style: const TextStyle(color: Colors.white, fontSize: 12),
//         ),
//       ],
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';

class AudioCallApp extends StatelessWidget {
  const AudioCallApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.redAccent,
        scaffoldBackgroundColor: Colors.grey[900],
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white), // This was bodyText1
          bodyMedium: TextStyle(color: Colors.white70), // This was bodyText2
        ),
      ),
      home: AudioCallScreen(),
    );
  }
}

class AudioCallScreen extends StatefulWidget {
  @override
  _AudioCallScreenState createState() => _AudioCallScreenState();
}

class _AudioCallScreenState extends State<AudioCallScreen> {
  bool isMicMuted = false;
  bool isSpeakerOn = false;
  String callDuration = "00:00";
  Timer? callTimer;
  int secondsElapsed = 0;

  @override
  void initState() {
    super.initState();
    startCallTimer();
  }

  @override
  void dispose() {
    callTimer?.cancel();
    super.dispose();
  }

  void startCallTimer() {
    callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        secondsElapsed++;
        final minutes = (secondsElapsed ~/ 60).toString().padLeft(2, '0');
        final seconds = (secondsElapsed % 60).toString().padLeft(2, '0');
        callDuration = "$minutes:$seconds";
      });
    });
  }

  void toggleMic() {
    setState(() {
      isMicMuted = !isMicMuted;
    });
  }

  void toggleSpeaker() {
    setState(() {
      isSpeakerOn = !isSpeakerOn;
    });
  }

  void changeCamera() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Changement de caméra...")),
    );
  }

  void inviteUser() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Invitation envoyée.")),
    );
  }

  void endCall() {
    callTimer?.cancel();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Background image for garage theme
            Positioned.fill(
              child: Image.asset(
                'assets/images/car.jpg', // Replace with a garage-themed image
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.5),
                colorBlendMode: BlendMode.darken,
              ),
            ),
            Column(
              children: [
                const HeaderSection(),
                const Expanded(child: MainContent()),
                FooterSection(
                  callDuration: callDuration,
                  isMicMuted: isMicMuted,
                  isSpeakerOn: isSpeakerOn,
                  onToggleMic: toggleMic,
                  onToggleSpeaker: toggleSpeaker,
                  onChangeCamera: changeCamera,
                  onInviteUser: inviteUser,
                  onEndCall: endCall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HeaderSection extends StatelessWidget {
  const HeaderSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage(
                'assets/images/logo.png'), // Replace with profile image
          ),
        ],
      ),
    );
  }
}

class MainContent extends StatelessWidget {
  const MainContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Floating small video
        Stack(
          children: [
            CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage(
                  'assets/images/logo.png'), // Replace with a video frame
            ),
            const Positioned(
              top: 8,
              right: 8,
              child: Icon(
                Icons.fullscreen,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class FooterSection extends StatelessWidget {
  final String callDuration;
  final bool isMicMuted;
  final bool isSpeakerOn;
  final VoidCallback onToggleMic;
  final VoidCallback onToggleSpeaker;
  final VoidCallback onChangeCamera;
  final VoidCallback onInviteUser;
  final VoidCallback onEndCall;

  const FooterSection({
    Key? key,
    required this.callDuration,
    required this.isMicMuted,
    required this.isSpeakerOn,
    required this.onToggleMic,
    required this.onToggleSpeaker,
    required this.onChangeCamera,
    required this.onInviteUser,
    required this.onEndCall,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildIconButton(
                icon: isMicMuted ? Icons.mic_off : Icons.mic,
                label: 'Couper\nmicro',
                color: Colors.orange,
                onPressed: onToggleMic,
              ),
              _buildIconButton(
                icon: isSpeakerOn ? Icons.volume_up : Icons.volume_off,
                label: 'Amplifier',
                color: Colors.orange,
                onPressed: onToggleSpeaker,
              ),
              _buildIconButton(
                icon: Icons.cameraswitch,
                label: 'Changer\nCaméra',
                color: Colors.orange,
                onPressed: onChangeCamera,
              ),
              _buildIconButton(
                icon: Icons.person_add,
                label: 'Inviter',
                color: Colors.orange,
                onPressed: onInviteUser,
              ),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onEndCall,
            style: ElevatedButton.styleFrom(
              shape: const CircleBorder(),
              backgroundColor: Colors.red,
              padding: const EdgeInsets.all(16),
            ),
            child: const Icon(Icons.call_end, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 8),
          Text(
            callDuration,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: color, size: 28),
          onPressed: onPressed,
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}
