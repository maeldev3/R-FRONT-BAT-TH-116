import 'package:automoto/screens/chat/call.dart';
import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text(
        'Daddy Moto',
        style: _appBarTextStyle,
      ),
      backgroundColor: Colors.blueGrey[700],
      // backgroundColor: Color(0XFF212121),
      elevation: 6,
      leading: _buildHamburgerMenu(context),
      actions: _buildActions(context),
    );
  }

  // Refined text style for AppBar
  static const TextStyle _appBarTextStyle = TextStyle(
    fontWeight: FontWeight.w700, // Slightly lighter for elegance
    fontSize: 26,
    color: Colors.white,
    letterSpacing: 1.2, // Add spacing between letters for a cleaner look
  );

  // Method to create the hamburger menu button
  Widget _buildHamburgerMenu(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.menu, color: Colors.white),
      onPressed: () {
        Scaffold.of(context).openDrawer(); // Opens the Drawer
      },
      tooltip: 'Menu',
    );
  }

  // Method to create action icons with refined animations
  List<Widget> _buildActions(context) {
    return [
      // _buildIconButton(Icons.chat, 'Chat', () {
      //   Navigator.push(
      //     context,
      //     PageRouteBuilder(
      //       pageBuilder: (context, animation, secondaryAnimation) =>
      //           CallsPage(),
      //       transitionsBuilder:
      //           (context, animation, secondaryAnimation, child) {
      //         var fadeAnimation =
      //             Tween(begin: 0.0, end: 1.0).animate(animation);
      //         var slideAnimation =
      //             Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
      //                 .chain(CurveTween(curve: Curves.easeInOut))
      //                 .animate(animation);

      //         return FadeTransition(
      //           opacity: fadeAnimation,
      //           child: SlideTransition(position: slideAnimation, child: child),
      //         );
      //       },
      //     ),
      //   );
      // }, messageCount: 3), // Pass the message count
      // _buildIconButton(Icons.notifications, 'Notifications', () {
      //   // You can add navigation to the Notifications screen here
      // }, notificationCount: 5), // Pass the notification count
      // _buildIconButton(Icons.more_vert, 'Filter', () {
      //   // Add the filter button action
      // }),
    ];
  }

  // Method to create an icon button with a smoother transition on tap
  IconButton _buildIconButton(
      IconData icon, String tooltip, VoidCallback onPressed,
      {int? messageCount, int? notificationCount}) {
    return IconButton(
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(icon, color: Colors.white),
          if (messageCount != null && messageCount > 0)
            Positioned(
              right: -4,
              top: -7,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Colors.red,
                child: Text(
                  '$messageCount',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          if (notificationCount != null && notificationCount > 0)
            Positioned(
              right: -4,
              top: -7,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: Colors.red,
                child: Text(
                  '$notificationCount',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
        ],
      ),
      tooltip: tooltip,
      onPressed: onPressed,
      splashColor: Colors.blueAccent.withOpacity(0.5), // Custom splash color
      highlightColor: Colors.blueAccent.withOpacity(0.3), // Highlight effect
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// Refined Drawer widget with profile section
class MenuDrawer extends StatelessWidget {
  const MenuDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          _buildDrawerHeader(),
          _buildDrawerItem(Icons.home, 'Home', () {
            Navigator.pop(context);
          }),
          _buildDrawerItem(Icons.settings, 'Settings', () {
            Navigator.pop(context);
          }),
          _buildDrawerItem(Icons.info, 'About', () {
            Navigator.pop(context);
          }),
        ],
      ),
    );
  }

  // Drawer header with a profile section and smoother style
  Widget _buildDrawerHeader() {
    return DrawerHeader(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueAccent, Colors.blue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              size: 40,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Welcome Back!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Refined method for creating Drawer items with smooth animations
  ListTile _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title),
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      tileColor: Colors.white.withOpacity(0.05),
      hoverColor: Colors.blueAccent.withOpacity(0.1), // Hover effect
    );
  }
}
