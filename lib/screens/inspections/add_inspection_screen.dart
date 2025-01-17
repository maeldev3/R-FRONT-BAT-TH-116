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
//       _showSnackBar('Erreur lors de la récupération des clients : $e');
//     }
//   }

//   Future<void> _fetchVehicles() async {
//     setState(() {
//       isLoading = true;
//     });
//     try {
//       List<Vehicle> fetchedVehicles =
//           await vehicleRepository.fetchallVehiclesinpection();
//       setState(() {
//         vehicles = fetchedVehicles;
//         isLoading = false;
//       });
//     } catch (error) {
//       setState(() {
//         isLoading = false;
//       });
//       _showSnackBar('Erreur lors du chargement des véhicules : $error');
//     }
//   }

//   Future<void> _saveInspection() async {
// if (selectedClient == null || selectedVehicle == null) {
//   _showSnackBar('Veuillez sélectionner un client et un véhicule.');
//   return;
// }

// try {
//   final inspection = Inspections(
//     garageId: int.tryParse(_garageIdController.text),
//     clientId: selectedClient?.id,
//     automotoId: selectedVehicle?.id,
//     automotoType: "App\Models\Vehicule",
//   );

//   await _inspectionRepository.createInspection(inspection);
//   _showSnackBar('Inspection ajoutée avec succès !');
//   Navigator.pushReplacement(
//     context,
//     MaterialPageRoute(builder: (context) => InspectionListScreen()),
//   );
//   _clearFormFields();
// } catch (e) {
//   _showSnackBar('Erreur lors de l\'ajout de l\'inspection : $e');
// }
//   }

//   void _showSnackBar(String message) {
//     ScaffoldMessenger.of(context)
//         .showSnackBar(SnackBar(content: Text(message)));
//   }

//   void _clearFormFields() {
//     _garageIdController.clear();
//     setState(() {
//       selectedClient = null;
//       selectedVehicle = null;
//     });
//   }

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
//       appBar: AppBar(title: Text('Ajouter une Inspection')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             if (isLoading) Center(child: CircularProgressIndicator()),
//             _buildSelectClientButton(),
//             SizedBox(height: 20),
//             _buildSelectVehicleButton(),
//             SizedBox(height: 20),
//             _buildSaveButton(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSelectClientButton() {
//     return ElevatedButton(
//       onPressed: _showClientDialog,
//       style: _buttonStyle(Colors.blueAccent),
//       child: Text(
//         selectedClient == null
//             ? 'Sélectionner un client'
//             : 'Client : ${selectedClient!.name}',
//         style: TextStyle(color: Colors.white),
//       ),
//     );
//   }

//   Widget _buildSelectVehicleButton() {
//     return ElevatedButton(
//       onPressed: _showVehicleDialog,
//       style: _buttonStyle(Colors.greenAccent),
//       child: Text(
//         selectedVehicle == null
//             ? 'Sélectionner un véhicule'
//             : 'Véhicule : ${selectedVehicle!.modele} - ${selectedVehicle!.marque}',
//         style: TextStyle(color: Colors.white),
//       ),
//     );
//   }

//   Widget _buildSaveButton() {
//     return ElevatedButton(
//       onPressed: _saveInspection,
//       style: _buttonStyle(Colors.orangeAccent),
//       child: Text('Enregistrer', style: TextStyle(color: Colors.white)),
//     );
//   }

//   ButtonStyle _buttonStyle(Color color) {
//     return ElevatedButton.styleFrom(
//       padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
//       backgroundColor: color,
//       textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       elevation: 5,
//     );
//   }

//   @override
//   void dispose() {
//     _garageIdController.dispose();
//     super.dispose();
//   }
// }

