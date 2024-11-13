import 'package:automoto/screens/Garages/add_garages_screen.dart';
import 'package:flutter/material.dart';

class MenuFloatingButton extends StatefulWidget {
  @override
  _MenuFloatingButtonState createState() => _MenuFloatingButtonState();
}

class _MenuFloatingButtonState extends State<MenuFloatingButton> {
  bool isMenuOpen = false;

  void toggleMenu() {
    setState(() {
      isMenuOpen = !isMenuOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (isMenuOpen) ...[
          FloatingActionButton(
            heroTag: 'Ajouter garages',
            onPressed: () async {
              // Ouvre l'écran d'ajout d'utilisateur
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddGarageScreen()),
              );
            },
            child: Icon(Icons.add),
          ),
          SizedBox(height: 10),
          // FloatingActionButton(
          //   heroTag: 'Liste Garages',
          //   onPressed: () {
          //     print("Twitter action");
          //   },
          //   child: Icon(Icons.list),
          // ),
          // SizedBox(height: 10),
        ],
        SizedBox(
          width: 55.0, // Largeur personnalisée
          height: 55.0, // Hauteur personnalisée
          child: FloatingActionButton(
            heroTag: 'main',
            onPressed: toggleMenu,
            child: Icon(
              isMenuOpen ? Icons.close : Icons.add,
              color: Colors.white,
              size: 20.0, // Taille de l'icône ajustée
            ),
            backgroundColor: Colors.blueAccent,
          ),
        )
      ],
    );
  }
}
