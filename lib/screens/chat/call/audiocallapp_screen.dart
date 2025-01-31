// import 'dart:async';
// import 'package:flutter/material.dart';

// class AudioCallApp extends StatefulWidget {
//   final String? imatReceiver;

//   const AudioCallApp({
//     Key? key,
//     required this.imatReceiver,
//   }) : super(key: key);

//   @override
//   State<AudioCallApp> createState() => _AudioCallApp();
// }

// class _AudioCallApp extends State<AudioCallApp> {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primaryColor: Colors.redAccent,
//         scaffoldBackgroundColor: Colors.grey[900],
//         textTheme: const TextTheme(
//           bodyLarge: TextStyle(color: Colors.white), // This was bodyText1
//           bodyMedium: TextStyle(color: Colors.white70), // This was bodyText2
//         ),
//       ),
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
//       body: SafeArea(
//         child: Stack(
//           children: [
//             // Background image for garage theme
//             Positioned.fill(
//               child: Image.asset(
//                 'assets/images/car.jpg', // Replace with a garage-themed image
//                 fit: BoxFit.cover,
//                 color: Colors.black.withOpacity(0.5),
//                 colorBlendMode: BlendMode.darken,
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
//                 'assets/images/logo.png'), // Replace with profile image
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
//                   'assets/images/logo.png'), // Replace with a video frame
//             ),
//             const Positioned(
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
//                 color: Colors.orange,
//                 onPressed: onToggleMic,
//               ),
//               _buildIconButton(
//                 icon: isSpeakerOn ? Icons.volume_up : Icons.volume_off,
//                 label: 'Amplifier',
//                 color: Colors.orange,
//                 onPressed: onToggleSpeaker,
//               ),
//               _buildIconButton(
//                 icon: Icons.cameraswitch,
//                 label: 'Changer\nCaméra',
//                 color: Colors.orange,
//                 onPressed: onChangeCamera,
//               ),
//               _buildIconButton(
//                 icon: Icons.person_add,
//                 label: 'Inviter',
//                 color: Colors.orange,
//                 onPressed: onInviteUser,
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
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
//     required Color color,
//     required VoidCallback onPressed,
//   }) {
//     return Column(
//       children: [
//         IconButton(
//           icon: Icon(icon, color: color, size: 28),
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
import 'package:automoto/models/call.dart';
import 'package:automoto/repositories/call_repository.dart';
import 'package:automoto/screens/chat/media/receivecallaudio_screen.dart';
import 'package:automoto/screens/chat/immatriculation/call_immatriculation.dart';
import 'package:flutter/material.dart';

class AudioCallApp extends StatefulWidget {
  final String receiverImat;

  const AudioCallApp({
    Key? key,
    required this.receiverImat,
  }) : super(key: key);

  @override
  _AudioCallAppState createState() => _AudioCallAppState();
}

class _AudioCallAppState extends State<AudioCallApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _buildAppTheme(),
      home: AudioCallScreen(receiverImat: widget.receiverImat),
    );
  }

  ThemeData _buildAppTheme() {
    return ThemeData(
      primaryColor: Colors.redAccent,
      scaffoldBackgroundColor: Colors.grey[900],
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white70),
      ),
    );
  }
}

class AudioCallScreen extends StatefulWidget {
  final String? receiverImat;

  const AudioCallScreen({Key? key, required this.receiverImat})
      : super(key: key);

  @override
  _AudioCallScreenState createState() => _AudioCallScreenState();
}

class _AudioCallScreenState extends State<AudioCallScreen> {
  bool isMicMuted = false;
  bool isSpeakerOn = false;
  String callDuration = "00:00";
  Timer? callTimer;
  int secondsElapsed = 0;
  final CallRepository _callRepository = CallRepository();

  @override
  void initState() {
    super.initState();
    _initiateCall();
    _startCallTimer();
  }

  @override
  void dispose() {
    callTimer?.cancel();
    super.dispose();
  }

  // Initiate the call and handle errors
  Future<void> _initiateCall() async {
    try {
      final call = Call(
        type: 'audio',
        vehicleRegistration: '',
        receiverId: 1,
        groupId: 1,
        receiverVehicleRegistration: widget.receiverImat!,
      );

      await _callRepository.createCall(call);
      _startCallTimer();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Appel initié avec succès !')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    }
  }

  void _startCallTimer() {
    callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        secondsElapsed++;
        final minutes = (secondsElapsed ~/ 60).toString().padLeft(2, '0');
        final seconds = (secondsElapsed % 60).toString().padLeft(2, '0');
        callDuration = "$minutes:$seconds";
      });
    });
  }

  // Toggle mic and speaker states
  void _toggleMic() => setState(() => isMicMuted = !isMicMuted);
  void _toggleSpeaker() => setState(() => isSpeakerOn = !isSpeakerOn);

  Future<void> _endCall() async {
    // Annuler le timer
    callTimer?.cancel();

    // Vérifier si le widget est toujours monté avant de mettre à jour l'état
    if (!mounted) return;

    if (widget.receiverImat != null) {
      try {
        await _callRepository.endCall(widget.receiverImat!); // Terminer l'appel
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Appel terminé avec succès.')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erreur lors de la terminaison de l\'appel: $e'),
            ),
          );
        }
      }
    }

    // Assurez-vous que le widget est toujours monté avant de naviguer
    if (mounted) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              CallImmatriculationPage(),
          // CallVideoAudioPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            var fadeAnimation = Tween(begin: 0.0, end: 1.0).animate(animation);
            var slideAnimation =
                Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut))
                    .animate(animation);

            return FadeTransition(
              opacity: fadeAnimation,
              child: SlideTransition(position: slideAnimation, child: child),
            );
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            _buildBackgroundImage(),
            Column(
              children: [
                const HeaderSection(),
                const Expanded(child: MainContent()),
                FooterSection(
                  callDuration: callDuration,
                  isMicMuted: isMicMuted,
                  isSpeakerOn: isSpeakerOn,
                  onToggleMic: _toggleMic,
                  onToggleSpeaker: _toggleSpeaker,
                  onEndCall: _endCall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Build background image for call screen
  Widget _buildBackgroundImage() {
    return Positioned.fill(
      child: Image.asset(
        'assets/images/car.jpg',
        fit: BoxFit.cover,
        color: Colors.black.withOpacity(0.5),
        colorBlendMode: BlendMode.darken,
      ),
    );
  }
}

// Header section widget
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
            backgroundImage: AssetImage('assets/images/logo.png'),
          ),
        ],
      ),
    );
  }
}

// Main content section widget with floating video
class MainContent extends StatelessWidget {
  const MainContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('assets/images/logo.png'),
            ),
            const Positioned(
              top: 8,
              right: 8,
              child: Icon(Icons.fullscreen, color: Colors.white),
            ),
          ],
        ),
      ],
    );
  }
}

// Footer section with controls
class FooterSection extends StatelessWidget {
  final String callDuration;
  final bool isMicMuted;
  final bool isSpeakerOn;
  final VoidCallback onToggleMic;
  final VoidCallback onToggleSpeaker;
  final VoidCallback onEndCall;

  const FooterSection({
    Key? key,
    required this.callDuration,
    required this.isMicMuted,
    required this.isSpeakerOn,
    required this.onToggleMic,
    required this.onToggleSpeaker,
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
                onPressed: onToggleMic,
              ),
              _buildIconButton(
                icon: isSpeakerOn ? Icons.volume_up : Icons.volume_off,
                label: 'Amplifier',
                onPressed: onToggleSpeaker,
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
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: Colors.orange, size: 28),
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