import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/repositories/garages_repository.dart';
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
  final GaragesRepository garageRepository = GaragesRepository();

  List<Client> clients = [];
  Client? selectedClient;
  List<Vehicule> vehicles = [];

  List<Garage> garages = [];
  Vehicule? selectedVehicle;
  bool isLoading = true;
  Garage? selectedGarage;

  @override
  void initState() {
    super.initState();
    _fetchClients();
    _fetchVehicles();
    _fetchgarages();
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

  Future<void> _fetchgarages() async {
    try {
      List<Garage> fetchedMyGarages = await garageRepository.myGarages();
      setState(() {
        garages = fetchedMyGarages;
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
      List<Vehicule> fetchedVehicles =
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

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(
  //       title: Text('Ajouter une Inspection',
  //           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
  //       backgroundColor: Colors.blueGrey, // Couleur plus automobile (gris/bleu)
  //     ),
  //     body: Padding(
  //       padding: const EdgeInsets.all(16.0),
  //       child: ListView(
  //         children: [
  //           SizedBox(height: 20),
  //           DropdownButtonFormField<Garage>(
  //             value:
  //                 selectedGarage, // Ensure selectedGarage is defined as a Garage object
  //             onChanged: (Garage? newValue) {
  //               setState(() {
  //                 selectedGarage = newValue; // Update the selected garage
  //               });
  //             },
  //             decoration: InputDecoration(
  //               labelText: 'Choisir un garage',
  //               labelStyle: TextStyle(
  //                 color: Colors.blueGrey, // Label color
  //                 fontSize: 16,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //               filled: true,
  //               fillColor: Colors.grey[200], // Background color
  //               contentPadding:
  //                   EdgeInsets.symmetric(vertical: 12, horizontal: 20),
  //               prefixIcon:
  //                   Icon(Icons.build, color: Colors.blueGrey), // Garage icon
  //               border: OutlineInputBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //                 borderSide: BorderSide(color: Colors.blueGrey, width: 2),
  //               ),
  //               focusedBorder: OutlineInputBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //                 borderSide: BorderSide(color: Colors.blueGrey, width: 2),
  //               ),
  //               enabledBorder: OutlineInputBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //                 borderSide: BorderSide(color: Colors.grey[300]!, width: 2),
  //               ),
  //             ),
  //             items: garages.map((Garage garage) {
  //               return DropdownMenuItem<Garage>(
  //                 value: garage,
  //                 child: Text(
  //                   garage.name ??
  //                       'Nom du garage', // Display the name or another attribute
  //                   style: TextStyle(
  //                     color: Colors.black87,
  //                     fontSize: 16,
  //                     fontWeight: FontWeight.normal,
  //                   ),
  //                 ),
  //               );
  //             }).toList(),
  //           ),
  //           SizedBox(height: 20),
  //           DropdownButtonFormField<Client>(
  //             value: selectedClient,
  //             onChanged: (Client? newValue) {
  //               setState(() {
  //                 selectedClient = newValue; // Update the selected client
  //               });
  //             },
  //             decoration: InputDecoration(
  //               labelText: 'Choisir un Client',
  //               labelStyle: TextStyle(
  //                 color: Colors.blueGrey,
  //                 fontSize: 16,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //               filled: true,
  //               fillColor: Colors.grey[200],
  //               contentPadding:
  //                   EdgeInsets.symmetric(vertical: 12, horizontal: 20),
  //               prefixIcon:
  //                   Icon(Icons.person, color: Colors.blueGrey), // Client icon
  //               border: OutlineInputBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //                 borderSide: BorderSide(color: Colors.blueGrey, width: 2),
  //               ),
  //               focusedBorder: OutlineInputBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //                 borderSide: BorderSide(color: Colors.blueGrey, width: 2),
  //               ),
  //               enabledBorder: OutlineInputBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //                 borderSide: BorderSide(color: Colors.grey[300]!, width: 2),
  //               ),
  //             ),
  //             items: clients.map((Client client) {
  //               return DropdownMenuItem<Client>(
  //                 value: client,
  //                 child: Text(
  //                   client.name ?? 'Nom du client',
  //                   style: TextStyle(
  //                     color: Colors.black87,
  //                     fontSize: 16,
  //                     fontWeight: FontWeight.normal,
  //                   ),
  //                 ),
  //               );
  //             }).toList(),
  //           ),
  //           SizedBox(height: 20),
  //           DropdownButtonFormField<Vehicle>(
  //             value: selectedVehicle,
  //             onChanged: (Vehicle? newValue) {
  //               setState(() {
  //                 selectedVehicle = newValue;
  //               });
  //             },
  //             decoration: InputDecoration(
  //               labelText: 'Choisir un véhicule',
  //               labelStyle: TextStyle(
  //                 color: Colors.blueGrey,
  //                 fontSize: 16,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //               filled: true,
  //               fillColor: Colors.grey[200],
  //               contentPadding:
  //                   EdgeInsets.symmetric(vertical: 12, horizontal: 20),
  //               prefixIcon: Icon(Icons.directions_car,
  //                   color: Colors.blueGrey), // Vehicle icon
  //               border: OutlineInputBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //                 borderSide: BorderSide(color: Colors.blueGrey, width: 2),
  //               ),
  //               focusedBorder: OutlineInputBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //                 borderSide: BorderSide(color: Colors.blueGrey, width: 2),
  //               ),
  //               enabledBorder: OutlineInputBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //                 borderSide: BorderSide(color: Colors.grey[300]!, width: 2),
  //               ),
  //             ),
  //             items: vehicles.map((Vehicle item) {
  //               return DropdownMenuItem<Vehicle>(
  //                 value: item,
  //                 child: Text(
  //                   item.modele ??
  //                       'Modèle inconnu', // Use a default text if model is null
  //                   style: TextStyle(
  //                     color: Colors.black87,
  //                     fontSize: 16,
  //                     fontWeight: FontWeight.normal,
  //                   ),
  //                 ),
  //               );
  //             }).toList(),
  //           ),
  //           SizedBox(height: 40),
  //           ElevatedButton(
  //             onPressed: () {
  //               _submitForm();
  //             },
  //             style: ElevatedButton.styleFrom(
  //               backgroundColor: Colors.blueGrey,
  //               foregroundColor: Colors.white,
  //               padding: EdgeInsets.symmetric(vertical: 14, horizontal: 30),
  //               shape: RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //             ),
  //             child: Text(
  //               'Envoyer',
  //               style: TextStyle(
  //                 fontSize: 18,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Ajouter une Inspection',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        backgroundColor: Colors.blueGrey, // Couleur automobile (gris/bleu)
        elevation: 4, // Ajout d'ombre pour un meilleur contraste
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            SizedBox(height: 20),
            // Dropdown pour choisir un garage
            _buildDropdownField<Garage>(
              label: 'Choisir un garage',
              icon: Icons.build,
              value: selectedGarage,
              onChanged: (Garage? newValue) {
                setState(() {
                  selectedGarage = newValue;
                });
              },
              items: garages.map((Garage garage) {
                return DropdownMenuItem<Garage>(
                  value: garage,
                  child: Text(
                    garage.name ??
                        'Nom du garage', // Nom du garage ou valeur par défaut
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            // Dropdown pour choisir un client
            _buildDropdownField<Client>(
              label: 'Choisir un Client',
              icon: Icons.person,
              value: selectedClient,
              onChanged: (Client? newValue) {
                setState(() {
                  selectedClient = newValue;
                });
              },
              items: clients.map((Client client) {
                return DropdownMenuItem<Client>(
                  value: client,
                  child: Text(
                    client.name ??
                        'Nom du client', // Nom du client ou valeur par défaut
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 20),
            // Dropdown pour choisir un véhicule
            _buildDropdownField<Vehicule>(
              label: 'Choisir un véhicule',
              icon: Icons.directions_car,
              value: selectedVehicle,
              onChanged: (Vehicule? newValue) {
                setState(() {
                  selectedVehicle = newValue;
                });
              },
              items: vehicles.map((Vehicule item) {
                return DropdownMenuItem<Vehicule>(
                  value: item,
                  child: Text(
                    item.modele ??
                        'Modèle inconnu', // Modèle du véhicule ou valeur par défaut
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 40),
            // Bouton d'envoi
            ElevatedButton(
              onPressed: () {
                _submitForm();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 14, horizontal: 30),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Envoyer',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

// Méthode pour créer un champ de sélection générique
  Widget _buildDropdownField<T>({
    required String label,
    required IconData icon,
    required T? value,
    required Function(T?) onChanged,
    required List<DropdownMenuItem<T>> items,
  }) {
    return DropdownButtonFormField<T>(
      value: value,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: Colors.blueGrey,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        filled: true,
        fillColor: Colors.grey[200],
        contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        prefixIcon: Icon(icon, color: Colors.blueGrey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blueGrey, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blueGrey, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!, width: 2),
        ),
      ),
      items: items,
    );
  }

  Future<void> _submitForm() async {
    if (selectedClient == null ||
        selectedVehicle == null && selectedGarage != null) {
      _showSnackBar('Veuillez sélectionner un client et un véhicule.');
      return;
    }

    try {
      final inspection = Inspections(
        garageId: selectedGarage?.id,
        clientId: selectedClient?.id,
        automotoId: selectedVehicle?.id,
        automotoType: "App\Models\Vehicule",
      );
      print('inspection $inspection');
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
}
