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
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      AddGarageScreen(),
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
