import 'package:automoto/screens/auth/verify_code_screen.dart';
import 'package:automoto/screens/vehicle_screen.dart';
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
      debugShowCheckedModeBanner: false,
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
          // if (snapshot.data == true) {
          //   return const HomeScreen();
          // } else {
          //   if(snapshot.data == 'client'){
          //     // return const VerifyCodeScreen(snapshot?.data['email']);
          //   }else{
          //      return const LoginPage();
          //   }
          // }
          print('snapshot ${snapshot.data}');

          if (snapshot.hasData) {
            final data = snapshot.data!;
            print('data $data');
            if (data['token'] != null) {
              // Si l'utilisateur est connecté
              return const HomeScreen();
            } else {
              // Si l'utilisateur n'est pas connecté, vérifier 'client'
              if (data['step'] != null) {
                return VerifyCodeScreen(email: data['email']!);
              } else {
                return const LoginPage();
                // VehicleScreen
              }
            }
          } else {
            // Si aucun data n'est disponible
            return VehicleScreen();
            // return VerifyCodeScreen(email: snapshot.data['email']!);
          }
        }
      },
    );
  }

  //  Future<Map<String, dynamic>> _checkLoginStatus() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;  // Par défaut, false si la clé n'existe pas
  //   String? client = prefs.getString('client');
  //   String? email = prefs.getString('email');

  //   return {
  //     'isLoggedIn': isLoggedIn,
  //     'client': client,
  //     'email': email,
  //   };
  // }

  // Future<bool> _checkLoginStatus() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? token = prefs.getString('token');
  //   String? client = prefs.getString('client');
  //   String? email = prefs.getString('email');
  //   return token != null;
  // }

  Future<Map<String, String?>> _checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    String? step = prefs.getString('step');
    String? email = prefs.getString('email');

    // Retourner un Map avec les données de l'utilisateur
    return {
      'token': token,
      'step': step,
      'email': email,
    };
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
