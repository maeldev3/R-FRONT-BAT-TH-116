import 'package:automoto/screens/brand/list_brand.dart';
import 'package:automoto/screens/diagnostique/diagnostic_screen.dart';
import 'package:automoto/screens/garages/garage_list_screen.dart';
import 'package:automoto/screens/my%20search/my_serach_screen.dart';

import 'package:automoto/widgets/Appoitment/all_appoitment.dart';
import 'package:automoto/widgets/MotifServices/allMotifWidget.dart';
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
    GaragesListScreen(
      filters: {'speciality': ''},
      filterMotif: [],
      filterServiceIds: [],
    ),
    VehicleScreen(),
    MySerachScreen(),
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
            label: 'Découvrir',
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
            icon: Icon(Icons.search), // Ajout de l'icône de recherche
            label: 'Recherche', // Label pour l'icône de recherche
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.handyman),
            label: 'Services',
          ),
        ],
        currentIndex: _selectedIndex, // Index actuel de l'élément actif
        onTap: _onItemTapped, // Méthode à appeler quand un élément est tapé
        selectedItemColor:
            Colors.blueGrey[700], // Couleur bleue pour l'élément actif
        unselectedItemColor:
            Colors.grey, // Couleur grise pour les éléments inactifs
        backgroundColor: Colors.white, // Fond blanc pour la barre de navigation
        type: BottomNavigationBarType
            .fixed, // Fixe les éléments (pour garder tous les labels visibles)
      ),
    );
  }
}
