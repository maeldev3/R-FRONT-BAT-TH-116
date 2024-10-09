// import 'package:flutter/material.dart';
// import 'register_screen.dart';

// class LoginPage extends StatelessWidget {
//   const LoginPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         body: Container(
//           margin: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               _header(context),
//               _inputField(context),
//               _forgotPassword(context),
//               _signup(context),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   _header(context) {
//     return const Column(
//       children: [
//         Text(
//           "Bienvenu",
//           style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//         ),
//         Text("Entrez vos identifiants pour vous connecter."),
//       ],
//     );
//   }

//   _inputField(context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         TextField(
//           decoration: InputDecoration(
//               hintText: "E-mail",
//               border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(18),
//                   borderSide: BorderSide.none),
//               fillColor: Colors.purple.withOpacity(0.1),
//               filled: true,
//               prefixIcon: const Icon(Icons.person)),
//         ),
//         const SizedBox(height: 10),
//         TextField(
//           decoration: InputDecoration(
//             hintText: "Mot de passe",
//             border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(18),
//                 borderSide: BorderSide.none),
//             fillColor: Colors.purple.withOpacity(0.1),
//             filled: true,
//             prefixIcon: const Icon(Icons.password),
//           ),
//           obscureText: true,
//         ),
//         const SizedBox(height: 10),
//         ElevatedButton(
//           onPressed: () {},
//           style: ElevatedButton.styleFrom(
//             shape: const StadiumBorder(),
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             backgroundColor: Colors.purple,
//           ),
//           child: const Text(
//             "Connexion",
//             style: TextStyle(fontSize: 20),
//           ),
//         )
//       ],
//     );
//   }

//   _forgotPassword(context) {
//     return TextButton(
//       onPressed: () {},
//       child: const Text(
//         "Mot de passe Oublié?",
//         style: TextStyle(color: Colors.purple),
//       ),
//     );
//   }

//   _signup(context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         const Text("Vous n'avez pas de compte ?"),
//         TextButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const SignupPage(),
//                 ),
//               );
//             },
//             child: const Text(
//               "S'inscrire",
//               style: TextStyle(color: Colors.purple),
//             ))
//       ],
//     );
//   }
// }

