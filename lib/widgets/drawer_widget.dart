// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../screens/auth/login_screen.dart';
// import '../screens/users/user_list_screen.dart';
// import '../screens/inspections/inspection_list_screen.dart';
// import '../screens/appointement/appointement_list_screen.dart';
// import '../screens/annonce/list_annonce_screen.dart';
// import '../screens/vehicule/list_vehicule.dart';

// class DrawerWidget extends StatelessWidget {
//   const DrawerWidget({super.key});

//   Future<void> _logout(BuildContext context) async {
//     // Effacement du token et de l'utilisateur
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('token');
//     await prefs.remove('user');
//     Navigator.of(context).pushReplacement(
//       MaterialPageRoute(builder: (context) => const LoginPage()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           DrawerHeader(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Colors.deepPurple, Colors.lightBlueAccent],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 // Ajouter le logo ici
//                 Image.asset(
//                   'assets/images/logo.png',
//                   height: 70,
//                 ),
//                 const SizedBox(
//                     height: 10), // Espacement entre le logo et le texte
//                 const Text(
//                   'Auto & Motos',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),
// // Accueil
// _buildListTile(
//   context,
//   title: 'Accueil',
//   icon: Icons.home,
//   onTap: () => Navigator.pop(context),
// ),
// // Gestion des voitures
// _buildExpansionTile(
//   title: 'Vehicules',
//   icon: Icons.directions_car,
//   children: [
//     _buildListTile(
//       context,
//       title: 'Réparations',
//       icon: Icons.build,
// onTap: () {
//   Navigator.push(
//     context,
//     PageRouteBuilder(
//       pageBuilder: (context, animation, secondaryAnimation) =>
//           // VehicleReparedScreen(),
//           const ListVehicleScreen(item: "reparation"),
//       transitionsBuilder:
//           (context, animation, secondaryAnimation, child) {
//         const begin = Offset(1.0, 0.0); // Commence à droite
//         const end =
//             Offset.zero; // Se termine à la position d'origine
//         final tween = Tween(begin: begin, end: end);
//         final offsetAnimation = animation.drive(tween);

//         return SlideTransition(
//           position: offsetAnimation,
//           child: child, // La nouvelle page
//         );
//       },
//     ),
//   );
// },
//     ),
//     _buildListTile(
//       context,
//       title: 'Checking Information',
//       icon: Icons.check_circle_outline,
// onTap: () {
//   Navigator.push(
//     context,
//     PageRouteBuilder(
//       pageBuilder: (context, animation, secondaryAnimation) =>
//           // VehicleCheckingScreen(),
//           const ListVehicleScreen(item: "controle"),
//       transitionsBuilder:
//           (context, animation, secondaryAnimation, child) {
//         const begin = Offset(1.0, 0.0); // Commence à droite
//         const end =
//             Offset.zero; // Se termine à la position d'origine
//         final tween = Tween(begin: begin, end: end);
//         final offsetAnimation = animation.drive(tween);

//         return SlideTransition(
//           position: offsetAnimation,
//           child: child, // La nouvelle page
//         );
//       },
//     ),
//   );
// },
//     ),
//     _buildListTile(
//       context,
//       title: 'Ventes',
//       icon: Icons.attach_money,
//       onTap: () {
//   Navigator.push(
//     context,
//     PageRouteBuilder(
//       pageBuilder: (context, animation, secondaryAnimation) =>
//           // VehicleVenteScreen(),
//           const ListVehicleScreen(item: "vente"),
//       transitionsBuilder:
//           (context, animation, secondaryAnimation, child) {
//         const begin = Offset(1.0, 0.0); // Commence à droite
//         const end =
//             Offset.zero; // Se termine à la position d'origine
//         final tween = Tween(begin: begin, end: end);
//         final offsetAnimation = animation.drive(tween);

//         return SlideTransition(
//           position: offsetAnimation,
//           child: child, // La nouvelle page
//         );
//       },
//     ),
//   );
// },
//     ),
//   ],
// ),

