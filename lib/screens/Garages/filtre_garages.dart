import 'package:automoto/models/garage/garages_model.dart';
import 'package:flutter/material.dart';

class GaragefiltreListScreen extends StatefulWidget {
  @override
  _GaragefiltreListScreenState createState() => _GaragefiltreListScreenState();
}

class _GaragefiltreListScreenState extends State<GaragefiltreListScreen> {
  List<Garage> garages = [
    Garage(
      id: 1,
      name: 'Garage AutoFix',
      ville: 'Paris',
      address: '12 Rue de la Paix',
      speciality: 'Mécanique générale',
      phone: '01 23 45 67 89',
      email: 'contact@autofix.com',
      // region: 'Île-de-France',
      // department: '75',
      // establishment_date: DateTime(2010, 5, 12),
      images: [],
    ),
    Garage(
      id: 2,
      name: 'Garage Speedy',
      ville: 'Lyon',
      address: '34 Avenue des Champs',
      speciality: 'Réparation rapide',
      phone: '02 34 56 78 90',
      email: 'info@speedy.com',
      // region: 'Auvergne-Rhône-Alpes',
      // department: '69',
      // establishment_date: DateTime(2015, 8, 20),
      images: [],
    ),
  ];

  String? selectedVille;
  String? selectedSpeciality;
  String? selectedRegion;
  String? selectedDepartment;
  DateTime? selectedEstablishmentDate;
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    List<Garage> filteredGarages = garages.where((garage) {
      bool matchesVille =
          selectedVille == null || garage.ville == selectedVille;
      bool matchesSpeciality =
          selectedSpeciality == null || garage.speciality == selectedSpeciality;
      bool matchesRegion =
          selectedRegion == null || garage.region == selectedRegion;
      bool matchesDepartment =
          selectedDepartment == null || garage.department == selectedDepartment;
      bool matchesEstablishmentDate = selectedEstablishmentDate == null ||
          garage.establishment_date == selectedEstablishmentDate;
      bool matchesSearch = garage.name!
          .toLowerCase()
          .contains(searchController.text.toLowerCase());
      return matchesVille &&
          matchesSpeciality &&
          matchesRegion &&
          matchesDepartment &&
          matchesEstablishmentDate &&
          matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Liste des garages'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Ville',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    value: selectedVille,
                    onChanged: (value) {
                      setState(() {
                        selectedVille = value;
                      });
                    },
                    items: ['Paris', 'Lyon', 'Marseille'].map((ville) {
                      return DropdownMenuItem(
                        value: ville,
                        child: Text(ville),
                      );
                    }).toList(),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Spécialité',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    value: selectedSpeciality,
                    onChanged: (value) {
                      setState(() {
                        selectedSpeciality = value;
                      });
                    },
                    items: [
                      'Mécanique générale',
                      'Réparation rapide',
                      'Carrosserie',
                    ].map((speciality) {
                      return DropdownMenuItem(
                        value: speciality,
                        child: Text(speciality),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Région',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    value: selectedRegion,
                    onChanged: (value) {
                      setState(() {
                        selectedRegion = value;
                      });
                    },
                    items:
                        ['Île-de-France', 'Auvergne-Rhône-Alpes'].map((region) {
                      return DropdownMenuItem(
                        value: region,
                        child: Text(region),
                      );
                    }).toList(),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Département',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    value: selectedDepartment,
                    onChanged: (value) {
                      setState(() {
                        selectedDepartment = value;
                      });
                    },
                    items: ['75', '69'].map((department) {
                      return DropdownMenuItem(
                        value: department,
                        child: Text(department),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: 'Rechercher',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filteredGarages.length,
                itemBuilder: (context, index) {
                  final garage = filteredGarages[index];
                  return Card(
                    elevation: 4,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text(garage.name!),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Ville: ${garage.ville}'),
                          Text('Adresse: ${garage.address}'),
                          Text('Spécialité: ${garage.speciality}'),
                          Text('Téléphone: ${garage.phone}'),
                          Text('Email: ${garage.email}'),
                          Text('Région: ${garage.region}'),
                          Text('Département: ${garage.department}'),
                        ],
                      ),
                      isThreeLine: true,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}




// class GaragefiltreListScreen extends StatefulWidget {
//   @override
//   _GarageListScreenState createState() => _GarageListScreenState();
// }

// class _GarageListScreenState extends State<GaragefiltreListScreen> {
//   List<Garage> garages = [
//     Garage(
//       id: 1,
//       name: 'Garage AutoFix',
//       ville: 'Paris',
//       address: '12 Rue de la Paix',
//       speciality: 'Mécanique générale',
//       phone: '01 23 45 67 89',
//       email: 'contact@autofix.com',
//       images: [],
//     ),
//     Garage(
//       id: 2,
//       name: 'Garage Speedy',
//       ville: 'Lyon',
//       address: '34 Avenue des Champs',
//       speciality: 'Réparation rapide',
//       phone: '02 34 56 78 90',
//       email: 'info@speedy.com',
//       images: [],
//     ),
//     // Ajoutez d'autres garages ici
//   ];

//   String? selectedVille;
//   String? selectedSpeciality;
//   TextEditingController searchController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     List<Garage> filteredGarages = garages.where((garage) {
//       bool matchesVille =
//           selectedVille == null || garage.ville == selectedVille;
//       bool matchesSpeciality =
//           selectedSpeciality == null || garage.speciality == selectedSpeciality;
//       bool matchesSearch = garage!.name!
//           .toLowerCase()
//           .contains(searchController.text.toLowerCase());
//       return matchesVille && matchesSpeciality && matchesSearch;
//     }).toList();

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Liste des garages'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: DropdownButtonFormField<String>(
//                     decoration: InputDecoration(
//                       labelText: 'Ville',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     value: selectedVille,
//                     onChanged: (value) {
//                       setState(() {
//                         selectedVille = value;
//                       });
//                     },
//                     items: [
//                       'Paris',
//                       'Lyon',
//                       'Marseille',
//                     ].map((ville) {
//                       return DropdownMenuItem(
//                         value: ville,
//                         child: Text(ville),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//                 SizedBox(width: 16),
//                 Expanded(
//                   child: DropdownButtonFormField<String>(
//                     decoration: InputDecoration(
//                       labelText: 'Spécialité',
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     value: selectedSpeciality,
//                     onChanged: (value) {
//                       setState(() {
//                         selectedSpeciality = value;
//                       });
//                     },
//                     items: [
//                       'Mécanique générale',
//                       'Réparation rapide',
//                       'Carrosserie',
//                     ].map((speciality) {
//                       return DropdownMenuItem(
//                         value: speciality,
//                         child: Text(speciality),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//             TextField(
//               controller: searchController,
//               decoration: InputDecoration(
//                 labelText: 'Rechercher',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               onChanged: (value) {
//                 setState(() {});
//               },
//             ),
//             SizedBox(height: 16),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: filteredGarages.length,
//                 itemBuilder: (context, index) {
//                   final garage = filteredGarages[index];
//                   return Card(
//                     elevation: 4,
//                     margin: EdgeInsets.symmetric(vertical: 8),
//                     child: ListTile(
//                       title: Text(garage!.name!),
//                       subtitle: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text('Ville: ${garage.ville}'),
//                           Text('Adresse: ${garage.address}'),
//                           Text('Spécialité: ${garage.speciality}'),
//                           Text('Téléphone: ${garage.phone}'),
//                           Text('Email: ${garage.email}'),
//                         ],
//                       ),
//                       isThreeLine: true,
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
