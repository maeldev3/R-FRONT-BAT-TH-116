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
    AppointmentScreen(),
    VehicleScreen(),
    AppointmentScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Acceuil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.miscellaneous_services),
            label: 'Garages',
          ),
          BottomNavigationBarItem(
            icon: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue,
              ),
              child: Icon(Icons.add, color: Colors.white),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.car_repair),
            label: 'Vehicules',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Rendez-vous',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        backgroundColor: Colors.white,
      ),
    );
  }
}