// _buildListTile(
//   context,
//   title: 'Rendez-vous',
//   icon: Icons.calendar_today,
//   onTap: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//           builder: (context) => ApppointementFormScreen()),
//     );
//   },
// ),
// // Menu des inspections
// _buildListTile(
//   context,
//   title: 'Inspections',
//   icon: Icons.check,
//   onTap: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => InspectionListScreen()),
//     );
//   },
// ),

// // Annonces
// _buildListTile(
//   context,
//   title: 'Annonces',
//   icon: Icons.announcement,
//   onTap: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => AnnonceListScreen()),
//     );
//   },
// ),
// // Gestion des utilisateurs
// _buildListTile(
//   context,
//   title: 'Utilisateurs',
//   icon: Icons.person,
// onTap: () {
//   Navigator.push(
//     context,
//     MaterialPageRoute(builder: (context) => const UserListScreen()),
//   );
// },
// ),
//           // Déconnexion
//           _buildListTile(
//             context,
//             title: 'Déconnexion',
//             icon: Icons.exit_to_app,
//             onTap: () => _logout(context),
//           ),
//         ],
//       ),
//     );
//   }

//   // Widget pour un ListTile personnalisé
//   ListTile _buildListTile(BuildContext context,
//       {required String title, required IconData icon, Function()? onTap}) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.deepPurple),
//       title: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.w500,
//           color: Colors.black87,
//         ),
//       ),
//       onTap: onTap,
//     );
//   }

//   // Widget pour un ExpansionTile personnalisé
//   ExpansionTile _buildExpansionTile(
//       {required String title,
//       required IconData icon,
//       required List<Widget> children}) {
//     return ExpansionTile(
//       leading: Icon(icon, color: Colors.deepPurple),
//       title: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.w500,
//           color: Colors.black87,
//         ),
//       ),
//       children: children,
//     );
//   }
// }

import 'package:automoto/screens/Appointement/appointement_list_screen.dart';
import 'package:automoto/screens/annonce/list_annonce_screen.dart';
import 'package:automoto/screens/inspections/inspection_list_screen.dart';
import 'package:automoto/screens/users/user_list_screen.dart';
import 'package:automoto/screens/vehicule/list_vehicule.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/auth/login_screen.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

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
          // Drawer Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.lightBlueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage('assets/images/logo.png'),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Daulis',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Senior Developpeur',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Menu Items
          Expanded(
            child: ListView(
              children: [
                _buildListTile(
                  title: 'Messages',
                  icon: Icons.inbox,
                  trailing: '15',
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const UserListScreen()),
                    );
                  },
                ),
                _buildListTile(
                  title: 'Annonce',
                  icon: Icons.announcement,
                  trailing: '40 nouveaux',
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => AnnonceListScreen()),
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
                      MaterialPageRoute(
                          builder: (context) => const UserListScreen()),
                    );
                  },
                ),
                const Divider(),
                // const Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 20),
                //   child: Text(
                //     'All Labels',
                //     style: TextStyle(
                //       color: Colors.grey,
                //       fontWeight: FontWeight.bold,
                //     ),
                //   ),
                // ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Catégories Automobiles',
                    style: TextStyle(
                      color: Colors
                          .black87, // Couleur plus sombre pour un style mécanique
                      fontWeight: FontWeight.bold,
                      fontSize:
                          16, // Légèrement plus grand pour attirer l'attention
                      letterSpacing: 1.2, // Espacement pour un effet moderne
                    ),
                  ),
                ),

                _buildListTile(
                  title: 'Inspections',
                  icon: Icons.check,
                  context: context,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const InspectionListScreen()),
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
                      MaterialPageRoute(
                          builder: (context) => ApppointementFormScreen()),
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
                            // VehicleCheckingScreen(),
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
                // _buildListTile(
                //   title: 'Spam',
                //   icon: Icons.warning,
                //   trailing: '99+',
                //   context: context,
                //   onTap: () {
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(
                //           builder: (context) => const UserListScreen()),
                //     );
                //   },
                // ),
              ],
            ),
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
