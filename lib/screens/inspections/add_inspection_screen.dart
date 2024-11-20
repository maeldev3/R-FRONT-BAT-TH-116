// import 'package:flutter/material.dart';
// import '../../models/inspections/inspection.dart';
// import '../../repositories/inspection_repository.dart';
// import '../../api/api_inspections.dart';
// import 'package:automoto/models/client/client_model.dart';
// import '../../repositories/client_repository.dart';
// import '../../models/vehicle.dart';
// import '../../repositories/vehicle_repository.dart';
// import './inspection_list_screen.dart';

// class AddInspectionScreen extends StatefulWidget {
//   @override
//   _AddInspectionScreenState createState() => _AddInspectionScreenState();
// }

// class _AddInspectionScreenState extends State<AddInspectionScreen> {
//   final TextEditingController _garageIdController = TextEditingController();

//   final InspectionRepository _inspectionRepository =
//       InspectionRepository(ApiInspections());
//   final ClientRepository _clientRepository = ClientRepository();
//   final VehicleRepository vehicleRepository = VehicleRepository();

//   List<Client> clients = [];
//   Client? selectedClient;
//   List<Vehicle> vehicles = [];
//   Vehicle? selectedVehicle;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchClients();
//     _fetchVehicles();
//   }

//   Future<void> _fetchClients() async {
//     try {
//       List<Client> fetchedClients = await _clientRepository.fetchClient();
//       setState(() {
//         clients = fetchedClients;
//       });
//     } catch (e) {
//       print('Erreur lors de la récupération des clients : $e');
//     }
//   }

//   Future<void> _fetchVehicles() async {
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
//             content: Text('Erreur lors du chargement des véhicules : $error')),
//       );
//     }
//   }

//   Future<void> _saveInspection() async {
//     if (selectedClient == null || selectedVehicle == null) {
//       _showSnackBar('Veuillez sélectionner un client et un véhicule.');
//       return;
//     }

//     try {
//       final inspection = Inspections(
//         garageId: int.tryParse(_garageIdController.text),
//         clientId: selectedClient?.id,
//         automotoId: selectedVehicle?.id,
//         automotoType: "App\Models\Vehicule",
//       );

//       print(inspection);
//       await _inspectionRepository.createInspection(inspection);
//       _showSnackBar('Inspection ajoutée avec succès !');
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => InspectionListScreen()),
//       );
//       _clearFormFields();
//     } catch (e) {
//       _showSnackBar('Erreur lors de l\'ajout de l\'inspection : $e');
//     }
//   }

//   void _showSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message)),
//     );
//   }

//   void _clearFormFields() {
//     _garageIdController.clear();
//     setState(() {
//       selectedClient = null;
//       selectedVehicle = null;
//     });
//   }

//   // Méthode pour afficher la popup de sélection du client
//   void _showClientDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text('Sélectionner un client'),
//           content: Container(
//             width: double.maxFinite,
//             child: ListView.builder(
//               shrinkWrap: true,
//               itemCount: clients.length,
//               itemBuilder: (BuildContext context, int index) {
//                 return ListTile(
//                   title: Text(clients[index].name!),
//                   onTap: () {
//                     setState(() {
//                       selectedClient = clients[index];
//                     });
//                     Navigator.pop(context); // Ferme le dialogue
//                   },
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     );
//   }

