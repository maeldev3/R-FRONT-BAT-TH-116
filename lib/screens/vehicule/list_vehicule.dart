// import 'package:flutter/material.dart';
// import '../../repositories/vehicle_repository.dart';
// import '../../models/vehicle.dart';
// import '../../widgets/vehucle/list/vehicle_item.dart';

// class ListVehicleScreen extends StatefulWidget {
//   const ListVehicleScreen({Key? key}) : super(key: key);

//   @override
//   _ListVehicleScreenState createState() => _ListVehicleScreenState();
// }

// class _ListVehicleScreenState extends State<ListVehicleScreen> {
//   final VehicleRepository vehicleRepository = VehicleRepository();
//   List<Vehicle> vehicles = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchVehicles();
//   }

//   void fetchVehicles() async {
//     setState(() {
//       isLoading = true;
//     });
//     try {
//       List<Vehicle> fetchedVehicles =
//           await vehicleRepository.fetchallVehicles();
//       setState(() {
//         vehicles = fetchedVehicles;
//         isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         isLoading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Erreur lors du chargement des véhicules : $error'),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Liste des véhicules'),
//         actions: [
//           // IconButton(
//           //   icon: const Icon(Icons.add),
//           //   onPressed: () async {
//           //     // Ajoutez ici votre logique d'ajout de véhicule
//           //   },
//           // ),
//         ],
//       ),
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             padding: EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (isLoading)
//                   Center(child: CircularProgressIndicator())
//                 else if (vehicles.isEmpty)
//                   Center(child: Text('Aucun véhicule trouvé.'))
//                 else
//                   ...vehicles
//                       .map((vehicle) => VehicleItem(vehicle: vehicle))
//                       .toList(),
//                 SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../repositories/vehicle_repository.dart';
import '../../models/vehicle.dart';
import '../../widgets/vehucle/list/vehicle_item.dart';
import '../../widgets/vehucle/list/skeleton_loading.dart'; // Importez le widget de squelette

class ListVehicleScreen extends StatefulWidget {
  const ListVehicleScreen({Key? key}) : super(key: key);

  @override
  _ListVehicleScreenState createState() => _ListVehicleScreenState();
}

class _ListVehicleScreenState extends State<ListVehicleScreen> {
  final VehicleRepository vehicleRepository = VehicleRepository();
  List<Vehicle> vehicles = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchVehicles();
  }

  void fetchVehicles() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Vehicle> fetchedVehicles =
          await vehicleRepository.fetchallVehicles();
      setState(() {
        vehicles = fetchedVehicles;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des véhicules : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des véhicules'),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isLoading)
              // Afficher plusieurs widgets de squelette pendant le chargement
              Column(
                children: List.generate(5, (index) => const SkeletonLoading()),
              )
            else if (vehicles.isEmpty)
              Center(child: Text('Aucun véhicule trouvé.'))
            else
              ...vehicles
                  .map((vehicle) => VehicleItem(vehicle: vehicle))
                  .toList(),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
