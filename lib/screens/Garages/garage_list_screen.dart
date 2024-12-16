import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/screens/Location/location.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/widgets/Garages/AllGarages/all_garages.dart';
import 'package:automoto/widgets/Garages/menu_floating_garage.dart';
import 'package:flutter/material.dart';
import 'package:automoto/screens/Garages/garage_detail_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/Garages/AllGarages/garage_skeleton.dart';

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
    print('futureGarages $futureGarages');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // SingleChildScrollView(
          //   child: Column(
          //     children: [
          // SearchSection(),
          //       FutureBuilder<List<Garage>>(
          //         future: futureGarages,
          //         builder: (context, snapshot) {
          //           if (snapshot.connectionState == ConnectionState.waiting) {
          //             return Center(
          //               child: Padding(
          //                 padding: EdgeInsets.symmetric(vertical: 20.0),
          // child: Column(
          //   children: List.generate(
          //       2, (index) => const GarageSkeleton()),
          // ),
          //               ),
          //             );
          //           } else if (snapshot.hasError) {
          //             print('snapshot.error ${snapshot.error}');
          //             return Center(
          //               child:
          //                   Text("Erreur de chargement 1 : ${snapshot.error}"),
          //             );
          //           } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
          //             return ListView.builder(
          //               shrinkWrap: true,
          //               physics: NeverScrollableScrollPhysics(),
          //               itemCount: snapshot.data!.length,
          //               itemBuilder: (context, index) {
          //                 final garage = snapshot.data![index];
          //                 return GestureDetector(
          //                   onTap: () {
          //                     Navigator.push(
          //                       context,
          //                       PageRouteBuilder(
          //                         pageBuilder: (context, animation,
          //                                 secondaryAnimation) =>
          //                             // VehicleReparedScreen(),
          //                             GarageDetailScreen(garage: garage),
          //                         transitionsBuilder: (context, animation,
          //                             secondaryAnimation, child) {
          //                           const begin =
          //                               Offset(1.0, 0.0); // Commence à droite
          //                           const end = Offset
          //                               .zero; // Se termine à la position d'origine
          //                           final tween = Tween(begin: begin, end: end);
          //                           final offsetAnimation =
          //                               animation.drive(tween);

          //                           return SlideTransition(
          //                             position: offsetAnimation,
          //                             child: child, // La nouvelle page
          //                           );
          //                         },
          //                       ),
          //                     );
          //                   },
          //                   child: AllGarageWidget(),
          //                 );
          //               },
          //             );
          //           } else {
          //             return const Center(
          //                 child: Text("Aucun garage disponible."));
          //           }
          //         },
          //       ),
          //     ],
          //   ),
          // ),

          AllGarageWidget(),
          Positioned(
            bottom: 10,
            right: 10,
            child: MenuFloatingButton(),
          ),
        ],
      ),
    );
  }
}

// class SearchSection extends StatelessWidget {
//   const SearchSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.grey[200],
//       padding: EdgeInsets.fromLTRB(10, 25, 10, 10),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: 'Recherche',
//                     prefixIcon: Icon(Icons.search),
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     contentPadding:
//                         EdgeInsets.symmetric(vertical: 10, horizontal: 15),
//                   ),
//                 ),
//               ),
//               SizedBox(width: 10),
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: IconButton(
//                   icon: Icon(Icons.tune, color: Colors.blue),
//                   onPressed: () {},
//                 ),
//               ),
//               SizedBox(width: 10),
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: IconButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => Location(),
//                       ),
//                     );
//                   },
//                   icon: Icon(
//                     Icons.place,
//                     color: Colors.black,
//                     size: 20,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 15),
//         ],
//       ),
//     );
//   }
// }