// // lib/login_page.dart
// import 'package:flutter/material.dart';
// import 'register_screen.dart';
// import '../../repositories/auth_repository.dart';
// import '../../models/user_model.dart'; // Assurez-vous d'importer votre modèle User

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   _LoginPageState createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final AuthRepository _authRepository = AuthRepository();

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         body: Container(
//           margin: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               _header(context),
//               _inputField(context),
//               _forgotPassword(context),
//               _signup(context),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _header(BuildContext context) {
//     return const Column(
//       children: [
//         Text(
//           "Bienvenu",
//           style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//         ),
//         Text("Entrez vos identifiants pour vous connecter."),
//       ],
//     );
//   }

//   Widget _inputField(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: [
//         TextField(
//           controller: _emailController,
//           decoration: InputDecoration(
//               hintText: "E-mail",
//               border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(18),
//                   borderSide: BorderSide.none),
//               fillColor: Colors.purple.withOpacity(0.1),
//               filled: true,
//               prefixIcon: const Icon(Icons.person)),
//         ),
//         const SizedBox(height: 10),
//         TextField(
//           controller: _passwordController,
//           decoration: InputDecoration(
//             hintText: "Mot de passe",
//             border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(18),
//                 borderSide: BorderSide.none),
//             fillColor: Colors.purple.withOpacity(0.1),
//             filled: true,
//             prefixIcon: const Icon(Icons.password),
//           ),
//           obscureText: true,
//         ),
//         const SizedBox(height: 10),
//         ElevatedButton(
//           onPressed: _login, // Appel de la fonction de connexion
//           style: ElevatedButton.styleFrom(
//             shape: const StadiumBorder(),
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             backgroundColor: Colors.purple,
//           ),
//           child: const Text(
//             "Connexion",
//             style: TextStyle(fontSize: 20),
//           ),
//         )
//       ],
//     );
//   }

//   Future<void> _login() async {
//     String email = _emailController.text.trim(); // Supprimer les espaces
//     String password = _passwordController.text.trim(); // Supprimer les espaces

//     try {
//       User? user = await _authRepository.login(email, password);
//       if (user != null) {

//         print(
//             'Connexion réussie : ${user.email}');
//       } else {
//         // Gérer l'échec de la connexion (affichage d'un message d'erreur)
//         print('Échec de la connexion');
//       }
//     } catch (e) {
//       print('Erreur: $e'); // Afficher une erreur si la connexion échoue
//     }
//   }

//   Widget _forgotPassword(BuildContext context) {
//     return TextButton(
//       onPressed: () {
//         // Naviguer vers la page de réinitialisation du mot de passe
//         print("Naviguer vers la page de réinitialisation du mot de passe");
//       },
//       child: const Text(
//         "Mot de passe Oublié?",
//         style: TextStyle(color: Colors.purple),
//       ),
//     );
//   }

//   Widget _signup(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         const Text("Vous n'avez pas de compte ?"),
//         TextButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const SignupPage(),
//                 ),
//               );
//             },
//             child: const Text(
//               "S'inscrire",
//               style: TextStyle(color: Colors.purple),
//             ))
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Ajout de l'importation manquante
import 'dart:convert'; // Pour utiliser json.encode
import 'register_screen.dart'; // Assurez-vous d'importer votre écran d'inscription
import '../../repositories/auth_repository.dart'; // Assurez-vous d'importer votre dépôt d'authentification
// import '../../models/user_model.dart';
import '../home_screen.dart'; // Assurez-vous d'importer votre écran d'accueil
import 'dart:convert'; // Importez cette bibliothèque pour jsonEncode

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthRepository _authRepository = AuthRepository();
  String? _emailError; // Stocke l'erreur de l'email
  String? _passwordError; // Stocke l'erreur du mot de passe
  String? _generalError; // Pour les autres erreurs générales

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          margin: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _header(),
              _inputField(),
              if (_generalError != null) // Afficher une erreur générale
                Text(_generalError!, style: const TextStyle(color: Colors.red)),
              _forgotPassword(),
              _signup(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return const Column(
      children: [
        Text(
          "Bienvenue",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
        Text("Entrez vos identifiants pour vous connecter."),
      ],
    );
  }

  Widget _inputField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _emailController,
          decoration: InputDecoration(
            hintText: "E-mail",
            errorText: _emailError, // Afficher l'erreur d'email
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            fillColor: Colors.purple.withOpacity(0.1),
            filled: true,
            prefixIcon: const Icon(Icons.person),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _passwordController,
          decoration: InputDecoration(
            hintText: "Mot de passe",
            errorText: _passwordError, // Afficher l'erreur du mot de passe
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            fillColor: Colors.purple.withOpacity(0.1),
            filled: false,
            prefixIcon: const Icon(Icons.password),
          ),
          obscureText: true,
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: _login, // Appel de la fonction de connexion
          style: ElevatedButton.styleFrom(
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: Colors.purple,
          ),
          child: const Text(
            "Connexion",
            style: TextStyle(fontSize: 20),
          ),
        ),
      ],
    );
  }

  Future<void> _login() async {
    String email = _emailController.text.trim(); // Supprimer les espaces
    String password = _passwordController.text.trim(); // Supprimer les espaces

    // Réinitialiser les erreurs
    setState(() {
      _emailError = null;
      _passwordError = null;
      _generalError = null;
    });

    try {
      final response = await _authRepository.login(email, password);
      print('Response: $response');

      if (response['status'] == 'error') {
        // if (response['errors'].containsKey('email')) {
        //   setState(() {
        //     _emailError = response['errors']['email'].join(', ');
        //   });
        // }
        // if (response['errors'].containsKey('password')) {
        //   setState(() {
        //     _passwordError = response['errors']['password'].join(', ');
        //   });
        // }
        // setState(() {
        //   _generalError = 'Email et mot de passe ne correspondent pas';
        // });

        String errorMessage = 'Email et mot de passe ne correspondent pas';
        if (response['errors'].containsKey('email') ||
            response['errors'].containsKey('password')) {
          setState(() {
            _generalError = errorMessage;
          });
        }
      } else {
        // Connexion réussie, traitement du succès
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', response['token']);
        await prefs.setString('user', jsonEncode(response['user']));

        // Redirection vers l'écran principal
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    } catch (e) {
      // Gérer les erreurs inattendues
      setState(() {
        _generalError = '${e.toString()}'; // Afficher une erreur générale
      });
    }
  }

  Widget _forgotPassword() {
    return TextButton(
      onPressed: () {
        // Naviguer vers la page de réinitialisation du mot de passe
        print("Naviguer vers la page de réinitialisation du mot de passe");
      },
      child: const Text(
        "Mot de passe oublié ?",
        style: TextStyle(color: Colors.purple),
      ),
    );
  }

  Widget _signup() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Vous n'avez pas de compte ?"),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SignupPage(),
              ),
            );
          },
          child: const Text(
            "S'inscrire",
            style: TextStyle(color: Colors.purple),
          ),
        ),
      ],
    );
  }
}
