// import 'package:flutter/material.dart';
// import '../screens/home_screen.dart';
// import '../screens/checking_screen.dart';
// import '../screens/vehicle_screen.dart';
// import '../screens/appointment_screen.dart';

// class BottomNavigationBarWidget extends StatefulWidget {
//   const BottomNavigationBarWidget({Key? key}) : super(key: key);

//   @override
//   _BottomNavigationBarWidgetState createState() =>
//       _BottomNavigationBarWidgetState();
// }

// class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget> {
//   int _selectedIndex = 0;

//   final List<Widget> _screens = const [
//     HomeScreen(),
//     CheckingScreen(),
//     VehicleScreen(),
//     AppointmentScreen(),
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: 'Accueil',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.check),
//             label: 'Checking',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.directions_car),
//             label: 'Véhicule',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calendar_today),
//             label: 'Rendez-vous',
//           ),
//         ],

//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//         selectedItemColor: Colors.black,
//         unselectedItemColor: Colors.black,
//         backgroundColor: Colors.white,
//       ),
//     );
//   }
// }

import 'package:automoto/screens/garages/garage_list_screen.dart';
import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/checking_screen.dart';
import '../screens/service_screen.dart';
import '../screens/vehicle_screen.dart';
import '../screens/appointment_screen.dart';

class BottomNavigationBarWidget extends StatefulWidget {
  const BottomNavigationBarWidget({Key? key}) : super(key: key);

  @override
  _BottomNavigationBarWidgetState createState() =>
      _BottomNavigationBarWidgetState();
}

class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    GaragesListScreen(),
    // AppointmentScreen(),
    VehicleScreen(),
    ServiceScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex], // Le contenu de la page actuelle
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.car_repair),
            label: 'Garages',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: 'Véhicules',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.handyman),
            label: 'Services',
          ),
        ],
        currentIndex: _selectedIndex, // Index actuel de l'élément actif
        onTap: _onItemTapped, // Méthode à appeler quand un élément est tapé
        selectedItemColor: Colors.blue, // Couleur bleue pour l'élément actif
        unselectedItemColor:
            Colors.grey, // Couleur grise pour les éléments inactifs
        backgroundColor: Colors.white, // Fond blanc pour la barre de navigation
        type: BottomNavigationBarType
            .fixed, // Fixe les éléments (pour garder tous les labels visibles)
      ),
    );
  }
}
