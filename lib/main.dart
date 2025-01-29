// import 'package:automoto/screens/auth/verify_code_screen.dart';
// import 'package:automoto/screens/vehicle_screen.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import './widgets/bottom_navigation_bar.dart';
// import './widgets/app_bar_widget.dart';
// import './widgets/drawer_widget.dart';
// import './screens/auth/login_screen.dart'; // Assurez-vous d'importer votre écran de connexion

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();

//   if (WebRTC.platformIsDesktop) {
//     debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
//   } else if (WebRTC.platformIsAndroid) {
//     //startForegroundService();
//   }

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Auto Moto',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const SplashScreen(),
//     );
//   }
// }

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder(
//       future: _checkLoginStatus(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         } else {
//           // if (snapshot.data == true) {
//           //   return const HomeScreen();
//           // } else {
//           //   if(snapshot.data == 'client'){
//           //     // return const VerifyCodeScreen(snapshot?.data['email']);
//           //   }else{
//           //      return const LoginPage();
//           //   }
//           // }
//           print('snapshot ${snapshot.data}');

//           if (snapshot.hasData) {
//             final data = snapshot.data!;
//             print('data $data');
//             if (data['token'] != null) {
//               // Si l'utilisateur est connecté
//               return const HomeScreen();
//             } else {
//               // Si l'utilisateur n'est pas connecté, vérifier 'client'
//               if (data['step'] != null) {
//                 return VerifyCodeScreen(email: data['email']!);
//               } else {
//                 return const LoginPage();
//                 // VehicleScreen
//               }
//             }
//           } else {
//             // Si aucun data n'est disponible
//             return VehicleScreen();
//             // return VerifyCodeScreen(email: snapshot.data['email']!);
//           }
//         }
//       },
//     );
//   }

//   Future<Map<String, String?>> _checkLoginStatus() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString('token');
//     String? step = prefs.getString('step');
//     String? email = prefs.getString('email');

//     // Retourner un Map avec les données de l'utilisateur
//     return {
//       'token': token,
//       'step': step,
//       'email': email,
//     };
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const AppBarWidget(), // Remplacez par votre widget personnalisé
//       drawer: const DrawerWidget(), // Remplacer le Drawer par votre widget
//       body: const BottomNavigationBarWidget(), // Utilisation de votre widget
//     );
//   }
// // }
// import 'dart:convert';

// import 'package:automoto/pusher_config.dart';
// import 'package:automoto/screens/auth/verify_code_screen.dart';
// import 'package:automoto/screens/vehicle_screen.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import './widgets/bottom_navigation_bar.dart';
// import './widgets/app_bar_widget.dart';
// import './widgets/drawer_widget.dart';
// import './screens/auth/login_screen.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Assurez-vous de configurer la plateforme WebRTC
//   if (WebRTC.platformIsDesktop) {
//     debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
//   }

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Auto Moto',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const SplashScreen(),
//     );
//   }
// }

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<Map<String, String?>>(
//       future: _checkLoginStatus(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         } else if (snapshot.hasData) {
//           final data = snapshot.data!;
//           if (data['token'] != null) {
//             return const HomeScreen();
//           } else if (data['step'] != null && data['email'] != null) {
//             return VerifyCodeScreen(email: data['email']!);
//           } else {
//             return const LoginPage();
//           }
//         } else {
//           // En cas d'erreur ou d'absence de données
//           return const VehicleScreen();
//         }
//       },
//     );
//   }

//   Future<Map<String, String?>> _checkLoginStatus() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     return {
//       'token': prefs.getString('token'),
//       'step': prefs.getString('step'),
//       'email': prefs.getString('email'),
//     };
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final PusherService _pusherService = PusherService();

//   @override
//   void initState() {
//     super.initState();
//     _initializePusher();
//   }

//   Future<void> _initializePusher() async {
//     await _pusherService.init();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const AppBarWidget(),
//       drawer: const DrawerWidget(),
//       body: const BottomNavigationBarWidget(),
//     );
//   }
// }

// class PusherService {
//   late final PusherChannelsFlutter pusher;
//   String? lastEventId;

//   PusherService() {
//     pusher = PusherChannelsFlutter.getInstance();
//   }

//   Future<void> init() async {
//     try {
//       await pusher.init(
//         apiKey: PusherConfig.apiKey,
//         cluster: PusherConfig.cluster,
//         useTLS: PusherConfig.useTLS,
//         proxy: PusherConfig.proxyUrl,
//         onEvent: _onEvent,
//       );

//       await pusher.subscribe(channelName: "immatriculations");
//       await pusher.connect();
//     } catch (e) {
//       debugPrint("Erreur d'initialisation Pusher : $e");
//     }
//   }

//   void _onEvent(PusherEvent event) {
//     if (event.eventName == 'immatriculation.validated') {
//       try {
//         print('event $event');
//         final eventData = jsonDecode(event.data);
//         final validatedAt = eventData['immatData']['validated_at'];

//         // Éviter de traiter un événement en double
//         if (lastEventId == validatedAt) {
//           debugPrint("Événement déjà traité : $validatedAt");
//           return;
//         }

//         lastEventId = validatedAt;
//         debugPrint('Nouvelle immatriculation validée : $eventData');
//         // TODO: Implémentez showImmatModal ici
//       } catch (e) {
//         debugPrint('Erreur lors du traitement de l\'événement : $e');
//       }
//     }
//   }
// // }

import 'dart:convert';
import 'package:automoto/api/api_conversations.dart';
import 'package:automoto/config.dart';
import 'package:automoto/pusher_config.dart';
import 'package:automoto/screens/auth/verify_code_screen.dart';
import 'package:automoto/screens/chat/media/receivecallaudio_screen.dart';
import 'package:automoto/screens/chat/media/receivecallvideo.dart';
import 'package:automoto/screens/vehicle_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import './widgets/bottom_navigation_bar.dart';
import './widgets/app_bar_widget.dart';
import './widgets/drawer_widget.dart';
import './screens/auth/login_screen.dart';
import 'package:automoto/services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Assurez-vous de configurer la plateforme WebRTC
  if (WebRTC.platformIsDesktop) {
    debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auto Moto',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      navigatorKey: navigatorKey, // Associer la clé ici

      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, String?>>(
      future: _checkLoginStatus(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasData) {
          final data = snapshot.data!;
          if (data['token'] != null) {
            return const HomeScreen();
          } else if (data['step'] != null && data['email'] != null) {
            return VerifyCodeScreen(email: data['email']!);
          } else {
            return const LoginPage();
          }
        } else {
          // En cas d'erreur ou d'absence de données
          return const VehicleScreen();
        }
      },
    );
  }

  Future<Map<String, String?>> _checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return {
      'token': prefs.getString('token'),
      'step': prefs.getString('step'),
      'email': prefs.getString('email'),
    };
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PusherService _pusherService = PusherService();
  final AuthService authService = AuthService();

  int? _currentUser;

  @override
  void initState() {
    super.initState();
    _initializePusher();
  }

  Future<void> _initializePusher() async {
    // Attendre que l'ID de l'utilisateur soit récupéré avant de lancer Pusher
    await _initializeCurrentUser();
    await _pusherService.init(_currentUser); // Passer _currentUser à Pusher
  }

  // Récupérer l'ID de l'utilisateur connecté
  Future<void> _initializeCurrentUser() async {
    _currentUser = await authService.getUserId();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(),
      drawer: const DrawerWidget(),
      body: _currentUser == null
          ? const Center(child: CircularProgressIndicator())
          : const BottomNavigationBarWidget(),
    );
  }
}

