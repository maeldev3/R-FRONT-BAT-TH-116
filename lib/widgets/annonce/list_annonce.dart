// import 'package:automoto/api/api_vehicle.dart';
// import 'package:automoto/config.dart';
// import 'package:automoto/models/client/client_model.dart';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:automoto/models/vehicle.dart';
// import 'package:automoto/services/Customers/customers_service.dart';
// import 'package:automoto/services/Garages/garages_service.dart';
// import 'package:flutter/material.dart';
// import '../../models/annonce.dart';
// import 'package:intl/intl.dart';
// import './detail_annonce.dart';
// import 'package:timeago/timeago.dart' as timeago;

// class AnnonceCard extends StatefulWidget {
//   final Annonce annonce;
//   final Function(Annonce) onEdit;
//   final Function(Annonce) onDelete;

//   const AnnonceCard({
//     Key? key,
//     required this.annonce,
//     required this.onEdit,
//     required this.onDelete,
//   }) : super(key: key);

//   @override
//   _AnnonceCardState createState() => _AnnonceCardState();
// }

// class _AnnonceCardState extends State<AnnonceCard> with WidgetsBindingObserver {
//   List<Garage> allGarages = [];
//   // List<Client> allCustomers = [];
//   Client? _client;
//   Vehicle? _vehicle;
//   Garage? _garage;

//   final GaragesService _garagesService = GaragesService();
//   final CustomersService _customersService = CustomersService();
//   final ApiVehicle _vehicleService = ApiVehicle();

//   @override
//   void initState() {
//     super.initState();
//     timeago.setLocaleMessages('fr', timeago.FrMessages());
//     WidgetsBinding.instance.addObserver(this);
//     _fetchData();
//     _fetchClient();
//     _fetchVehicle();
//     _fetchGarage();
//   }

//   void _fetchData() {
//     _garagesService.fetchAllGarages().then((garages) {
//       setState(() {
//         allGarages = garages;
//       });
//     });

//     // _customersService.fetchAllClients().then((customers) {
//     //   setState(() {
//     //     allCustomers = customers;
//     //   });
//     // });

//     // _customersService.getClientById(widget.annonce.client_id!);
//   }

//   Future<void> _fetchClient() async {
//     try {
//       final client =
//           await _customersService.getClientById(widget.annonce.client_id!);
//       setState(() {
//         _client = client;
//       });
//       print(client);
//     } catch (error) {
//       print(error);
//     }
//   }

//   Future<void> _fetchVehicle() async {
//     try {
//       final vehicle =
//           await _vehicleService.getVehicleById(widget.annonce.automoto_id!);
//       setState(() {
//         _vehicle = vehicle;
//       });
//     } catch (error) {
//       print(error);
//     }
//   }

//   Future<void> _fetchGarage() async {
//     try {
//       final garage =
//           await _garagesService.getGarageById(widget.annonce.garage_id!);
//       setState(() {
//         _garage = garage;
//       });
//     } catch (error) {
//       print(error);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           PageRouteBuilder(
//             pageBuilder: (context, animation, secondaryAnimation) =>
//                 AnnonceDetailPage(
//               annonce: widget.annonce,
//               client: _client,
//               vehicle: _vehicle,
//               garage: _garage,
//             ),
//             transitionsBuilder:
//                 (context, animation, secondaryAnimation, child) {
//               const begin = Offset(0.0, 1.0);
//               const end = Offset.zero;
//               const curve = Curves.easeInOut;

//               final tween =
//                   Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
//               final offsetAnimation = animation.drive(tween);

//               return SlideTransition(
//                 position: offsetAnimation,
//                 child: child,
//               );
//             },
//           ),
//         );
//       },
//       child: Card(
//         margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//         elevation: 4,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildHeader(),
//               SizedBox(height: 16),
//               _buildImage(),
//               SizedBox(height: 12),
//               _buildTitleAndIcon(),
//               SizedBox(height: 8),
//               _buildDescription(),
//               _buildPublicationDate(),
//               SizedBox(height: 12),
//               // _buildActions(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Row(
//       children: [
//         CircleAvatar(
//           backgroundImage: _client != null && _client!.images.isNotEmpty
//               ? NetworkImage(_client!.images[0].url)
//               : NetworkImage(
//                   'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0'),
//           radius: 24,
//         ),
//         SizedBox(width: 10),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               // widget.annonce.client_id.toString(),
//               _client?.name ?? 'Aucun nom',
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//             ),
//             Text(
//               widget.annonce.datePublication != null
//                   ? timeago.format(widget.annonce.datePublication!,
//                       locale: 'fr')
//                   : 'Date inconnue',
//               style: TextStyle(color: Colors.grey, fontSize: 12),
//             ),
//           ],
//         ),
//         Spacer(),
//         _buildPopupMenu(),
//       ],
//     );
//   }

