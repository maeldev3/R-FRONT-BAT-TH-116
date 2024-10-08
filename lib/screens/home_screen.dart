import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Bienvenue dans l\'Accueil',
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import '../models/user_model.dart';

// class HomeScreen extends StatelessWidget {
//   final User user;

//   HomeScreen({required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Bienvenue, ${user.username}')),
//       body: Center(child: Text('Vous êtes connecté en tant que ${user.email}')),
//     );
//   }
// }
