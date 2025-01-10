// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';

// class CityAutocomplete extends StatefulWidget {
//   final Function(String) onLocationChanged;

//   const CityAutocomplete({Key? key, required this.onLocationChanged})
//       : super(key: key);

//   @override
//   _CityAutocompleteState createState() => _CityAutocompleteState();
// }

// class _CityAutocompleteState extends State<CityAutocomplete> {
//   List<Map<String, dynamic>> _cities = [];
//   List<Map<String, dynamic>> _filteredCities = [];
//   TextEditingController _controller = TextEditingController();
//   Timer? _searchTimer;

//   @override
//   void initState() {
//     super.initState();
//     _loadCities();
//   }

//   Future<void> _loadCities() async {
//     try {
//       String data =
//           await DefaultAssetBundle.of(context).loadString('assets/cities.json');
//       List<dynamic> jsonResult = json.decode(data);
//       setState(() {
//         _cities =
//             jsonResult.map((city) => city as Map<String, dynamic>).toList();
//       });
//     } catch (e) {
//       print('Erreur de chargement des villes: $e');
//     }
//   }

//   void _filterCities(String query) {
//     if (_searchTimer?.isActive ?? false) _searchTimer?.cancel();
//     _searchTimer = Timer(const Duration(milliseconds: 500), () {
//       setState(() {
//         _filteredCities = _cities
//             .where((city) =>
//                 city['city'].toLowerCase().contains(query.toLowerCase()) ||
//                 city['postalCode'].toString().startsWith(query))
//             .toList();
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         TextField(
//           controller: _controller,
//           decoration: InputDecoration(
//             labelText: 'Lieu ou CP',
//             prefixIcon: const Icon(Icons.search),
//             suffixIcon: IconButton(
//               icon: const Icon(Icons.my_location),
//               onPressed: () {
//                 // Implémenter la géolocalisation ici
//               },
//             ),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//           ),
//           onChanged: (value) {
//             widget.onLocationChanged(value);
//             _filterCities(value);
//           },
//         ),
//         const SizedBox(height: 10),
//         Expanded(
//           child: ListView.builder(
//             itemCount: _filteredCities.length,
//             itemBuilder: (context, index) {
//               final city = _filteredCities[index];
//               return ListTile(
//                 title: Text('${city['city']} (${city['postalCode']})'),
//                 subtitle:
//                     Text('Lat: ${city['latitude']}, Lon: ${city['longitude']}'),
//                 onTap: () {
//                   _controller.text = '${city['city']} (${city['postalCode']})';
//                   widget.onLocationChanged(
//                       '${city['latitude']}, ${city['longitude']}');
//                   setState(() {
//                     _filteredCities = [];
//                   });
//                 },
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';

class CityAutocomplete extends StatefulWidget {
  final Function(String) onLocationChanged;

  const CityAutocomplete({Key? key, required this.onLocationChanged})
      : super(key: key);

  @override
  _CityAutocompleteState createState() => _CityAutocompleteState();
}

class _CityAutocompleteState extends State<CityAutocomplete> {
  List<Map<String, dynamic>> _cities = [];
  List<Map<String, dynamic>> _filteredCities = [];
  TextEditingController _controller = TextEditingController();
  Timer? _searchTimer;

  @override
  void initState() {
    super.initState();
    _loadCities();
  }

  Future<void> _loadCities() async {
    try {
      String data =
          await DefaultAssetBundle.of(context).loadString('assets/cities.json');
      List<dynamic> jsonResult = json.decode(data);
      setState(() {
        _cities =
            jsonResult.map((city) => city as Map<String, dynamic>).toList();
      });
      print(
          'Villes chargées: $_cities'); // Ajoutez cette ligne pour vérifier les données
    } catch (e) {
      print('Erreur de chargement des villes: $e');
    }
  }

  void _filterCities(String query) {
    if (_searchTimer?.isActive ?? false) _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 500), () {
      setState(() {
        _filteredCities = _cities.where((city) {
          // Nettoyage de la chaîne de recherche et des noms de villes
          String cityName = city['city'].toLowerCase().trim();
          String postalCode = city['postalCode'].toString();
          String searchQuery = query.toLowerCase().trim();
          return cityName.contains(searchQuery) || postalCode.startsWith(query);
        }).toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Champ de texte pour la recherche de ville
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: 'Lieu ou CP',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              icon: const Icon(Icons.my_location),
              onPressed: () {
                // Implémenter la géolocalisation ici si nécessaire
              },
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onChanged: (value) {
            widget.onLocationChanged(value);
            _filterCities(value);
          },
        ),
        const SizedBox(height: 10),
        // Liste des villes filtrées
        Expanded(
          child: ListView.builder(
            itemCount: _filteredCities.length,
            itemBuilder: (context, index) {
              final city = _filteredCities[index];
              return ListTile(
                title: Text('${city['city']} (${city['postalCode']})'),
                subtitle:
                    Text('Lat: ${city['latitude']}, Lon: ${city['longitude']}'),
                onTap: () {
                  // Mettre à jour le champ de texte avec le nom de la ville sélectionnée
                  _controller.text = '${city['city']} (${city['postalCode']})';
                  // Envoyer la latitude et la longitude à la fonction onLocationChanged
                  widget.onLocationChanged(
                      '${city['latitude']}, ${city['longitude']}');
                  // Vider les résultats de la recherche après la sélection
                  setState(() {
                    _filteredCities = [];
                  });
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