//   Widget _buildPopupMenu() {
//     return PopupMenuButton<String>(
//       icon: Icon(Icons.more_vert),
//       onSelected: (value) {
//         if (value == 'edit') {
//           widget.onEdit(widget.annonce);
//         } else if (value == 'delete') {
//           widget.onDelete(widget.annonce);
//         }
//       },
//       itemBuilder: (BuildContext context) => [
//         PopupMenuItem<String>(
//           value: 'edit',
//           child: Row(
//             children: [
//               Icon(Icons.edit, color: Colors.blue),
//               SizedBox(width: 8),
//               Text('Edit'),
//             ],
//           ),
//         ),
//         PopupMenuItem<String>(
//           value: 'delete',
//           child: Row(
//             children: [
//               Icon(Icons.delete, color: Colors.red),
//               SizedBox(width: 8),
//               Text('Delete'),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   // Widget _buildImage() {
//   //   return ClipRRect(
//   //     borderRadius: BorderRadius.circular(8),
//   //     child: Image.network(
//   //       widget.annonce.imageUrl != null && widget.annonce.imageUrl!.isNotEmpty
//   //           ? widget.annonce.imageUrl!
//   //           : 'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
//   //       height: 200,
//   //       width: double.infinity,
//   //       fit: BoxFit.cover,
//   //     ),
//   //   );
//   // }

//   Widget _buildImage() {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(8),
//       child: Image.network(
//         // Vérifie que _vehicle et sa liste d'images ne sont pas nulles ou vides
//         _vehicle != null &&
//                 _vehicle!.images.isNotEmpty &&
//                 _vehicle!.images[0].url != null
//             ? _vehicle!.images[0].url!
//             : AppConfig.defaultvehicule, // Image par défaut
//         height: 200,
//         width: double.infinity,
//         fit: BoxFit.cover,
//       ),
//     );
//   }

//   Widget _buildTitleAndIcon() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           widget.annonce.title ?? 'No Title',
//           style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: Colors.blueAccent),
//         ),
//         CircleAvatar(
//           radius: 12,
//           backgroundColor: Colors.yellow,
//           child: Icon(
//             Icons.build,
//             color: Colors.white,
//             size: 16,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildDescription() {
//     return Text(
//       widget.annonce.description ?? 'No Description',
//       style: TextStyle(fontSize: 16),
//     );
//   }

//   Widget _buildPublicationDate() {
//     return Text(
//       "Date d'éxpiration le : ${widget.annonce.dateExpiration != null ? DateFormat.yMMMd().format(widget.annonce.dateExpiration!) : 'Date inconnue'}",
//       style: TextStyle(fontSize: 12, color: Colors.grey),
//     );
//   }

//   Widget _buildActions() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Row(
//           children: [
//             Icon(Icons.thumb_up_alt_outlined, color: Colors.grey),
//             SizedBox(width: 4),
//             Text('25', style: TextStyle(color: Colors.grey)),
//           ],
//         ),
//         Row(
//           children: [
//             Icon(Icons.comment_outlined, color: Colors.grey),
//             SizedBox(width: 4),
//             Text('10', style: TextStyle(color: Colors.grey)),
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'package:automoto/api/api_vehicle.dart';
import 'package:automoto/config.dart';
import 'package:automoto/models/annonce.dart';
import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/vehicle.dart';
import 'package:automoto/services/Customers/customers_service.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import './detail_annonce.dart';
import 'package:timeago/timeago.dart' as timeago;

class AnnonceCard extends StatefulWidget {
  final Annonce annonce;
  final Function(Annonce) onEdit;
  final Function(Annonce) onDelete;

