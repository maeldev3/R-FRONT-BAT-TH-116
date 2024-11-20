import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/models/services/services_model.dart';
import 'package:automoto/screens/motifsServices/motifService_detail_screen.dart';
import 'package:automoto/services/Motifs/motifs_service.dart';
import 'package:automoto/widgets/MotifServices/AllMotifServiceDetail.dart';
import 'package:automoto/widgets/MotifServices/allMotifWidget.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../config.dart';
import '../screens/reparation/reparation_screen.dart';
import '../screens/controletechnique/controletechnique.dart';
import '../screens/diagnostique/diagnostic_screen.dart';
import '../screens/entretien/entretien_screen.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({super.key});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  late Future<List<Motifs>> futureMotifs;
  final MotifsService _motifsService = MotifsService();

  List<Motifs> _motifsList = [];

  @override
  void initState() {
    super.initState();
    // futureMotifs = _motifsService.fetchAllMotifs();
    // _loadMotifs();
  }

// //Load listes des motifs
//   Future<void> _loadMotifs() async {
//     try {
//       List<Motifs> motifs = await _motifsService.fetchAllMotifs();
//       setState(() {
//         _motifsList = motifs;
//       });
//     } catch (e) {
//       Fluttertoast.showToast(
//           msg: 'Erreur lors de la récupération des Motifs: $e',
//           toastLength: Toast.LENGTH_LONG,
//           gravity: ToastGravity.BOTTOM);
//     }
//   }

//   Future<List<Services>> _loadServicesByMotif(int motifId) async {
//     try {
//       return await _motifsService.fetchAllServicesByMotifId(motifId);
//     } catch (e) {
//       Fluttertoast.showToast(
//         msg: 'Erreur lors de la récupération des Services d\'un Motif: $e',
//         toastLength: Toast.LENGTH_LONG,
//         gravity: ToastGravity.BOTTOM,
//       );
//       return [];
//     }
//   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileSection(),
            const SizedBox(height: 20),
            _buildServiceCard('Garage', 'Service exclusif pour nos membres'),
            const SizedBox(height: 20),
            const Text('Services',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const AllMotifWidget(),
            const SizedBox(height: 20),
            const Text('Voiture en entretien',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(width: 20),
            _buildVehiclesInServiceSection(),
            const SizedBox(height: 20),
            _buildInterventionsSection(),
            const SizedBox(height: 20),
            const Text('Motos en entretien',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(width: 20),
            _buildMotorcyclesSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return Row(
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(AppConfig.defaultvehicule),
          radius: 30,
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('AutoMoto Garage',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Client Privilégié', style: TextStyle(color: Colors.black)),
          ],
        ),
        Spacer(),
        _buildProfileStat('4', 'Ent'),
        SizedBox(width: 10),
        _buildProfileStat('28', 'Rép'),
        SizedBox(width: 10),
        _buildProfileStat('3', 'Pan'),
      ],
    );
  }

  Widget _buildMyServicesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Mes Services',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: [
            _buildOrderIcon(Icons.build, 'Entretien', Colors.orange),
            _buildOrderIcon(
                Icons.fact_check, 'Contrôle technique', Colors.green),
            _buildOrderIcon(Icons.engineering, 'Diagnostique', Colors.blue),
            _buildOrderIcon(Icons.car_repair, 'Réparation', Colors.red),
            _buildOrderIcon(
                Icons.miscellaneous_services, 'Vidange', Colors.purple),
            _buildOrderIcon(
                Icons.check_circle, 'AutoMoto Entretien', Colors.teal),
          ],
        ),
      ],
    );
  }

  Widget _buildInterventionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Interventions Disponibles',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: [
            _buildServiceIcon(
                Icons.engineering, 'Mécanique', Colors.blueAccent),
            _buildServiceIcon(
                Icons.electrical_services, 'Électrique', Colors.orange),
            _buildServiceIcon(
                Icons.cleaning_services, 'Nettoyage', Colors.green),
            _buildServiceIcon(
                Icons.check_circle, 'Contrôle qualité', Colors.red),
            _buildServiceIcon(Icons.warning, 'Sécurité', Colors.yellow),
            _buildServiceIcon(Icons.build, 'Réparation', Colors.purple),
          ],
        ),
      ],
    );
  }

