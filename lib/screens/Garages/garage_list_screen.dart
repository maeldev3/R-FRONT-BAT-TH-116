import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/screens/Location/location.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/widgets/Garages/AllGarages/all_garages.dart';
import 'package:automoto/widgets/Garages/menu_floating_garage.dart';
import 'package:flutter/material.dart';
import 'package:automoto/screens/Garages/garage_detail_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class GaragesListScreen extends StatefulWidget {
  const GaragesListScreen({super.key});

  @override
  State<GaragesListScreen> createState() => _GaragesListScreenState();
}

class _GaragesListScreenState extends State<GaragesListScreen> {
  late Future<List<Garage>> futureGarages;

  @override
  void initState() {
    super.initState();
    futureGarages = GaragesService().fetchAllGarages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBarGarages(),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                SearchSection(),
                AllGarageWidget(),
              ],
            ),
          ),
          Positioned(
            bottom: 10, // Position du bouton à partir du bas
            right: 10, // Position du bouton à partir de la droite
            child: MenuFloatingButton(), // Ajouter le menu flottant ici
          ),
        ],
      ),
    );
  }
}

class MyAppBarGarages extends StatelessWidget implements PreferredSizeWidget {
  Size get preferredSize => new Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actions: [
        IconButton(
            onPressed: null,
            icon: Icon(
              Icons.favorite_outline_rounded,
              color: Colors.black,
              size: 20,
            )),
        IconButton(
          onPressed: () {
            // Redirection vers une nouvelle page lorsque l'utilisateur clique sur l'icône place
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Location(),
              ),
            );
          },
          icon: Icon(
            Icons.place,
            color: Colors.black,
            size: 20,
          ),
        ),
      ],
      centerTitle: true,
      backgroundColor: Colors.white,
    );
  }
}

class SearchSection extends StatelessWidget {
  const SearchSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],
      padding: EdgeInsets.fromLTRB(10, 25, 10, 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Recherche',
                    prefixIcon: Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  ),
                ),
              ),
              SizedBox(width: 10),
              // IconButton(
              //   icon: Icon(Icons.tune, color: Colors.blue),
              //   onPressed: () {},
              // ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300], // Couleur de fond grise pour l'icône
                  borderRadius: BorderRadius.circular(12), // Arrondir les coins
                ),
                child: IconButton(
                  icon: Icon(Icons.tune,
                      color: Colors.blue), // Couleur de l'icône
                  onPressed: () {},
                ),
              ),
            ],
          ),
          // SizedBox(
          //   height: 30,
          // ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Container(
              //   margin: EdgeInsets.all(10),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text(
              //         'Garage',
              //         style:
              //             GoogleFonts.nunito(color: Colors.grey, fontSize: 15),
              //       ),
              //       SizedBox(
              //         height: 8,
              //       ),
              //       Text(
              //         'Garage list',
              //         style:
              //             GoogleFonts.nunito(color: Colors.black, fontSize: 17),
              //       ),
              //     ],
              //   ),
              // ),
              // Container(
              //   margin: EdgeInsets.all(10),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text(
              //         'Garage',
              //         style:
              //             GoogleFonts.nunito(color: Colors.grey, fontSize: 15),
              //       ),
              //       SizedBox(
              //         height: 8,
              //       ),
              //       Text(
              //         'Garage list',
              //         style:
              //             GoogleFonts.nunito(color: Colors.black, fontSize: 17),
              //       ),
              //     ],
              //   ),
              // )
            ],
          )
        ],
      ),
    );
  }
}
