import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text(
        'Auto Moto',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 24,
          color: Colors.white, // Corrected color
        ),
      ),
      backgroundColor: Colors.blueAccent,
      elevation: 4,
      actions: [
        IconButton(
          icon: const Icon(Icons.chat, color: Colors.white),
          onPressed: () {
            // Action pour l'icône de chat
          },
        ),
        IconButton(
          icon: const Icon(Icons.notifications, color: Colors.white),
          onPressed: () {
            // Action pour l'icône de notifications
          },
        ),
        // IconButton(
        // icon: const Icon(
        //   Icons.search,
        //   semanticLabel: 'search',
        // ),
        // onPressed: () {
        //   print('Search button');
        // },
        // ),
        IconButton(
          icon: const Icon(Icons.tune,
              semanticLabel: 'filter', color: Colors.white),
          onPressed: () {
            print('Filter button');
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
