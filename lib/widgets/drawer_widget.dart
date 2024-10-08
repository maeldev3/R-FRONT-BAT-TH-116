import 'package:flutter/material.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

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
                colors: [Colors.deepPurple, Colors.purple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Accueil'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Utilisateurs'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text('Déconnexion'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          // Ajoutez d'autres éléments de menu ici
        ],
      ),
    );
  }
}





// import 'package:convex_bottom_bar/convex_bottom_bar.dart';
// import 'package:flutter/material.dart';

// const _kPages = <String, IconData>{
//   'home': Icons.home,
//   'map': Icons.map,
//   'add': Icons.add,
//   'message': Icons.message,
//   'people': Icons.people,
// };

// class ConvexAppExample extends StatefulWidget {
//   const ConvexAppExample({super.key});

//   @override
//   _ConvexAppExampleState createState() => _ConvexAppExampleState();
// }

// class _ConvexAppExampleState extends State<ConvexAppExample> {
//   TabStyle _tabStyle = TabStyle.reactCircle;

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 5,
//       initialIndex: 2,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('Convex Bottom Bar Example'),
//           backgroundColor: Colors.deepPurple,
//         ),
//         // Ajout du DrawerWidget ici
//         drawer: const DrawerWidget(),
//         body: Column(
//           children: [
//             // Si tu veux permettre à l'utilisateur de changer le style de la barre
//             DropdownButton<TabStyle>(
//               value: _tabStyle,
//               items: TabStyle.values.map((TabStyle style) {
//                 return DropdownMenuItem<TabStyle>(
//                   value: style,
//                   child: Text(style.toString().split('.').last),
//                 );
//               }).toList(),
//               onChanged: (newStyle) {
//                 setState(() => _tabStyle = newStyle!);
//               },
//             ),
//             const Divider(),
//             Expanded(
//               child: TabBarView(
//                 children: [
//                   for (final icon in _kPages.values) Icon(icon, size: 64),
//                 ],
//               ),
//             ),
//           ],
//         ),
//         // Ajout de ConvexAppBar
//         bottomNavigationBar: ConvexAppBar.badge(
//           const <int, dynamic>{3: '99+'}, // Badges
//           style: _tabStyle,
//           items: <TabItem>[
//             for (final entry in _kPages.entries)
//               TabItem(icon: entry.value, title: entry.key),
//           ],
//           onTap: (int i) {
//             print('click index=$i');
//           },
//         ),
//       ),
//     );
//   }
// }

// // DrawerWidget déjà présent dans ton code
// class DrawerWidget extends StatelessWidget {
//   const DrawerWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           const DrawerHeader(
//             decoration: BoxDecoration(
//               color: Colors.deepPurple,
//               gradient: LinearGradient(
//                 colors: [Colors.deepPurple, Colors.purple],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: Center(
//               child: Text(
//                 'Menu',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 30,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//           ListTile(
//             leading: const Icon(Icons.home),
//             title: const Text('Accueil'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.person),
//             title: const Text('Utilisateurs'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.exit_to_app),
//             title: const Text('Déconnexion'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//           // Ajoutez d'autres éléments de menu ici
//         ],
//       ),
//     );
//   }
// }
