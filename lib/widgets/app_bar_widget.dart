// import 'package:flutter/material.dart';

// class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
//   const AppBarWidget({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       title: const Text(
//         'Auto Moto',
//         style: _appBarTextStyle,
//       ),
//       backgroundColor: Colors.blueAccent,
//       elevation: 4,
//       actions: _buildActions(),
//     );
//   }

//   // Style de texte pour l'AppBar
//   static const TextStyle _appBarTextStyle = TextStyle(
//     fontWeight: FontWeight.bold,
//     fontSize: 24,
//     color: Colors.white,
//   );

//   // Méthode pour créer les icônes d'action
//   List<Widget> _buildActions() {
//     return [
//       _buildIconButton(Icons.chat, 'Chat', () {
//         // Action pour l'icône de chat
//       }),
//       _buildIconButton(Icons.notifications, 'Notifications', () {
//         // Action pour l'icône de notifications
//       }),
//       _buildIconButton(Icons.tune, 'Filter', () {
//         print('Filter button'); // Action pour l'icône de filtre
//       }),
//     ];
//   }

//   // Méthode pour créer un bouton d'icône
//   IconButton _buildIconButton(
//       IconData icon, String tooltip, VoidCallback onPressed) {
//     return IconButton(
//       icon: Icon(icon, color: Colors.white),
//       tooltip: tooltip, // Utilisation de tooltip à la place de semanticLabel
//       onPressed: onPressed,
//     );
//   }

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text(
        'Auto Moto',
        style: _appBarTextStyle,
      ),
      backgroundColor: Colors.blueAccent,
      elevation: 4,
      leading: _buildHamburgerMenu(context),
      actions: _buildActions(),
    );
  }

  // Style de texte pour l'AppBar
  static const TextStyle _appBarTextStyle = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 24,
    color: Colors.white,
  );

  // Méthode pour créer le bouton de menu hamburger
  Widget _buildHamburgerMenu(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu,
          color: Colors.white), // Couleur blanche pour l'icône
      onPressed: () {
        Scaffold.of(context).openDrawer(); // Ouvre le Drawer
      },
      tooltip: 'Menu',
    );
  }

  // Méthode pour créer les icônes d'action
  List<Widget> _buildActions() {
    return [
      _buildIconButton(Icons.chat, 'Chat', () {
        // Action pour l'icône de chat
      }),
      _buildIconButton(Icons.notifications, 'Notifications', () {
        // Action pour l'icône de notifications
      }),
      _buildIconButton(Icons.tune, 'Filter', () {
        print('Filter button'); // Action pour l'icône de filtre
      }),
    ];
  }

  // Méthode pour créer un bouton d'icône
  IconButton _buildIconButton(
      IconData icon, String tooltip, VoidCallback onPressed) {
    return IconButton(
      icon: Icon(icon, color: Colors.white),
      tooltip: tooltip,
      onPressed: onPressed,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// Widget pour le Drawer
class MenuDrawer extends StatelessWidget {
  const MenuDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.blueAccent,
            ),
            child: const Text(
              'Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _buildDrawerItem(Icons.home, 'Home', () {
            // Action pour l'élément "Home"
            Navigator.pop(context);
          }),
          _buildDrawerItem(Icons.settings, 'Settings', () {
            // Action pour l'élément "Settings"
            Navigator.pop(context);
          }),
          _buildDrawerItem(Icons.info, 'About', () {
            // Action pour l'élément "About"
            Navigator.pop(context);
          }),
        ],
      ),
    );
  }

  // Méthode pour créer un élément du Drawer
  ListTile _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title),
      onTap: onTap,
    );
  }
}