// Section des véhicules en entretien
  Widget _buildVehiclesInServiceSection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(height: 10),
          _buildVehicleItemLuxeCard(AppConfig.vr, 'v-r'), // Image VR
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.vr1, 'v-r1'), // Image VR1
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.vr2, 'v-r2'), // Image VR2
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.vr3, 'v-r3'), // Image VR3
          SizedBox(width: 10),
        ],
      ),
    );
  }

  // Fonction pour construire l'élément de carte de véhicule de luxe
  Widget _buildVehicleItemLuxeCard(String imageUrl, vehicle) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image de la voiture
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              height: 120,
              width: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  AppConfig.defaultvehicule,
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          SizedBox(width: 10),
          // Icône de favoris
        ],
      ),
    );
  }

  // Section des motos
  Widget _buildMotorcyclesSection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(height: 10),
          _buildVehicleItemLuxeCard(AppConfig.motos, 'x'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.motos_1, 'q'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.motos_2, 'q'),
          SizedBox(width: 10),
        ],
      ),
    );
  }

  // Widget pour le card d'un véhicule
  Widget _buildVehicleCard(String imageUrl) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Column(
          children: [
            Image.network(
              imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // Widget pour le card d'une moto
  Widget _buildMotorcycleCard(String imageUrl) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Column(
          children: [
            Image.network(
              imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 8),
            Text(
              'Moto', // Remplacer par des informations dynamiques si nécessaire
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // Méthode pour construire l'icône d'un véhicule
  Widget _buildVehicleIcon(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 30,
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 5),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }

  // Méthode pour construire une icône de service
  Widget _buildServiceIcon(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 30,
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 5),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }

  // Méthode pour construire une icône de commande
  Widget _buildOrderIcon(IconData icon, String label, Color color) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child:
                Icon(icon, color: Colors.white, size: 30), // Ajout de la taille
          ),
        ),
        const SizedBox(height: 10),
        Text(label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12)), // Texte plus petit
      ],
    );
  }

  IconData _getMotifIcon(String motifName) {
    switch (motifName) {
      case 'Entretien':
        return Icons.build;
      case 'Réparation':
        return Icons.car_repair;
      case 'Contrôle technique':
        return Icons.fact_check;
      case 'Diagnostic':
        return Icons.engineering;
      case 'Autres Services':
        return Icons.check_circle;
      default:
        return Icons.settings; // Icône par défaut
    }
  }

  Color _getMotifColor(String motifName) {
    switch (motifName) {
      case 'Entretien':
        return Colors.orange;
      case 'Réparation':
        return Colors.blueAccent;
      case 'Contrôle technique':
        return Colors.green;
      case 'Diagnostic':
        return Colors.red;
      case 'Autres Services':
        return Colors.blue;
      default:
        return Colors.grey; // Couleur par défaut
    }
  }

  // Méthode pour construire un statut de profil
  Widget _buildProfileStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 18),
        ),
        Text(label, style: TextStyle(color: Colors.black54)),
      ],
    );
  }

  // Widget pour construire la carte de service
  Widget _buildServiceCard(String title, String subtitle) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.lightBlueAccent, Colors.blueAccent],
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              Text(subtitle, style: TextStyle(color: Colors.white70)),
            ],
          ),
          SizedBox(
            width: 70,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              onPressed: () {},
              child: Text(
                'Voir',
                style: TextStyle(fontSize: 11),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceIcons(IconData icon, String text, Color color) {
    return Column(
      children: [
        Icon(icon, size: 30, color: color),
        SizedBox(height: 5),
        Text(text),
      ],
    );
  }
}

// import 'package:automoto/models/motifs/motif_model.dart';
// import 'package:automoto/models/services/services_model.dart';
// import 'package:automoto/screens/motifsServices/motifService_detail_screen.dart';
// import 'package:automoto/services/Motifs/motifs_service.dart';
// import 'package:automoto/widgets/MotifServices/AllMotifServiceDetail.dart';
// import 'package:automoto/widgets/MotifServices/allMotifWidget.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import '../config.dart';
// import '../screens/reparation/reparation_screen.dart';
// import '../screens/controletechnique/controletechnique.dart';
// import '../screens/diagnostique/diagnostic_screen.dart';
// import '../screens/entretien/entretien_screen.dart';

// class ServiceScreen extends StatefulWidget {
//   const ServiceScreen({super.key});

//   @override
//   State<ServiceScreen> createState() => _ServiceScreenState();
// }

// class _ServiceScreenState extends State<ServiceScreen> {
//   late Future<List<Motifs>> futureMotifs;
//   final MotifsService _motifsService = MotifsService();
//   List<Motifs> _motifsList = [];

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 0.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildProfileSection(),
//             const SizedBox(height: 20),
//             _buildServiceCard('Garage', 'Service exclusif pour nos membres'),
//             const SizedBox(height: 20),
//             _buildSectionTitle('Services'),
//             const SizedBox(height: 10),
//             const AllMotifWidget(),
//             const SizedBox(height: 20),
//             _buildSectionTitle('Voiture en entretien'),
//             const SizedBox(width: 20),
//             _buildVehiclesInServiceSection(),
//             const SizedBox(height: 20),
//             _buildInterventionsSection(),
//             const SizedBox(height: 20),
//             _buildSectionTitle('Motos en entretien'),
//             const SizedBox(width: 20),
//             _buildMotorcyclesSection(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildProfileSection() {
//     return Row(
//       children: [
//         CircleAvatar(
//           backgroundImage: NetworkImage(AppConfig.defaultvehicule),
//           radius: 30,
//         ),
//         const SizedBox(width: 10),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text('AutoMoto Garage',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             const Text('Client Privilégié',
//                 style: TextStyle(color: Colors.black)),
//           ],
//         ),
//         const Spacer(),
//         _buildProfileStat('4', 'Ent'),
//         const SizedBox(width: 10),
//         _buildProfileStat('28', 'Rép'),
//         const SizedBox(width: 10),
//         _buildProfileStat('3', 'Pan'),
//       ],
//     );
//   }

//   Widget _buildProfileStat(String value, String label) {
//     return Column(
//       children: [
//         Text(value,
//             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//         Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
//       ],
//     );
//   }

//   Widget _buildSectionTitle(String title) {
//     return Text(
//       title,
//       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//     );
//   }

//   Widget _buildServiceCard(String title, String subtitle) {
//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
//         subtitle: Text(subtitle),
//       ),
//     );
//   }

//   Widget _buildVehiclesInServiceSection() {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: [
//           _buildVehicleItemCard(AppConfig.vr, 'v-r'),
//           _buildVehicleItemCard(AppConfig.vr1, 'v-r1'),
//           _buildVehicleItemCard(AppConfig.vr2, 'v-r2'),
//           _buildVehicleItemCard(AppConfig.vr3, 'v-r3'),
//         ],
//       ),
//     );
//   }

//   Widget _buildVehicleItemCard(String imageUrl, String vehicleId) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.grey,
//             spreadRadius: 2,
//             blurRadius: 5,
//             offset: Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Image.network(
//               imageUrl,
//               height: 120,
//               width: 150,
//               fit: BoxFit.cover,
//               errorBuilder: (context, error, stackTrace) {
//                 return Image.network(AppConfig.defaultvehicule,
//                     height: 100, width: 100, fit: BoxFit.cover);
//               },
//             ),
//           ),
//           const SizedBox(width: 10),
//         ],
//       ),
//     );
//   }

//   Widget _buildMotorcyclesSection() {
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: [
//           _buildVehicleItemCard(AppConfig.motos, 'x'),
//           _buildVehicleItemCard(AppConfig.motos_1, 'q'),
//           _buildVehicleItemCard(AppConfig.motos_2, 'q'),
//         ],
//       ),
//     );
//   }

//   Widget _buildInterventionsSection() {
//     return GridView.count(
//       crossAxisCount: 3,
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       children: [
//         _buildServiceIcon(Icons.engineering, 'Mécanique', Colors.blueAccent),
//         _buildServiceIcon(
//             Icons.electrical_services, 'Électrique', Colors.orange),
//         _buildServiceIcon(Icons.cleaning_services, 'Nettoyage', Colors.green),
//         _buildServiceIcon(Icons.check_circle, 'Contrôle qualité', Colors.red),
//         _buildServiceIcon(Icons.warning, 'Sécurité', Colors.yellow),
//         _buildServiceIcon(Icons.build, 'Réparation', Colors.purple),
//       ],
//     );
//   }

//   Widget _buildServiceIcon(IconData icon, String label, Color color) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         CircleAvatar(
//           backgroundColor: color,
//           radius: 30,
//           child: Icon(icon, color: Colors.white),
//         ),
//         const SizedBox(height: 5),
//         Text(label, textAlign: TextAlign.center),
//       ],
//     );
//   }
// }
