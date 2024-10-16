import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/auth/login_screen.dart';
import '../screens/users/user_list_screen.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  Future<void> _logout(BuildContext context) async {
    // Récupérez les préférences partagées
    final prefs = await SharedPreferences.getInstance();

    // Effacez le token et l'utilisateur
    await prefs.remove('token');
    await prefs.remove('user');
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Drawer(
  //     child: ListView(
  //       padding: EdgeInsets.zero,
  //       children: [
  //         const DrawerHeader(
  //           decoration: BoxDecoration(
  //             color: Colors.deepPurple,
  //             gradient: LinearGradient(
  //               colors: [Colors.deepPurple, Colors.purple],
  //               begin: Alignment.topLeft,
  //               end: Alignment.bottomRight,
  //             ),
  //           ),
  //           child: Center(
  //             child: Text(
  //               'Menu',
  //               style: TextStyle(
  //                 color: Colors.white,
  //                 fontSize: 30,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //           ),
  //         ),
  //         ListTile(
  //           leading: const Icon(Icons.home),
  //           title: const Text('Accueil'),
  //           onTap: () {
  //             Navigator.pop(context);
  //           },
  //         ),
  //         ListTile(
  //           leading: const Icon(Icons.person),
  //           title: const Text('Utilisateurs'),
  //           onTap: () {
  //             Navigator.push(
  //               context,
  //               MaterialPageRoute(builder: (context) => const UserListScreen()),
  //             );
  //           },
  //         ),
  //         ListTile(
  //           leading: const Icon(Icons.exit_to_app),
  //           title: const Text('Déconnexion'),
  //           onTap: () {
  //             _logout(context); // Appeler la méthode de déconnexion
  //           },
  //         ),
  //         // Ajoutez d'autres éléments de menu ici
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.blueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Text(
                'Menu Garages',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          // Accueil
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Accueil'),
            onTap: () {
              Navigator.pop(context); // Naviguer vers l'accueil
            },
          ),
          // Gestion des voitures
          ExpansionTile(
            leading: const Icon(Icons.directions_car),
            title: const Text('Voitures'),
            children: [
              ListTile(
                leading: const Icon(Icons.build),
                title: const Text('Réparations'),
                onTap: () {
                  // Naviguer vers la page de réparations voitures
                },
              ),
              ListTile(
                leading: const Icon(Icons.car_repair),
                title: const Text('Maintenance'),
                onTap: () {
                  // Naviguer vers la page de maintenance voitures
                },
              ),
              ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: const Text('Checking Information'),
                onTap: () {
                  // Naviguer vers la page de checking information pour les voitures
                },
              ),
              ListTile(
                leading: const Icon(Icons.attach_money),
                title: const Text('Ventes'),
                onTap: () {
                  // Naviguer vers la page de ventes de voitures
                },
              ),
            ],
          ),
          // Gestion des motos
          ExpansionTile(
            leading: const Icon(Icons.motorcycle),
            title: const Text('Motos'),
            children: [
              ListTile(
                leading: const Icon(Icons.build),
                title: const Text('Réparations'),
                onTap: () {
                  // Naviguer vers la page de réparations motos
                },
              ),
              ListTile(
                leading: const Icon(Icons.motorcycle_outlined),
                title: const Text('Maintenance'),
                onTap: () {
                  // Naviguer vers la page de maintenance motos
                },
              ),
              ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: const Text('Checking Information'),
                onTap: () {
                  // Naviguer vers la page de checking information pour les motos
                },
              ),
              ListTile(
                leading: const Icon(Icons.attach_money),
                title: const Text('Ventes'),
                onTap: () {
                  // Naviguer vers la page de ventes de motos
                },
              ),
            ],
          ),
          // Annonces
          ListTile(
            leading: const Icon(Icons.announcement),
            title: const Text('Annonces'),
            onTap: () {
              // Naviguer vers la page des annonces
            },
          ),
          // Gestion des utilisateurs
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Utilisateurs'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const UserListScreen()),
              );
            },
          ),
          // Déconnexion
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text('Déconnexion'),
            onTap: () {
              _logout(context); // Appeler la méthode de déconnexion
            },
          ),
        ],
      ),
    );
  }
}