//   // Méthode pour afficher la popup de sélection du véhicule
//   void _showVehicleDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text('Sélectionner un véhicule'),
//           content: Container(
//             width: double.maxFinite,
//             child: ListView.builder(
//               shrinkWrap: true,
//               itemCount: vehicles.length,
//               itemBuilder: (BuildContext context, int index) {
//                 return ListTile(
//                   title: Text(
//                       '${vehicles[index].modele} - ${vehicles[index].marque}'),
//                   onTap: () {
//                     setState(() {
//                       selectedVehicle = vehicles[index];
//                     });
//                     Navigator.pop(context); // Ferme le dialogue
//                   },
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Ajouter une Inspection'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _showClientDialog,
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(
//                     horizontal: 30, vertical: 15), // Add padding for the button
//                 backgroundColor:
//                     Colors.blueAccent, // Change the background color
//                 textStyle: TextStyle(
//                   fontSize: 18, // Increase font size
//                   fontWeight: FontWeight.bold, // Make text bold
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10), // Rounded corners
//                 ),
//                 elevation: 5, // Add shadow effect
//               ),
//               child: Text(
//                 selectedClient == null
//                     ? 'Sélectionner un client'
//                     : 'Client : ${selectedClient!.name}',
//                 style: TextStyle(color: Colors.white), // Set text color
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _showVehicleDialog,
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                 backgroundColor: Colors.greenAccent,
//                 textStyle: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 elevation: 5,
//               ),
//               child: Text(
//                 selectedVehicle == null
//                     ? 'Sélectionner un véhicule'
//                     : 'Véhicule : ${selectedVehicle!.modele} - ${selectedVehicle!.marque}',
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _saveInspection,
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                 backgroundColor: Colors.orangeAccent,
//                 textStyle: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 elevation: 5,
//               ),
//               child: Text(
//                 'Enregistrer',
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(
//       TextEditingController controller, String label, TextInputType inputType) {
//     return TextField(
//       controller: controller,
//       decoration: InputDecoration(labelText: label),
//       keyboardType: inputType,
//     );
//   }

//   @override
//   void dispose() {
//     _garageIdController.dispose();
//     super.dispose();
//   }
// }

// import 'package:flutter/material.dart';
// import '../../models/inspections/inspection.dart';
// import '../../repositories/inspection_repository.dart';
// import '../../api/api_inspections.dart';
// import 'package:automoto/models/client/client_model.dart';
// import '../../repositories/client_repository.dart';
// import '../../models/vehicle.dart';
// import '../../repositories/vehicle_repository.dart';
// import './inspection_list_screen.dart';

// class AddInspectionScreen extends StatefulWidget {
//   @override
//   _AddInspectionScreenState createState() => _AddInspectionScreenState();
// }

// class _AddInspectionScreenState extends State<AddInspectionScreen> {
//   final TextEditingController _garageIdController = TextEditingController();

//   final InspectionRepository _inspectionRepository =
//       InspectionRepository(ApiInspections());
//   final ClientRepository _clientRepository = ClientRepository();
//   final VehicleRepository vehicleRepository = VehicleRepository();

//   List<Client> clients = [];
//   Client? selectedClient;
//   List<Vehicle> vehicles = [];
//   Vehicle? selectedVehicle;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchClients();
//     _fetchVehicles();
//   }

//   Future<void> _fetchClients() async {
//     try {
//       List<Client> fetchedClients = await _clientRepository.fetchClient();
//       setState(() {
//         clients = fetchedClients;
//       });
//     } catch (e) {
//       print('Erreur lors de la récupération des clients : $e');
//     }
//   }

//   Future<void> _fetchVehicles() async {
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
//             content: Text('Erreur lors du chargement des véhicules : $error')),
//       );
//     }
//   }

//   Future<void> _saveInspection() async {
//     if (selectedClient == null || selectedVehicle == null) {
//       _showSnackBar('Veuillez sélectionner un client et un véhicule.');
//       return;
//     }

//     try {
//       final inspection = Inspections(
//         garageId: int.tryParse(_garageIdController.text),
//         clientId: selectedClient?.id,
//         automotoId: selectedVehicle?.id,
//         automotoType: "App\Models\Vehicule",
//       );

//       print(inspection);
//       await _inspectionRepository.createInspection(inspection);
//       _showSnackBar('Inspection ajoutée avec succès !');
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => InspectionListScreen()),
//       );
//       _clearFormFields();
//     } catch (e) {
//       _showSnackBar('Erreur lors de l\'ajout de l\'inspection : $e');
//     }
//   }

//   void _showSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message)),
//     );
//   }

//   void _clearFormFields() {
//     _garageIdController.clear();
//     setState(() {
//       selectedClient = null;
//       selectedVehicle = null;
//     });
//   }

// void _showClientDialog() {
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         title: Text('Sélectionner un client'),
//         content: Container(
//           width: double.maxFinite,
//           child: ListView.builder(
//             shrinkWrap: true,
//             itemCount: clients.length,
//             itemBuilder: (BuildContext context, int index) {
//               return ListTile(
//                 title: Text(clients[index].name!),
//                 onTap: () {
//                   setState(() {
//                     selectedClient = clients[index];
//                   });
//                   Navigator.pop(context); // Ferme le dialogue
//                 },
//               );
//             },
//           ),
//         ),
//       );
//     },
//   );
// }

// void _showVehicleDialog() {
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         title: Text('Sélectionner un véhicule'),
//         content: Container(
//           width: double.maxFinite,
//           child: ListView.builder(
//             shrinkWrap: true,
//             itemCount: vehicles.length,
//             itemBuilder: (BuildContext context, int index) {
//               return ListTile(
//                 title: Text(
//                     '${vehicles[index].modele} - ${vehicles[index].marque}'),
//                 onTap: () {
//                   setState(() {
//                     selectedVehicle = vehicles[index];
//                   });
//                   Navigator.pop(context); // Ferme le dialogue
//                 },
//               );
//             },
//           ),
//         ),
//       );
//     },
//   );
// }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Ajouter une Inspection'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             if (isLoading) Center(child: CircularProgressIndicator()),
//             ElevatedButton(
//               onPressed: _showClientDialog,
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                 backgroundColor: Colors.blueAccent,
//                 textStyle: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 elevation: 5,
//               ),
//               child: Text(
//                 selectedClient == null
//                     ? 'Sélectionner un client'
//                     : 'Client : ${selectedClient!.name}',
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _showVehicleDialog,
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                 backgroundColor: Colors.greenAccent,
//                 textStyle: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 elevation: 5,
//               ),
//               child: Text(
//                 selectedVehicle == null
//                     ? 'Sélectionner un véhicule'
//                     : 'Véhicule : ${selectedVehicle!.modele} - ${selectedVehicle!.marque}',
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _saveInspection,
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//                 backgroundColor: Colors.orangeAccent,
//                 textStyle: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 elevation: 5,
//               ),
//               child: Text(
//                 'Enregistrer',
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _garageIdController.dispose();
//     super.dispose();
//   }
// }

