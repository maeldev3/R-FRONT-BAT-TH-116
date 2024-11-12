import 'package:automoto/screens/vehicule/vehiculecheking.dart';
import 'package:automoto/screens/vehicule/vehiculerepation.dart';
import 'package:automoto/screens/vehicule/vehiculevente.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/auth/login_screen.dart';
import '../screens/users/user_list_screen.dart';
import '../screens/inspections/inspection_list_screen.dart';
import '../screens/checking/add_checking.dart';
import '../screens/appointement/appointement_list_screen.dart';
import '../screens/inspections/add_inspection_screen.dart';
import '../screens/annonce/list_annonce_screen.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  Future<void> _logout(BuildContext context) async {
    // Effacement du token et de l'utilisateur
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user');
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.lightBlueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Ajouter le logo ici
                Image.asset(
                  'assets/images/logo.png',
                  height: 70,
                ),
                const SizedBox(
                    height: 10), // Espacement entre le logo et le texte
                const Text(
                  'Auto & Motos',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          // Accueil
          _buildListTile(
            context,
            title: 'Accueil',
            icon: Icons.home,
            onTap: () => Navigator.pop(context),
          ),
          // Gestion des voitures
          _buildExpansionTile(
            title: 'Vehicules',
            icon: Icons.directions_car,
            children: [
              _buildListTile(
                context,
                title: 'Réparations',
                icon: Icons.build,
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          VehicleReparedScreen(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        const begin = Offset(1.0, 0.0); // Commence à droite
                        const end =
                            Offset.zero; // Se termine à la position d'origine
                        final tween = Tween(begin: begin, end: end);
                        final offsetAnimation = animation.drive(tween);

                        return SlideTransition(
                          position: offsetAnimation,
                          child: child, // La nouvelle page
                        );
                      },
                    ),
                  );
                },
              ),
              _buildListTile(
                context,
                title: 'Checking Information',
                icon: Icons.check_circle_outline,
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          VehicleCheckingScreen(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        const begin = Offset(1.0, 0.0); // Commence à droite
                        const end =
                            Offset.zero; // Se termine à la position d'origine
                        final tween = Tween(begin: begin, end: end);
                        final offsetAnimation = animation.drive(tween);

                        return SlideTransition(
                          position: offsetAnimation,
                          child: child, // La nouvelle page
                        );
                      },
                    ),
                  );
                },
              ),
              _buildListTile(
                context,
                title: 'Ventes',
                icon: Icons.attach_money,
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          VehicleVenteScreen(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        const begin = Offset(1.0, 0.0); // Commence à droite
                        const end =
                            Offset.zero; // Se termine à la position d'origine
                        final tween = Tween(begin: begin, end: end);
                        final offsetAnimation = animation.drive(tween);

                        return SlideTransition(
                          position: offsetAnimation,
                          child: child, // La nouvelle page
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
          // Gestion des motos
          // _buildExpansionTile(
          //   title: 'Motos',
          //   icon: Icons.motorcycle,
          //   children: [
          //     _buildListTile(context, title: 'Réparations', icon: Icons.build),
          //     _buildListTile(context,
          //         title: 'Maintenance', icon: Icons.motorcycle_outlined),
          //     _buildListTile(
          //       context,
          //       title: 'Checking Information',
          //       icon: Icons.check_circle_outline,
          //     ),
          //     _buildListTile(context,
          //         title: 'Ventes', icon: Icons.attach_money),
          //   ],
          // ),
          // Menu des rendez-vous
          _buildListTile(
            context,
            title: 'Rendez-vous',
            icon: Icons.calendar_today,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ApppointementFormScreen()),
              );
            },
          ),
          // Menu des inspections
          _buildListTile(
            context,
            title: 'Inspections',
            icon: Icons.check,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => InspectionListScreen()),
              );
            },
          ),

          // Gestion des motos
          // _buildExpansionTile(
          //   title: 'Inspections',
          //   icon: Icons.motorcycle,
          //   children: [
          //     _buildListTile(
          //       context,
          //       title: 'list',
          //       icon: Icons.list,
          //       onTap: () {
          //         Navigator.push(
          //           context,
          //           MaterialPageRoute(
          //               builder: (context) => InspectionListScreen()),
          //         );
          //       },
          //     ),
          //     _buildListTile(context, title: 'Ajouter', icon: Icons.add,
          //         onTap: () {
          //       Navigator.push(
          //         context,
          //         MaterialPageRoute(
          //             builder: (context) => AddInspectionScreen()),
          //       );
          //     }),
          //   ],
          // ),

          // Annonces
          _buildListTile(
            context,
            title: 'Annonces',
            icon: Icons.announcement,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AnnonceListScreen()),
              );
            },
          ),
          // Gestion des utilisateurs
          _buildListTile(
            context,
            title: 'Utilisateurs',
            icon: Icons.person,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const UserListScreen()),
              );
            },
          ),
          // Déconnexion
          _buildListTile(
            context,
            title: 'Déconnexion',
            icon: Icons.exit_to_app,
            onTap: () => _logout(context),
          ),
        ],
      ),
    );
  }

  // Widget pour un ListTile personnalisé
  ListTile _buildListTile(BuildContext context,
      {required String title, required IconData icon, Function()? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
      onTap: onTap,
    );
  }

  // Widget pour un ExpansionTile personnalisé
  ExpansionTile _buildExpansionTile(
      {required String title,
      required IconData icon,
      required List<Widget> children}) {
    return ExpansionTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
      children: children,
    );
  }
}
