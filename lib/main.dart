// import 'package:flutter/material.dart';
// import './widgets/bottom_navigation_bar.dart';
// import './widgets/app_bar_widget.dart';
// import './widgets/drawer_widget.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Auto Moto',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const AppBarWidget(), // Remplacer par votre widget personnalisé
//       drawer: const DrawerWidget(), // Remplacer le Drawer par votre widget
//       body: const BottomNavigationBarWidget(), // Utilisation de votre widget
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import './widgets/bottom_navigation_bar.dart';
import './widgets/app_bar_widget.dart';
import './widgets/drawer_widget.dart';
import './screens/auth/login_screen.dart'; // Assurez-vous d'importer votre écran de connexion

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auto Moto',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _checkLoginStatus(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else {
          if (snapshot.data == true) {
            // Si l'utilisateur est connecté, naviguez vers l'écran principal
            return const HomeScreen();
          } else {
            // Sinon, naviguez vers l'écran de connexion
            return const LoginPage();
          }
        }
      },
    );
  }

  Future<bool> _checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    return token != null; // Retourne true si le token existe
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(), // Remplacez par votre widget personnalisé
      drawer: const DrawerWidget(), // Remplacer le Drawer par votre widget
      body: const BottomNavigationBarWidget(), // Utilisation de votre widget
    );
  }
}