import 'package:flutter/material.dart';
import '../../models/inspections/inspection.dart';
import '../../repositories/inspection_repository.dart';
import '../../api/api_inspections.dart';
import 'package:automoto/models/client/client_model.dart';
import '../../repositories/client_repository.dart';
import '../../models/vehicle.dart';
import '../../repositories/vehicle_repository.dart';
import './inspection_list_screen.dart';

class AddInspectionScreen extends StatefulWidget {
  @override
  _AddInspectionScreenState createState() => _AddInspectionScreenState();
}

class _AddInspectionScreenState extends State<AddInspectionScreen> {
  final TextEditingController _garageIdController = TextEditingController();
  final InspectionRepository _inspectionRepository =
      InspectionRepository(ApiInspections());
  final ClientRepository _clientRepository = ClientRepository();
  final VehicleRepository vehicleRepository = VehicleRepository();

  List<Client> clients = [];
  Client? selectedClient;
  List<Vehicle> vehicles = [];
  Vehicle? selectedVehicle;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchClients();
    _fetchVehicles();
  }

  Future<void> _fetchClients() async {
    try {
      List<Client> fetchedClients = await _clientRepository.fetchClient();
      setState(() {
        clients = fetchedClients;
      });
    } catch (e) {
      _showSnackBar('Erreur lors de la récupération des clients : $e');
    }
  }

  Future<void> _fetchVehicles() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Vehicle> fetchedVehicles =
          await vehicleRepository.fetchallVehiclesinpection();
      setState(() {
        vehicles = fetchedVehicles;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      _showSnackBar('Erreur lors du chargement des véhicules : $error');
    }
  }

  Future<void> _saveInspection() async {
    if (selectedClient == null || selectedVehicle == null) {
      _showSnackBar('Veuillez sélectionner un client et un véhicule.');
      return;
    }

    try {
      final inspection = Inspections(
        garageId: int.tryParse(_garageIdController.text),
        clientId: selectedClient?.id,
        automotoId: selectedVehicle?.id,
        automotoType: "App\Models\Vehicule",
      );

      await _inspectionRepository.createInspection(inspection);
      _showSnackBar('Inspection ajoutée avec succès !');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => InspectionListScreen()),
      );
      _clearFormFields();
    } catch (e) {
      _showSnackBar('Erreur lors de l\'ajout de l\'inspection : $e');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _clearFormFields() {
    _garageIdController.clear();
    setState(() {
      selectedClient = null;
      selectedVehicle = null;
    });
  }

  void _showClientDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Sélectionner un client'),
          content: Container(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: clients.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text(clients[index].name!),
                  onTap: () {
                    setState(() {
                      selectedClient = clients[index];
                    });
                    Navigator.pop(context); // Ferme le dialogue
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _showVehicleDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Sélectionner un véhicule'),
          content: Container(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: vehicles.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text(
                      '${vehicles[index].modele} - ${vehicles[index].marque}'),
                  onTap: () {
                    setState(() {
                      selectedVehicle = vehicles[index];
                    });
                    Navigator.pop(context); // Ferme le dialogue
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ajouter une Inspection')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            if (isLoading) Center(child: CircularProgressIndicator()),
            _buildSelectClientButton(),
            SizedBox(height: 20),
            _buildSelectVehicleButton(),
            SizedBox(height: 20),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectClientButton() {
    return ElevatedButton(
      onPressed: _showClientDialog,
      style: _buttonStyle(Colors.blueAccent),
      child: Text(
        selectedClient == null
            ? 'Sélectionner un client'
            : 'Client : ${selectedClient!.name}',
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  Widget _buildSelectVehicleButton() {
    return ElevatedButton(
      onPressed: _showVehicleDialog,
      style: _buttonStyle(Colors.greenAccent),
      child: Text(
        selectedVehicle == null
            ? 'Sélectionner un véhicule'
            : 'Véhicule : ${selectedVehicle!.modele} - ${selectedVehicle!.marque}',
        style: TextStyle(color: Colors.white),
      ),
    );
  }

  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: _saveInspection,
      style: _buttonStyle(Colors.orangeAccent),
      child: Text('Enregistrer', style: TextStyle(color: Colors.white)),
    );
  }

  ButtonStyle _buttonStyle(Color color) {
    return ElevatedButton.styleFrom(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      backgroundColor: color,
      textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 5,
    );
  }

  @override
  void dispose() {
    _garageIdController.dispose();
    super.dispose();
  }
}
