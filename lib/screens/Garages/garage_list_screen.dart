import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/widgets/Garages/AllGarages/all_garages.dart';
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            SearchSection(),
            AllGarageWidget(),
            Container(
              height: 1300,
              color: Colors.yellow,
            ),
          ],
        ),
      ),
    );
  }
}

class MyAppBarGarages extends StatelessWidget implements PreferredSizeWidget {
  Size get preferredSize => new Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
          onPressed: null,
          icon: Icon(
            Icons.arrow_back,
            color: Colors.black,
            size: 20,
          )),
      title: Text(
        "Explore",
        style: GoogleFonts.nunito(
            color: Colors.black, fontSize: 22, fontWeight: FontWeight.w600),
      ),
      actions: [
        IconButton(
            onPressed: null,
            icon: Icon(
              Icons.favorite_outline_rounded,
              color: Colors.black,
              size: 20,
            )),
        IconButton(
            onPressed: null,
            icon: Icon(
              Icons.place,
              color: Colors.black,
              size: 20,
            )),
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
            children: [
              Expanded(
                  child: Container(
                padding: EdgeInsets.only(left: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 4,
                        offset: Offset(0, 3))
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                      hintText: "Recherche d'un Garage",
                      contentPadding: EdgeInsets.all(10),
                      border: InputBorder.none),
                ),
              )),
              SizedBox(
                width: 10,
              ),
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.green,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey, blurRadius: 4, offset: Offset(0, 4))
                  ],
                  borderRadius: BorderRadius.all(
                    Radius.circular(25),
                  ),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    print("Mandeha");
                  },
                  child: Icon(
                    Icons.search,
                    color: const Color.fromARGB(255, 218, 14, 14),
                    size: 25,
                  ),
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(1),
                  ),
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
              Container(
                margin: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Garage',
                      style:
                          GoogleFonts.nunito(color: Colors.grey, fontSize: 15),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text(
                      'Garage list',
                      style:
                          GoogleFonts.nunito(color: Colors.black, fontSize: 17),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Garage',
                      style:
                          GoogleFonts.nunito(color: Colors.grey, fontSize: 15),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Text(
                      'Garage list',
                      style:
                          GoogleFonts.nunito(color: Colors.black, fontSize: 17),
                    ),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

// class _AllGarages extends State<GaragesListScreen> {
//   late Future<List<Garage>> futureGarages;

//   @override
//   void initState() {
//     super.initState();
//     futureGarages = GaragesService().fetchAllGarages();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: FutureBuilder<List<Garage>>(
//         future: futureGarages,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(
//               child: Text("Erreur de chargement : ${snapshot.error}"),
//             );
//           } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
//             return ListView.builder(
//               itemCount: snapshot.data!.length,
//               itemBuilder: (context, index) {
//                 final garage = snapshot.data![index];

//                 print("GARsssGA=$garage");
//                 return ListTile(
//                   title: Text(garage.name),
//                   subtitle: Text(garage.ville ?? 'Ville non spécifiée'),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) =>
//                             GarageDetailScreen(garage: garage),
//                       ),
//                     );
//                   },
//                 );
//               },
//             );
//           } else {
//             return const Center(child: Text("Aucun garage disponible."));
//           }
//         },
//       ),
//     );
//   }
// }
