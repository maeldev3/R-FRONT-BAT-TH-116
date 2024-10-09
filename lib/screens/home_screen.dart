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
// import '../widgets/bottom_navigation_bar.dart';
// import '../widgets/app_bar_widget.dart';
// import '../widgets/drawer_widget.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const AppBarWidget(), // Remplacez par votre widget personnalisé
//       drawer: const DrawerWidget(), // Remplacer le Drawer par votre widget
//       // body: const BottomNavigationBarWidget(), // Utilisation de votre widget
//     );
//   }
// }
