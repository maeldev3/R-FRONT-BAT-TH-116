import 'package:automoto/models/City.dart';
import 'package:automoto/widgets/Garages/filter/city_autocompletion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// class LocalisationCity extends StatefulWidget {
//   final String selectedCountry;
//   final String location;
//   final List<String> villes;
//   final List<int> radiusOptions;
//   final Function(String) onCountryChanged;
//   final Function(String) onLocationChanged;
//   final Function(String) onVilleChanged;
//   final Function(int) onRadiusChanged;

//   LocalisationCity({
//     required this.selectedCountry,
//     required this.location,
//     required this.villes,
//     required this.radiusOptions,
//     required this.onCountryChanged,
//     required this.onLocationChanged,
//     required this.onVilleChanged,
//     required this.onRadiusChanged,
//     Key? key,
//   }) : super(key: key);

//   @override
//   _LocalisationCityState createState() => _LocalisationCityState();
// }

// class _LocalisationCityState extends State<LocalisationCity> {
//   String? selectedVille;
//   int? selectedRadius;

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 4,
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 const Icon(Icons.location_on, color: Colors.black),
//                 const SizedBox(width: 8),
//                 const Text(
//                   'Localisation',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
// Row(
//   children: [
//     DropdownButton<String>(
//       value: widget.selectedCountry,
//       icon: const Icon(Icons.arrow_drop_down),
//       onChanged: (value) {
//         if (value != null) {
//           widget.onCountryChanged(value);
//         }
//       },
//       items: [
//         DropdownMenuItem(
//           value: 'France',
//           child: Row(
//             children: [
//               SvgPicture.network(
//                 'https://flagcdn.com/fr.svg',
//                 width: 24,
//               ),
//               const SizedBox(width: 8),
//               const Text('France'),
//             ],
//           ),
//         ),
//         DropdownMenuItem(
//           value: 'Madagascar',
//           child: Row(
//             children: [
//               SvgPicture.network(
//                 'https://flagcdn.com/mg.svg',
//                 width: 24,
//               ),
//               const SizedBox(width: 8),
//               const Text('Madagascar'),
//             ],
//           ),
//         ),
//       ],
//     ),
//   ],
// ),
//             const SizedBox(height: 16),
//             TextField(
//               decoration: InputDecoration(
//                 labelText: 'Lieu ou CP',
//                 prefixIcon: const Icon(Icons.search),
//                 suffixIcon: IconButton(
//                   icon: const Icon(Icons.my_location),
//                   onPressed: () {
//                     // Implémenter la géolocalisation ici
//                   },
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               onChanged: widget.onLocationChanged,
//             ),
//             const SizedBox(height: 16),
//             const Text('Villes', style: TextStyle(fontWeight: FontWeight.bold)),
//             Wrap(
//               spacing: 8,
//               children: widget.villes.map((ville) {
//                 return ChoiceChip(
//                   label: Text(ville),
//                   selected: selectedVille == ville,
//                   onSelected: (isSelected) {
//                     setState(() {
//                       selectedVille = isSelected ? ville : null;
//                     });
//                     widget.onVilleChanged(selectedVille ?? '');
//                   },
//                 );
//               }).toList(),
//             ),
// const SizedBox(height: 16),
// const Text('Rayon (km)',
//     style: TextStyle(fontWeight: FontWeight.bold)),
// Wrap(
//   spacing: 8,
//   children: widget.radiusOptions.map((radius) {
//     return ChoiceChip(
//       label: Text(radius.toString()),
//       selected: selectedRadius == radius,
//       onSelected: (isSelected) {
//         setState(() {
//           selectedRadius = isSelected ? radius : null;
//         });
//         widget.onRadiusChanged(selectedRadius ?? 0);
//       },
//     );
//   }).toList(),
// ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class LocalisationCity extends StatefulWidget {
  final String selectedCountry;
  final String location;
  final List<City> villes;
  final List<int> radiusOptions;
  final Function(String) onCountryChanged;
  final Function(String) onLocationChanged;
  // final Function(String) onVilleChanged;
  final Function(double, double) onVilleChanged;
  final Function(int) onRadiusChanged;

  LocalisationCity({
    required this.selectedCountry,
    required this.location,
    required this.villes,
    required this.radiusOptions,
    required this.onCountryChanged,
    required this.onLocationChanged,
    required this.onVilleChanged,
    required this.onRadiusChanged,
    Key? key,
  }) : super(key: key);

  @override
  _LocalisationCityState createState() => _LocalisationCityState();
}