  const AnnonceCard({
    Key? key,
    required this.annonce,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  _AnnonceCardState createState() => _AnnonceCardState();
}

class _AnnonceCardState extends State<AnnonceCard> with WidgetsBindingObserver {
  List<Garage> allGarages = [];
  Client? _client;
  Vehicle? _vehicle;
  Garage? _garage;

  final GaragesService _garagesService = GaragesService();
  final CustomersService _customersService = CustomersService();
  final ApiVehicle _vehicleService = ApiVehicle();

  @override
  void initState() {
    super.initState();
    timeago.setLocaleMessages('fr', timeago.FrMessages());
    WidgetsBinding.instance.addObserver(this);
    _fetchData();
    _fetchClient();
    _fetchVehicle();
    _fetchGarage();
  }

  void _fetchData() {
    _garagesService.fetchAllGarages().then((garages) {
      setState(() {
        allGarages = garages;
      });
    }).catchError((error) {
      print('Erreur lors de la récupération des garages: $error');
    });
  }

  Future<void> _fetchClient() async {
    try {
      final client =
          await _customersService.getClientById(widget.annonce.client_id!);
      setState(() {
        _client = client;
      });
    } catch (error) {
      print('Erreur lors de la récupération du client: $error');
    }
  }

  Future<void> _fetchVehicle() async {
    try {
      final vehicle =
          await _vehicleService.getVehicleById(widget.annonce.automoto_id!);
      setState(() {
        _vehicle = vehicle;
      });
    } catch (error) {
      print('Erreur lors de la récupération du véhicule: $error');
    }
  }

  Future<void> _fetchGarage() async {
    try {
      final garage =
          await _garagesService.getGarageById(widget.annonce.garage_id!);
      setState(() {
        _garage = garage;
      });
    } catch (error) {
      print('Erreur lors de la récupération du garage: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                AnnonceDetailPage(
              annonce: widget.annonce,
              client: _client,
              vehicle: _vehicle,
              garage: _garage,
            ),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(0.0, 1.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;

              final tween =
                  Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
              final offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child,
              );
            },
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildImage(),
              const SizedBox(height: 12),
              _buildTitleAndIcon(),
              const SizedBox(height: 8),
              _buildDescription(),
              _buildPublicationDate(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        CircleAvatar(
          backgroundImage: _client != null &&
                  _client!.user != null &&
                  _client!.user!.images.isNotEmpty
              ? NetworkImage(
                  _client!.user!.images[0].url) // Utilise la première image
              : const NetworkImage(
                  'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0'), // Image par défaut
          radius: 24,
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _client?.name ?? 'Aucun nom',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              widget.annonce.datePublication != null
                  ? timeago.format(widget.annonce.datePublication!,
                      locale: 'fr')
                  : 'Date inconnue',
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        const Spacer(),
        _buildPopupMenu(),
      ],
    );
  }

  Widget _buildPopupMenu() {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        if (value == 'edit') {
          widget.onEdit(widget.annonce);
        } else if (value == 'delete') {
          widget.onDelete(widget.annonce);
        }
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem<String>(
          value: 'edit',
          child: Row(
            children: const [
              Icon(Icons.edit, color: Colors.blue),
              SizedBox(width: 8),
              Text('Edit'),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'delete',
          child: Row(
            children: const [
              Icon(Icons.delete, color: Colors.red),
              SizedBox(width: 8),
              Text('Delete'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        _vehicle != null &&
                _vehicle!.images.isNotEmpty &&
                _vehicle!.images[0].url != null
            ? _vehicle!.images[0].url!
            : AppConfig.defaultvehicule,
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildTitleAndIcon() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          widget.annonce.title ?? 'No Title',
          style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent),
        ),
        const CircleAvatar(
          radius: 12,
          backgroundColor: Colors.yellow,
          child: Icon(Icons.build, color: Colors.white, size: 16),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return Text(
      widget.annonce.description ?? 'No Description',
      style: const TextStyle(fontSize: 16),
    );
  }

  Widget _buildPublicationDate() {
    return Text(
      "Date d'expiration le : ${widget.annonce.dateExpiration != null ? DateFormat.yMMMd().format(widget.annonce.dateExpiration!) : 'Date inconnue'}",
      style: const TextStyle(fontSize: 12, color: Colors.grey),
    );
  }
}