class PusherService {
  late final PusherChannelsFlutter pusher;
  String? lastEventId;
  int? _currentUser;
  final ApiConversations _apiConversations = ApiConversations();
  bool _isConnected = false; // Suivre manuellement l'état de la connexion

  PusherService() {
    pusher = PusherChannelsFlutter.getInstance();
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

  Future<void> init(int? currentUser) async {
    _currentUser = currentUser;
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
        await pusher.subscribe(channelName: "channel-call-refused");

        await pusher.connect();
        _isConnected = true; // Mettre à jour l'état de connexion
        debugPrint('Connected to Pusher on immatriculations.${currentUser}');
      } else {
        debugPrint('Already connected to Pusher.');
      }
    } catch (e) {
      debugPrint("Erreur d'initialisation Pusher : $e");
    }
  }

  Future<void> _onEvent(PusherEvent event) async {
    debugPrint('Event reçu main: ${event.eventName}');
    // final Map<String, dynamic> data = Map<String, dynamic>.from(event.data);

    if (event.eventName == 'immatriculation.validated') {
      try {
        // Déclaration de la variable pour les données décodées
        Map<String, dynamic> data;

        // Vérifie si event.data est déjà un Map
        if (event.data is Map) {
          data = Map<String, dynamic>.from(event.data);
        }
        // Si event.data est une chaîne, tente de la décoder
        else if (event.data is String) {
          data = jsonDecode(event.data);
        } else {
          throw Exception(
              'Unsupported event data type: ${event.data.runtimeType}');
        }

        // print('data $data');
        // final validatedAt = data['validated_at'];
        // // final userId = data['user_id'];
        // final userId = data['user_id'].toString();
        // final senderId = data['sender_id'].toString();

        // if (validatedAt == null) {
        //   debugPrint("Données invalides ou manquantes : $data");
        //   return;
        // }

        // if (lastEventId == validatedAt) {
        //   debugPrint("Événement déjà traité : $validatedAt");
        //   return;
        // }

        // lastEventId = validatedAt;
        // print('_currentUser $_currentUser');
        // print('userId $userId');

        // // Vérifiez que _currentUser est non nul avant la comparaison
        // // if (_currentUser != null && _currentUser == userId) {
        // if (_currentUser != null && _currentUser == int.parse(userId)) {
        //   _showImmatModal(
        //       MyApp.navigatorKey.currentContext!, data, _currentUser);
        // }
        final context = MyApp.navigatorKey.currentContext;
        if (context != null) {
          // showSimpleDialog(context);
          showCallDialog(context, "mael", "AA-123BB", _currentUser,
              data['user_id'].toString());
        }
      } catch (e) {
        debugPrint("Erreur lors du traitement de l'événement : $e");
      }
    }

    if (event.eventName == 'call.refused') {
      print('call refused main');
      final currentContext = MyApp.navigatorKey.currentContext;
      if (currentContext != null && Navigator.canPop(currentContext)) {
        Navigator.pop(currentContext); // Ferme le modal
      }
    }
  }

  void showCallDialog(BuildContext context, String name, String immatriculation,
      _currentUser, user_id) {
    String imageUrl =
        "https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0";
    showDialog(
      context: context,
      builder: (context) => Dialog(
        insetPadding: EdgeInsets.all(0), // Utilise tout l'écran
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.zero, // Coins carrés pour un effet plein écran
        ),
        elevation: 10,
        backgroundColor: Colors.white,
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween, // Espacement entre les éléments
          children: [
            // Image et informations
            Expanded(
              flex: 3, // Prendre plus d'espace en haut
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Image du contact avec cercle professionnel
                    CircleAvatar(
                      radius: 60, // Plus grand pour une meilleure visibilité
                      backgroundImage: NetworkImage(imageUrl),
                      onBackgroundImageError: (_, __) =>
                          Icon(Icons.person, size: 60, color: Colors.grey),
                    ),
                    SizedBox(height: 20),
                    // Nom et immatriculation
                    Text(name,
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text(
                      immatriculation,
                      style: TextStyle(fontSize: 20, color: Colors.grey),
                    ),
                    SizedBox(height: 20),
                    // Question si accepter ou refuser
                    Text(
                      "Voulez-vous accepter cet appel ?",
                      style: TextStyle(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            // Actions (refuser et accepter)
            Expanded(
              flex: 1, // Moins d'espace en bas
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Bouton Refuser
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        minimumSize: Size(120, 60), // Taille plus grande
                      ),
                      onPressed: () async {
                        Navigator.pop(context);
                        print("Appel refusé");
                        await callrefused(
                            "1", _currentUser.toString(), user_id.toString());
                      },
                      icon: Icon(Icons.call_end, color: Colors.white),
                      label: Text("Refuser",
                          style: TextStyle(color: Colors.white)),
                    ),
                    // Bouton Accepter
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        minimumSize: Size(120, 60), // Taille plus grande
                      ),
                      onPressed: () {
                        // Navigator.pop(context);
                        // print("Appel accepté");

                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) => ReceivecallaudioScreen(),
                        //   ),
                        // );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ReceiveCallVideo(
                              isCaller: false,
                              userId: "1",
                              peerId: "1",
                            ),
                          ),
                        );
                      },
                      icon: Icon(Icons.call, color: Colors.white),
                      label: Text("Accepter",
                          style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showImmatModal(
      BuildContext context, Map<String, dynamic> eventData, _currentUser) {
    final validatedAt = eventData['validated_at'];
    final receiver = eventData['receiver'] ?? 'Inconnu';
    final user_id = eventData['user_id'];
    final clientName = eventData['client_name'] ?? "Nom inconnu";
    final clientPhoto = eventData['client_photo'] ?? null;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.only(top: 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Nom du client
                Text(
                  clientName,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 5),

                // Animation de l'appel
                CircleAvatar(
                  radius: 50,
                  backgroundImage: clientPhoto != null
                      ? NetworkImage(clientPhoto)
                      : AssetImage('assets/default_avatar.png')
                          as ImageProvider,
                ),
                SizedBox(height: 15),

                // Statut de l'appel
                Text(
                  "Nouvelle immatriculation validée",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),

                // Date et réceptionnaire
                Text(
                  "Date : $validatedAt\nRécepteur : $receiver",
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),

                // Boutons d'action
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Bouton Refuser
                    ElevatedButton.icon(
                      onPressed: () async {
                        Navigator.pop(context);
                        await callrefused(
                            "1", _currentUser.toString(), user_id.toString());
                      },
                      icon: Icon(Icons.cancel, color: Colors.white),
                      label: Text("Refuser"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                      ),
                    ),
                    // Bouton Accepter
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        debugPrint(
                            "Action : Acceptée pour l'immatriculation : $receiver");
                      },
                      icon: Icon(Icons.check, color: Colors.white),
                      label: Text("Accepter"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
