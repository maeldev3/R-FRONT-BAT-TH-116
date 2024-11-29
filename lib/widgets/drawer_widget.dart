import 'dart:convert';
import 'package:automoto/screens/Appointement/appointement_list_screen.dart';
import 'package:automoto/screens/annonce/list_annonce_screen.dart';
import 'package:automoto/screens/chat/contact.dart';
import 'package:automoto/screens/chat/conversation.dart';
import 'package:automoto/screens/inspections/inspection_list_screen.dart';
import 'package:automoto/screens/users/profile.dart';
import 'package:automoto/screens/users/user_list_screen.dart';
import 'package:automoto/screens/vehicule/list_vehicule.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/auth/login_screen.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  _DrawerWidgetState createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  String userName = "Utilisateur";
  String userEmail = "Rôle";

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  Future<void> _loadUserInfo() async {
    try {
      final authService = AuthService();
      final userData = await authService.getUser();

      if (userData != null) {
        // final user = jsonDecode(userData) as Map<String, dynamic>;
        final user = userData;

        setState(() {
          userName = user['username'] ?? "Utilisateur";
          userEmail = user['email'] ?? "user@gmail.com";
        });
      } else {
        debugPrint("Aucune donnée utilisateur trouvée");
      }
    } catch (error) {
      debugPrint(
          "Erreur lors du chargement des informations utilisateur: $error");
    }
  }

  Future<void> _logout(BuildContext context) async {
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
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            // decoration: const BoxDecoration(
            //   gradient: LinearGradient(
            //     colors: [Colors.deepPurple, Colors.lightBlueAccent],
            //     begin: Alignment.topLeft,
            //     end: Alignment.bottomRight,
            //   ),
            // ),
            // decoration: const BoxDecoration(
            //   gradient: LinearGradient(
            //     colors: [
            //       Color(
            //           0xFF455A64), // équivalent de Colors.blueGrey[700] en code hexadécimal
            //       Color(
            //           0xFF607D8B), // exemple pour une deuxième couleur (blueGrey[500])
            //     ],
            //     begin: Alignment.topLeft,
            //     end: Alignment.bottomRight,
            //   ),
            // ),

            decoration: BoxDecoration(
              color: Colors.blueGrey[700], // Couleur unique
            ),
            // decoration: BoxDecoration(
            //   color: Color(0XFF212121), // Couleur au format hexadécimal
            // ),

            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/images/logo.png'),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName, // Variable dynamique
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                        height:
                            5), // Peut rester const car il ne dépend pas de variables dynamiques
                    Text(
                      userEmail, // Variable dynamique
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          // Menu Items
          Expanded(
            child: ListView(
              children: [
                _buildListTile(
                  title: 'Annonce',
                  icon: Icons.announcement,
                  trailing: '40 nouveaux',
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            AnnonceListScreen(),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          var fadeAnimation =
                              Tween(begin: 0.0, end: 1.0).animate(animation);
                          var slideAnimation =
                              Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
                                  .chain(CurveTween(curve: Curves.easeInOut))
                                  .animate(animation);

                          return FadeTransition(
                            opacity: fadeAnimation,
                            child: SlideTransition(
                                position: slideAnimation, child: child),
                          );
                        },
                      ),
                    );
                  },
                ),
                _buildListTile(
                  title: 'Utilisateurs',
                  icon: Icons.person,
                  trailing: '99+ nouveaux',
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            ContactScreen(),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          var fadeAnimation =
                              Tween(begin: 0.0, end: 1.0).animate(animation);
                          var slideAnimation =
                              Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
                                  .chain(CurveTween(curve: Curves.easeInOut))
                                  .animate(animation);

                          return FadeTransition(
                            opacity: fadeAnimation,
                            child: SlideTransition(
                                position: slideAnimation, child: child),
                          );
                        },
                      ),
                    );
                  },
                ),
                _buildListTile(
                  title: 'Messages',
                  icon: Icons.inbox,
                  trailing: '9',
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            ConversationScreen(),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          var fadeAnimation =
                              Tween(begin: 0.0, end: 1.0).animate(animation);

                          return FadeTransition(
                              opacity: fadeAnimation, child: child);
                        },
                      ),
                    );
                  },
                ),
                const Divider(),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Catégories Automobiles',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // const Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //   child: Text(
                //     'Catégories Automobiles',
                //     style: TextStyle(
                //       color: Colors
                //           .black87, // Couleur plus sombre pour un style mécanique
                //       fontWeight: FontWeight.bold,
                //       fontSize:
                //           16, // Légèrement plus grand pour attirer l'attention
                //       letterSpacing: 1.2, // Espacement pour un effet moderne
                //     ),
                //   ),
                // ),

                _buildListTile(
                  title: 'Inspections',
                  icon: Icons.check,
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            InspectionListScreen(),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          var fadeAnimation =
                              Tween(begin: 0.0, end: 1.0).animate(animation);
                          var slideAnimation =
                              Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
                                  .chain(CurveTween(curve: Curves.easeInOut))
                                  .animate(animation);

                          return FadeTransition(
                            opacity: fadeAnimation,
                            child: SlideTransition(
                                position: slideAnimation, child: child),
                          );
                        },
                      ),
                    );
                  },
                ),
                _buildListTile(
                  title: 'Rendez-vous',
                  icon: Icons.calendar_today,
                  trailing: '7',
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            ApppointementFormScreen(),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          var fadeAnimation =
                              Tween(begin: 0.0, end: 1.0).animate(animation);
                          var slideAnimation =
                              Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
                                  .chain(CurveTween(curve: Curves.easeInOut))
                                  .animate(animation);

                          return FadeTransition(
                            opacity: fadeAnimation,
                            child: SlideTransition(
                                position: slideAnimation, child: child),
                          );
                        },
                      ),
                    );
                  },
                ),
                _buildListTile(
                  title: 'Checking Information',
                  icon: Icons.check_circle_outline,
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            const ListVehicleScreen(item: "controle"),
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
                  title: 'Ventes',
                  icon: Icons.attach_money,
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            const ListVehicleScreen(item: "vente"),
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
                  title: 'Réparations',
                  icon: Icons.drafts,
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            // VehicleReparedScreen(),
                            const ListVehicleScreen(item: "reparation"),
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
          ),
          _buildListTile(
            title: 'Profile',
            icon: Icons.person,
            context: context,
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      ProfilePage(),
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
          // Logout Button
          ListTile(
            leading: const Icon(Icons.exit_to_app, color: Colors.redAccent),
            title: const Text(
              'Déconnexion',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.redAccent,
              ),
            ),
            onTap: () => _logout(context),
          ),
        ],
      ),
    );
  }

// The updated _buildListTile method
  Widget _buildListTile({
    required String title,
    required IconData icon,
    String? trailing,
    required BuildContext context,
    required VoidCallback onTap, // Add the onTap parameter
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: trailing != null
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                trailing,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : null,
      onTap: onTap, // Pass the onTap callback
    );
  }
}