class _LocalisationCityState extends State<LocalisationCity> {
  City? selectedVille;
  int? selectedRadius;
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.location_on, color: Colors.black),
                const SizedBox(width: 8),
                const Text(
                  'Localisation',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                DropdownButton<String>(
                  value: widget.selectedCountry,
                  icon: const Icon(Icons.arrow_drop_down),
                  onChanged: (value) {
                    if (value != null) {
                      widget.onCountryChanged(value);
                    }
                  },
                  items: [
                    DropdownMenuItem(
                      value: 'France',
                      child: Row(
                        children: [
                          SvgPicture.network(
                            'https://flagcdn.com/fr.svg',
                            width: 24,
                          ),
                          const SizedBox(width: 8),
                          const Text('France'),
                        ],
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'Madagascar',
                      child: Row(
                        children: [
                          SvgPicture.network(
                            'https://flagcdn.com/mg.svg',
                            width: 24,
                          ),
                          const SizedBox(width: 8),
                          const Text('Madagascar'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: 'Lieu ou CP',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.my_location),
                  onPressed: () {
                    // Implémenter la géolocalisation ici
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onChanged: widget.onLocationChanged,
            ),
            // CityAutocomplete(
            //   onLocationChanged: (location) {
            //     print('Coordonnées sélectionnées : $location');
            //     widget.onLocationChanged(location);
            //   },
            // ),
            // Container(
            //   height: 50, // Specify a height if necessary
            //   child: CityAutocomplete(
            //     onLocationChanged: (location) {
            //       print('Location selected: $location');
            //     },
            //   ),
            // ),

            const SizedBox(height: 16),
            const Text('Villes', style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: widget.villes.map((ville) {
                return ChoiceChip(
                  label: Text(ville!.nom!),
                  selected: selectedVille == ville,
                  onSelected: (isSelected) {
                    setState(() {
                      selectedVille = isSelected ? ville : null;
                    });
                    // widget.onVilleChanged(selectedVille?.nom ?? '');
                    // Vous pouvez maintenant accéder à la latitude et la longitude ici
                    if (selectedVille != null) {
                      // print(
                      //     'Latitude: ${selectedVille!.latitude}, Longitude: ${selectedVille!.longitude}');

                      widget.onVilleChanged(
                          selectedVille!.latitude, selectedVille!.longitude);
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            const Text('Rayon (km)',
                style: TextStyle(fontWeight: FontWeight.bold)),
            // Wrap(
            //   spacing: 8,
            //   children: widget.radiusOptions.map((radius) {
            //     return ChoiceChip(
            //       label: Text(radius.toString()),
            //       selected: selectedRadius == radius,
            //       onSelected: (isSelected) {
            //         setState(() {
            //           selectedRadius = isSelected ? radius : null;
            //         });
            //         widget.onRadiusChanged(selectedRadius ?? 0);
            //       },
            //     );
            //   }).toList(),
            // ),
            Wrap(
              spacing: 8,
              children: widget.radiusOptions.map((radius) {
                return ChoiceChip(
                  label: Text(
                    radius.toString(),
                    // style: const TextStyle(color: Colors.white),
                  ),
                  selected: selectedRadius == radius,
                  // selectedColor: Colors.blueAccent,
                  // backgroundColor: Colors.grey,
                  onSelected: (isSelected) {
                    setState(() {
                      selectedRadius = isSelected ? radius : null;
                    });
                    widget.onRadiusChanged(selectedRadius ?? 0);
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
