// import 'package:flutter/material.dart';

// class FilterDialog extends StatelessWidget {
//   // Vous pouvez ajouter des paramètres si nécessaire, par exemple des options de filtrage
//   const FilterDialog({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text('Filtrer les véhicules'),
//       content: Text('Fonctionnalité de filtrage à venir...'),
//       actions: [
//         TextButton(
//           onPressed: () => Navigator.of(context).pop(),
//           child: Text('Fermer'),
//         ),
//       ],
//     );
//   }
// }

// import 'package:automoto/models/vehicle.dart';
// import 'package:flutter/material.dart';

// class FilterDialog extends StatefulWidget {
//   final List<Vehicle> vehicles; // Add the vehicles parameter

//   FilterDialog({required this.vehicles}); // Required named parameter

//   @override
//   _FilterDialogState createState() => _FilterDialogState();
// }

// class _FilterDialogState extends State<FilterDialog> {
//   RangeValues priceRange = RangeValues(0, 100000);
//   RangeValues fiscalPowerRange = RangeValues(0, 20);
//   String? selectedDoors;
//   String? selectedTransmission;
//   bool hasPermit = false;
//   bool securePayment = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Filtrer les véhicules'),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Price Range
//               _buildRangeFilter('Annne', '€', priceRange, (newRange) {
//                 setState(() {
//                   priceRange = newRange;
//                 });
//               }),

//               // Fiscal Power Range
//               _buildRangeFilter('Puissance Fiscale', 'cv', fiscalPowerRange,
//                   (newRange) {
//                 setState(() {
//                   fiscalPowerRange = newRange;
//                 });
//               }),

//               // Number of Doors
//               _buildSelectionFilter('Nombre de portes',
//                   ['2', '3', '4', '5', '6 ou plus'], selectedDoors, (value) {
//                 setState(() {
//                   selectedDoors = value;
//                 });
//               }),

//               // Transmission
//               _buildSelectionFilter('Boîte de vitesse',
//                   ['Manuelle', 'Automatique'], selectedTransmission, (value) {
//                 setState(() {
//                   selectedTransmission = value;
//                 });
//               }),

//               // Permit Checkbox
//               _buildCheckboxFilter('Avec permis', hasPermit, (value) {
//                 setState(() {
//                   hasPermit = value!;
//                 });
//               }),

//               // Secure Payment Checkbox
//               _buildCheckboxFilter('Paiement sécurisé', securePayment, (value) {
//                 setState(() {
//                   securePayment = value!;
//                 });
//               }),

//               // Apply and Clear buttons
//               _buildActionButtons(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildRangeFilter(String title, String unit, RangeValues range,
//       ValueChanged<RangeValues> onChanged) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//         RangeSlider(
//           values: range,
//           min: 0,
//           max: 100000,
//           divisions: 100,
//           labels: RangeLabels(
//               '${range.start.round()} $unit', '${range.end.round()} $unit'),
//           onChanged: onChanged,
//         ),
//         Text('${range.start.round()} $unit - ${range.end.round()} $unit'),
//         Divider(),
//       ],
//     );
//   }

//   Widget _buildSelectionFilter(String title, List<String> options,
//       String? selectedValue, ValueChanged<String?> onChanged) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//         DropdownButton<String>(
//           value: selectedValue,
//           isExpanded: true,
//           hint: Text('Sélectionnez'),
//           onChanged: onChanged,
//           items: options.map((String value) {
//             return DropdownMenuItem<String>(
//               value: value,
//               child: Text(value),
//             );
//           }).toList(),
//         ),
//         Divider(),
//       ],
//     );
//   }

//   Widget _buildCheckboxFilter(
//       String title, bool currentValue, ValueChanged<bool?> onChanged) {
//     return CheckboxListTile(
//       title: Text(title),
//       value: currentValue,
//       onChanged: onChanged,
//     );
//   }

//   Widget _buildActionButtons() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         TextButton(
//           onPressed: () {
//             // Clear filters
//             setState(() {
//               priceRange = RangeValues(0, 100000);
//               fiscalPowerRange = RangeValues(0, 20);
//               selectedDoors = null;
//               selectedTransmission = null;
//               hasPermit = false;
//               securePayment = false;
//             });
//           },
//           child: Text('Tout Effacer', style: TextStyle(color: Colors.red)),
//         ),
//         ElevatedButton(
//           onPressed: () {
//             // Apply filters
//             // Do something with the selected filters
//           },
//           child: Text('Rechercher'),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:automoto/models/vehicle.dart';

// class FilterDialog extends StatefulWidget {
//   final List<Vehicle> vehicles;

//   FilterDialog({required this.vehicles});

//   @override
//   _FilterDialogState createState() => _FilterDialogState();
// }

// class _FilterDialogState extends State<FilterDialog> {
//   RangeValues priceRange = RangeValues(0, 100000);
//   RangeValues fiscalPowerRange = RangeValues(0, 20);
//   String? selectedDoors;
//   String? selectedTransmission;
//   bool hasPermit = false;
//   bool securePayment = false;

//   // Filters
//   String? selectedMake;
//   String? selectedModel;
//   int? selectedYear;
//   double? selectedPower;
//   double? selectedFiscalPower;

//   @override
//   Widget build(BuildContext context) {
//     // Extract unique values for each attribute with null-safety and tryParse for safer conversions
//     List<String> makes =
//         widget.vehicles.map((v) => v.marque ?? '').toSet().toList();
//     List<String> models =
//         widget.vehicles.map((v) => v.modele ?? '').toSet().toList();

//     // Using tryParse to handle potential parsing errors
//     List<int> years = widget.vehicles
//         .map((v) => int.tryParse(v.annee ?? '') ?? 0)
//         .where((year) => year != 0) // Ensure no invalid years are included
//         .toSet()
//         .toList();

//     List<int> powers = widget.vehicles
//         .map((v) => int.tryParse(v.puissanceFiscale ?? '') ?? 0)
//         .where((power) => power != 0) // Ensure no invalid powers are included
//         .toSet()
//         .toList();

//     List<int> fiscalPowers = widget.vehicles
//         .map((v) => int.tryParse(v.puissance ?? '') ?? 0)
//         .where((fiscalPower) =>
//             fiscalPower != 0) // Ensure no invalid fiscal powers
//         .toSet()
//         .toList();

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Filtrer les véhicules'),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Make filter
//               _buildSelectionFilter('Marque', makes, selectedMake, (value) {
//                 setState(() {
//                   selectedMake = value;
//                 });
//               }),

//               // Model filter
//               _buildSelectionFilter('Modèle', models, selectedModel, (value) {
//                 setState(() {
//                   selectedModel = value;
//                 });
//               }),

//               // Year filter
//               _buildSelectionFilter(
//                   'Année',
//                   years.map((y) => y.toString()).toList(),
//                   selectedYear?.toString(), (value) {
//                 setState(() {
//                   selectedYear = int.tryParse(value ?? '');
//                 });
//               }),

//               // Power filter
//               _buildSelectionFilter(
//                   'Puissance (CV)',
//                   powers.map((p) => p.toString()).toList(),
//                   selectedPower?.toString(), (value) {
//                 setState(() {
//                   selectedPower = double.tryParse(value ?? '');
//                 });
//               }),

//               // Fiscal Power filter
//               _buildSelectionFilter(
//                   'Puissance Fiscale (CV)',
//                   fiscalPowers.map((p) => p.toString()).toList(),
//                   selectedFiscalPower?.toString(), (value) {
//                 setState(() {
//                   selectedFiscalPower = double.tryParse(value ?? '');
//                 });
//               }),

//               // Other filters (price, doors, transmission, etc.)
//               _buildRangeFilter('Prix', '€', priceRange, (newRange) {
//                 setState(() {
//                   priceRange = newRange;
//                 });
//               }),

//               _buildRangeFilter('Puissance Fiscale', 'cv', fiscalPowerRange,
//                   (newRange) {
//                 setState(() {
//                   fiscalPowerRange = newRange;
//                 });
//               }),

//               _buildSelectionFilter('Nombre de portes',
//                   ['2', '3', '4', '5', '6 ou plus'], selectedDoors, (value) {
//                 setState(() {
//                   selectedDoors = value;
//                 });
//               }),

//               _buildSelectionFilter('Boîte de vitesse',
//                   ['Manuelle', 'Automatique'], selectedTransmission, (value) {
//                 setState(() {
//                   selectedTransmission = value;
//                 });
//               }),

//               _buildCheckboxFilter('Avec permis', hasPermit, (value) {
//                 setState(() {
//                   hasPermit = value!;
//                 });
//               }),

//               _buildCheckboxFilter('Paiement sécurisé', securePayment, (value) {
//                 setState(() {
//                   securePayment = value!;
//                 });
//               }),

//               // _buildActionButtons(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// Widget _buildRangeFilter(String title, String unit, RangeValues range,
//     ValueChanged<RangeValues> onChanged) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//       RangeSlider(
//         values: range,
//         min: 0,
//         max: 100000,
//         divisions: 100,
//         labels: RangeLabels(
//             '${range.start.round()} $unit', '${range.end.round()} $unit'),
//         onChanged: onChanged,
//       ),
//       Text('${range.start.round()} $unit - ${range.end.round()} $unit'),
//       Divider(),
//     ],
//   );
// }

// Widget _buildSelectionFilter(String title, List<String> options,
//     String? selectedValue, ValueChanged<String?> onChanged) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//       DropdownButton<String>(
//         value: selectedValue,
//         isExpanded: true,
//         hint: Text('Sélectionnez'),
//         onChanged: onChanged,
//         items: options.map((String value) {
//           return DropdownMenuItem<String>(
//             value: value,
//             child: Text(value),
//           );
//         }).toList(),
//       ),
//       Divider(),
//     ],
//   );
// }

// Widget _buildCheckboxFilter(
//     String title, bool currentValue, ValueChanged<bool?> onChanged) {
//   return CheckboxListTile(
//     title: Text(title),
//     value: currentValue,
//     onChanged: onChanged,
//   );
// }

// import 'package:flutter/material.dart';
// import 'package:automoto/models/vehicle.dart';

// class FilterDialog extends StatefulWidget {
//   final List<Vehicle> vehicles;

//   FilterDialog({required this.vehicles});

//   @override
//   _FilterDialogState createState() => _FilterDialogState();
// }

// class _FilterDialogState extends State<FilterDialog> {
//   // Initialize ranges based on vehicle data
//   RangeValues priceRange = RangeValues(0, 100000);
//   RangeValues fiscalPowerRange = RangeValues(0, 20);
//   RangeValues powerRange = RangeValues(0, 500); // For vehicle power
//   String? selectedDoors;
//   String? selectedTransmission;
//   bool hasPermit = false;
//   bool securePayment = false;

//   // Filters
//   String? selectedMake;
//   String? selectedModel;
//   int? selectedYear;
//   double? selectedPower;
//   double? selectedFiscalPower;

//   @override
//   Widget build(BuildContext context) {
//     // Extract unique values for each attribute with null-safety and tryParse for safer conversions
//     List<String> makes =
//         widget.vehicles.map((v) => v.marque ?? '').toSet().toList();
//     List<String> models =
//         widget.vehicles.map((v) => v.modele ?? '').toSet().toList();

//     List<int> years = widget.vehicles
//         .map((v) => int.tryParse(v.annee ?? '') ?? 0)
//         .where((year) => year != 0) // Ensure no invalid years are included
//         .toSet()
//         .toList();

//     List<int> powers = widget.vehicles
//         .map((v) => int.tryParse(v.puissance ?? '') ?? 0)
//         .where((power) => power != 0) // Ensure no invalid powers are included
//         .toSet()
//         .toList();

//     List<int> fiscalPowers = widget.vehicles
//         .map((v) => int.tryParse(v.puissanceFiscale ?? '') ?? 0)
//         .where((fiscalPower) =>
//             fiscalPower != 0) // Ensure no invalid fiscal powers
//         .toSet()
//         .toList();

//     List<String> doors = widget.vehicles
//         .map((v) => v.nombreDePlace?.toString() ?? '0')
//         .where((d) => d != '0') // Exclude invalid values
//         .toSet()
//         .toList();

//     // Dynamic min and max for the power ranges
//     double minPower = powers.isNotEmpty
//         ? powers.reduce((a, b) => a < b ? a : b).toDouble()
//         : 0;
//     double maxPower = powers.isNotEmpty
//         ? powers.reduce((a, b) => a > b ? a : b).toDouble()
//         : 500;

//     double minFiscalPower = fiscalPowers.isNotEmpty
//         ? fiscalPowers.reduce((a, b) => a < b ? a : b).toDouble()
//         : 0;
//     double maxFiscalPower = fiscalPowers.isNotEmpty
//         ? fiscalPowers.reduce((a, b) => a > b ? a : b).toDouble()
//         : 20;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Filtrer les véhicules'),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Make filter
//               _buildSelectionFilter('Marque', makes, selectedMake, (value) {
//                 setState(() {
//                   selectedMake = value;
//                 });
//               }),

//               // Model filter
//               _buildSelectionFilter('Modèle', models, selectedModel, (value) {
//                 setState(() {
//                   selectedModel = value;
//                 });
//               }),

//               // Year filter
//               _buildSelectionFilter(
//                   'Année',
//                   years.map((y) => y.toString()).toList(),
//                   selectedYear?.toString(), (value) {
//                 setState(() {
//                   selectedYear = int.tryParse(value ?? '');
//                 });
//               }),

//               // Power filter (dynamic range based on available vehicle data)
//               _buildRangeFilter(
//                   'Puissance (CV)', 'CV', RangeValues(minPower, maxPower),
//                   (newRange) {
//                 setState(() {
//                   powerRange = newRange;
//                 });
//               }),

//               // Fiscal Power filter (dynamic range based on available vehicle data)
//               _buildRangeFilter('Puissance Fiscale (CV)', 'CV',
//                   RangeValues(minFiscalPower, maxFiscalPower), (newRange) {
//                 setState(() {
//                   fiscalPowerRange = newRange;
//                 });
//               }),

//               // Price filter
//               _buildRangeFilter('Prix', '€', priceRange, (newRange) {
//                 setState(() {
//                   priceRange = newRange;
//                 });
//               }),

//               // Number of doors filter (dynamic values)
//               _buildSelectionFilter('Nombre de portes', doors, selectedDoors,
//                   (value) {
//                 setState(() {
//                   selectedDoors = value;
//                 });
//               }),

//               // Transmission filter
//               _buildSelectionFilter('Boîte de vitesse',
//                   ['Manuelle', 'Automatique'], selectedTransmission, (value) {
//                 setState(() {
//                   selectedTransmission = value;
//                 });
//               }),

//               // Checkbox filters
//               _buildCheckboxFilter('Avec permis', hasPermit, (value) {
//                 setState(() {
//                   hasPermit = value!;
//                 });
//               }),

//               _buildCheckboxFilter('Paiement sécurisé', securePayment, (value) {
//                 setState(() {
//                   securePayment = value!;
//                 });
//               }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// Widget _buildRangeFilter(String title, String unit, RangeValues range,
//     ValueChanged<RangeValues> onChanged) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//       RangeSlider(
//         values: range,
//         min: range.start,
//         max: range.end,
//         divisions: 100,
//         labels: RangeLabels(
//             '${range.start.round()} $unit', '${range.end.round()} $unit'),
//         onChanged: onChanged,
//       ),
//       Text('${range.start.round()} $unit - ${range.end.round()} $unit'),
//       Divider(),
//     ],
//   );
// }

// Widget _buildSelectionFilter(String title, List<String> options,
//     String? selectedValue, ValueChanged<String?> onChanged) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//       DropdownButton<String>(
//         value: selectedValue,
//         isExpanded: true,
//         hint: Text('Sélectionnez'),
//         onChanged: onChanged,
//         items: options.map((String value) {
//           return DropdownMenuItem<String>(
//             value: value,
//             child: Text(value),
//           );
//         }).toList(),
//       ),
//       Divider(),
//     ],
//   );
// }

// Widget _buildCheckboxFilter(
//     String title, bool currentValue, ValueChanged<bool?> onChanged) {
//   return CheckboxListTile(
//     title: Text(title),
//     value: currentValue,
//     onChanged: onChanged,
//   );
// }

// import 'package:flutter/material.dart';

// class FilterDialog extends StatefulWidget {
//   @override
//   _FilterDialogState createState() => _FilterDialogState();
// }

// class _FilterDialogState extends State<FilterDialog> {
//   RangeValues priceRange = RangeValues(0, 100000);
//   RangeValues yearRange = RangeValues(1990, 2024);
//   RangeValues kmRange = RangeValues(0, 500000);
//   RangeValues dinPowerRange = RangeValues(0, 500);
//   String? selectedDoors;
//   String? selectedTransmission;
//   String? selectedFuel;
//   bool manualTransmission = false;
//   bool automaticTransmission = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Tous les filtres'),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildCategorySection(),
//               _buildRangeFilter('Prix', '€', priceRange, (newRange) {
//                 setState(() {
//                   priceRange = newRange;
//                 });
//               }),
//               _buildBrandSection(),
//               _buildRangeFilter('Année-Modèle', '', yearRange, (newRange) {
//                 setState(() {
//                   yearRange = newRange;
//                 });
//               }),
//               _buildSelectionFilter(
//                   'Type de véhicule',
//                   ['4x4', 'SUV', 'Berline', 'Break', 'Cabriolet'],
//                   null, (value) {
//                 setState(() {
//                   // Handle type of vehicle selection
//                 });
//               }),
//               _buildSelectionFilter(
//                   'Carburant',
//                   ['Essence', 'Diesel', 'Hybride', 'Électrique'],
//                   selectedFuel, (value) {
//                 setState(() {
//                   selectedFuel = value;
//                 });
//               }),
//               _buildCheckboxFilter(
//                   'Boîte de vitesse', 'Manuelle', manualTransmission, (value) {
//                 setState(() {
//                   manualTransmission = value!;
//                 });
//               }),
//               _buildCheckboxFilter(
//                   'Boîte de vitesse', 'Automatique', automaticTransmission,
//                   (value) {
//                 setState(() {
//                   automaticTransmission = value!;
//                 });
//               }),
//               _buildRangeFilter('Kilométrage', 'km', kmRange, (newRange) {
//                 setState(() {
//                   kmRange = newRange;
//                 });
//               }),
//               _buildSelectionFilter(
//                   'Crit’air', ['0', '1', '2', '3', '4', '5'], null, (value) {
//                 setState(() {
//                   // Handle Crit'air selection
//                 });
//               }),
//               _buildRangeFilter('Puissance DIN', 'ch', dinPowerRange,
//                   (newRange) {
//                 setState(() {
//                   dinPowerRange = newRange;
//                 });
//               }),
//               _buildActionButtons(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildCategorySection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Catégorie', style: TextStyle(fontWeight: FontWeight.bold)),
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0),
//           child: Text('Voitures', style: TextStyle(fontSize: 16)),
//         ),
//         Divider(),
//       ],
//     );
//   }

//   Widget _buildBrandSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text('Marque', style: TextStyle(fontWeight: FontWeight.bold)),
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0),
//           child: Text('AUDI, BMW, CITROËN, FIAT, ...'),
//         ),
//         Align(
//           alignment: Alignment.centerRight,
//           child: TextButton(
//             onPressed: () {
//               // Handle show all brands
//             },
//             child: Text('Tout'),
//           ),
//         ),
//         Divider(),
//       ],
//     );
//   }

//   Widget _buildRangeFilter(String title, String unit, RangeValues range,
//       ValueChanged<RangeValues> onChanged) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//         RangeSlider(
//           values: range,
//           min: range.start,
//           max: range.end,
//           labels: RangeLabels(
//               '${range.start.round()} $unit', '${range.end.round()} $unit'),
//           onChanged: onChanged,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text('${range.start.round()} $unit'),
//             Text('${range.end.round()} $unit'),
//           ],
//         ),
//         Divider(),
//       ],
//     );
//   }

//   Widget _buildSelectionFilter(String title, List<String> options,
//       String? selectedValue, ValueChanged<String?> onChanged) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//         DropdownButton<String>(
//           value: selectedValue,
//           isExpanded: true,
//           hint: Text('Sélectionnez'),
//           onChanged: onChanged,
//           items: options.map((String value) {
//             return DropdownMenuItem<String>(
//               value: value,
//               child: Text(value),
//             );
//           }).toList(),
//         ),
//         Divider(),
//       ],
//     );
//   }

//   Widget _buildCheckboxFilter(String category, String label, bool currentValue,
//       ValueChanged<bool?> onChanged) {
//     return CheckboxListTile(
//       title: Text(label),
//       value: currentValue,
//       onChanged: onChanged,
//       controlAffinity: ListTileControlAffinity.leading,
//     );
//   }

//   Widget _buildActionButtons() {
//     return Padding(
//       padding: const EdgeInsets.only(top: 16.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           TextButton(
//             onPressed: () {
//               // Clear all filters
//               setState(() {
//                 priceRange = RangeValues(0, 100000);
//                 yearRange = RangeValues(1990, 2024);
//                 kmRange = RangeValues(0, 500000);
//                 dinPowerRange = RangeValues(0, 500);
//                 selectedDoors = null;
//                 selectedTransmission = null;
//                 selectedFuel = null;
//                 manualTransmission = false;
//                 automaticTransmission = false;
//               });
//             },
//             child: Text('Tout Effacer', style: TextStyle(color: Colors.red)),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               // Apply filters
//             },
//             child: Text('Rechercher'),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:automoto/models/vehicle.dart';

// class FilterDialog extends StatefulWidget {
//   final List<Vehicle> vehicles;

//   FilterDialog({required this.vehicles});

//   @override
//   _FilterDialogState createState() => _FilterDialogState();
// }

// class _FilterDialogState extends State<FilterDialog> {
//   // Initialize ranges based on vehicle data
//   RangeValues priceRange = RangeValues(0, 100000);
//   RangeValues fiscalPowerRange = RangeValues(0, 20);
//   RangeValues powerRange = RangeValues(0, 500); // For vehicle power
//   String? selectedDoors;
//   String? selectedTransmission;
//   bool hasPermit = false;
//   bool securePayment = false;

//   // Filters
//   String? selectedMake;
//   String? selectedModel;
//   int? selectedYear;
//   double? selectedPower;
//   double? selectedFiscalPower;

//   // Method to reset all filters
//   void _resetFilters() {
//     setState(() {
//       priceRange = RangeValues(0, 100000);
//       fiscalPowerRange = RangeValues(0, 20);
//       powerRange = RangeValues(0, 500);
//       selectedDoors = null;
//       selectedTransmission = null;
//       hasPermit = false;
//       securePayment = false;
//       selectedMake = null;
//       selectedModel = null;
//       selectedYear = null;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Extract unique values for each attribute with null-safety and tryParse for safer conversions
//     List<String> makes =
//         widget.vehicles.map((v) => v.marque ?? '').toSet().toList();
//     List<String> models =
//         widget.vehicles.map((v) => v.modele ?? '').toSet().toList();

//     List<int> years = widget.vehicles
//         .map((v) => int.tryParse(v.annee ?? '') ?? 0)
//         .where((year) => year != 0) // Ensure no invalid years are included
//         .toSet()
//         .toList();

//     List<int> powers = widget.vehicles
//         .map((v) => int.tryParse(v.puissance ?? '') ?? 0)
//         .where((power) => power != 0) // Ensure no invalid powers are included
//         .toSet()
//         .toList();

//     List<int> fiscalPowers = widget.vehicles
//         .map((v) => int.tryParse(v.puissanceFiscale ?? '') ?? 0)
//         .where((fiscalPower) =>
//             fiscalPower != 0) // Ensure no invalid fiscal powers
//         .toSet()
//         .toList();

//     List<String> doors = widget.vehicles
//         .map((v) => v.nombreDePlace?.toString() ?? '0')
//         .where((d) => d != '0') // Exclude invalid values
//         .toSet()
//         .toList();

//     // Dynamic min and max for the power ranges
//     double minPower = powers.isNotEmpty
//         ? powers.reduce((a, b) => a < b ? a : b).toDouble()
//         : 0;
//     double maxPower = powers.isNotEmpty
//         ? powers.reduce((a, b) => a > b ? a : b).toDouble()
//         : 500;

//     double minFiscalPower = fiscalPowers.isNotEmpty
//         ? fiscalPowers.reduce((a, b) => a < b ? a : b).toDouble()
//         : 0;
//     double maxFiscalPower = fiscalPowers.isNotEmpty
//         ? fiscalPowers.reduce((a, b) => a > b ? a : b).toDouble()
//         : 20;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Filtrer les véhicules'),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Make filter
//               _buildSelectionFilter('Marque', makes, selectedMake, (value) {
//                 setState(() {
//                   selectedMake = value;
//                 });
//               }),

//               // Model filter
//               _buildSelectionFilter('Modèle', models, selectedModel, (value) {
//                 setState(() {
//                   selectedModel = value;
//                 });
//               }),

//               // Year filter
//               _buildSelectionFilter(
//                   'Année',
//                   years.map((y) => y.toString()).toList(),
//                   selectedYear?.toString(), (value) {
//                 setState(() {
//                   selectedYear = int.tryParse(value ?? '');
//                 });
//               }),

//               // Power filter (dynamic range based on available vehicle data)
//               _buildRangeFilter(
//                   'Puissance (CV)', 'CV', RangeValues(minPower, maxPower),
//                   (newRange) {
//                 setState(() {
//                   powerRange = newRange;
//                 });
//               }),

//               // Fiscal Power filter (dynamic range based on available vehicle data)
//               _buildRangeFilter('Puissance Fiscale (CV)', 'CV',
//                   RangeValues(minFiscalPower, maxFiscalPower), (newRange) {
//                 setState(() {
//                   fiscalPowerRange = newRange;
//                 });
//               }),

//               // Price filter
//               _buildRangeFilter('Prix', '€', priceRange, (newRange) {
//                 setState(() {
//                   priceRange = newRange;
//                 });
//               }),

//               // Number of doors filter (dynamic values)
//               _buildSelectionFilter('Nombre de portes', doors, selectedDoors,
//                   (value) {
//                 setState(() {
//                   selectedDoors = value;
//                 });
//               }),

//               // Transmission filter
//               _buildSelectionFilter('Boîte de vitesse',
//                   ['Manuelle', 'Automatique'], selectedTransmission, (value) {
//                 setState(() {
//                   selectedTransmission = value;
//                 });
//               }),

//               // // Checkbox filters
//               // _buildCheckboxFilter('Avec permis', hasPermit, (value) {
//               //   setState(() {
//               //     hasPermit = value!;
//               //   });
//               // }),

//               // _buildCheckboxFilter('Paiement sécurisé', securePayment, (value) {
//               //   setState(() {
//               //     securePayment = value!;
//               //   });
//               // }),

//               // Add validation and reset buttons
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   ElevatedButton(
//                     onPressed: () {
//                       Navigator.of(context).pop(); // Close the filter dialog
//                     },
//                     child: Text('Valider'),
//                   ),
//                   OutlinedButton(
//                     onPressed: _resetFilters, // Clear all filters
//                     child: Text('Effacer les filtres'),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// Widget _buildRangeFilter(String title, String unit, RangeValues range,
//     ValueChanged<RangeValues> onChanged) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//       RangeSlider(
//         values: range,
//         min: range.start,
//         max: range.end,
//         divisions: 100,
//         labels: RangeLabels(
//             '${range.start.round()} $unit', '${range.end.round()} $unit'),
//         onChanged: onChanged,
//       ),
//       Text('${range.start.round()} $unit - ${range.end.round()} $unit'),
//       Divider(),
//     ],
//   );
// }

// Widget _buildSelectionFilter(String title, List<String> options,
//     String? selectedValue, ValueChanged<String?> onChanged) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
//       DropdownButton<String>(
//         value: selectedValue,
//         isExpanded: true,
//         hint: Text('Sélectionnez'),
//         onChanged: onChanged,
//         items: options.map((String value) {
//           return DropdownMenuItem<String>(
//             value: value,
//             child: Text(value),
//           );
//         }).toList(),
//       ),
//       Divider(),
//     ],
//   );
// }

// Widget _buildCheckboxFilter(
//     String title, bool currentValue, ValueChanged<bool?> onChanged) {
//   return CheckboxListTile(
//     title: Text(title),
//     value: currentValue,
//     onChanged: onChanged,
//   );
// }

import 'package:flutter/material.dart';
import 'package:automoto/models/vehicle.dart';

class FilterDialog extends StatefulWidget {
  final List<Vehicle> vehicles;

  FilterDialog({required this.vehicles});

  @override
  _FilterDialogState createState() => _FilterDialogState();
}

class _FilterDialogState extends State<FilterDialog> {
  RangeValues priceRange = RangeValues(0, 100000);
  RangeValues fiscalPowerRange = RangeValues(0, 20);
  RangeValues powerRange = RangeValues(0, 500); // Power range for vehicles
  String? selectedDoors;
  String? selectedTransmission;
  bool hasPermit = false;
  bool securePayment = false;

  String? selectedMake;
  String? selectedModel;
  int? selectedYear;
  double? selectedPower;
  double? selectedFiscalPower;

  void _resetFilters() {
    setState(() {
      priceRange = RangeValues(0, 100000);
      fiscalPowerRange = RangeValues(0, 20);
      powerRange = RangeValues(0, 500);
      selectedDoors = null;
      selectedTransmission = null;
      hasPermit = false;
      securePayment = false;
      selectedMake = null;
      selectedModel = null;
      selectedYear = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<String> makes =
        widget.vehicles.map((v) => v.marque ?? '').toSet().toList();
    List<String> models =
        widget.vehicles.map((v) => v.modele ?? '').toSet().toList();
    List<int> years = widget.vehicles
        .map((v) => int.tryParse(v.annee ?? '') ?? 0)
        .where((year) => year != 0)
        .toSet()
        .toList();
    List<int> powers = widget.vehicles
        .map((v) => int.tryParse(v.puissance ?? '') ?? 0)
        .where((power) => power != 0)
        .toSet()
        .toList();
    List<int> fiscalPowers = widget.vehicles
        .map((v) => int.tryParse(v.puissanceFiscale ?? '') ?? 0)
        .where((fiscalPower) => fiscalPower != 0)
        .toSet()
        .toList();
    List<String> doors = widget.vehicles
        .map((v) => v.nombreDePlace?.toString() ?? '0')
        .where((d) => d != '0')
        .toSet()
        .toList();

    double minPower = powers.isNotEmpty
        ? powers.reduce((a, b) => a < b ? a : b).toDouble()
        : 0;
    double maxPower = powers.isNotEmpty
        ? powers.reduce((a, b) => a > b ? a : b).toDouble()
        : 500;
    double minFiscalPower = fiscalPowers.isNotEmpty
        ? fiscalPowers.reduce((a, b) => a < b ? a : b).toDouble()
        : 0;
    double maxFiscalPower = fiscalPowers.isNotEmpty
        ? fiscalPowers.reduce((a, b) => a > b ? a : b).toDouble()
        : 20;

    return Scaffold(
      appBar: AppBar(
        title: Text('Filtrer les véhicules'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSelectionFilter('Marque', makes, selectedMake, (value) {
                setState(() {
                  selectedMake = value;
                });
              }),
              _buildSelectionFilter('Modèle', models, selectedModel, (value) {
                setState(() {
                  selectedModel = value;
                });
              }),
              _buildSelectionFilter(
                  'Année',
                  years.map((y) => y.toString()).toList(),
                  selectedYear?.toString(), (value) {
                setState(() {
                  selectedYear = int.tryParse(value ?? '');
                });
              }),
              _buildRangeFilter(
                  'Puissance (CV)', 'CV', RangeValues(minPower, maxPower),
                  (newRange) {
                setState(() {
                  powerRange = newRange;
                });
              }),
              _buildRangeFilter('Puissance Fiscale (CV)', 'CV',
                  RangeValues(minFiscalPower, maxFiscalPower), (newRange) {
                setState(() {
                  fiscalPowerRange = newRange;
                });
              }),
              _buildRangeFilter('Prix', '€', priceRange, (newRange) {
                setState(() {
                  priceRange = newRange;
                });
              }),
              _buildSelectionFilter('Nombre de portes', doors, selectedDoors,
                  (value) {
                setState(() {
                  selectedDoors = value;
                });
              }),
              _buildSelectionFilter('Boîte de vitesse',
                  ['Manuelle', 'Automatique'], selectedTransmission, (value) {
                setState(() {
                  selectedTransmission = value;
                });
              }),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text('Valider'),
                  ),
                  OutlinedButton(
                    onPressed: _resetFilters,
                    child: Text('Effacer les filtres'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildRangeFilter(String title, String unit, RangeValues range,
    ValueChanged<RangeValues> onChanged) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      RangeSlider(
        values: range,
        min: range.start,
        max: range.end,
        divisions: 100,
        labels: RangeLabels(
            '${range.start.round()} $unit', '${range.end.round()} $unit'),
        onChanged: onChanged,
      ),
      Text('${range.start.round()} $unit - ${range.end.round()} $unit'),
      Divider(),
    ],
  );
}

Widget _buildSelectionFilter(String title, List<String> options,
    String? selectedValue, ValueChanged<String?> onChanged) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      DropdownButton<String>(
        value: selectedValue,
        isExpanded: true,
        hint: Text('Sélectionnez'),
        onChanged: onChanged,
        items: options.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
      ),
      Divider(),
    ],
  );
}

Widget _buildCheckboxFilter(
    String title, bool currentValue, ValueChanged<bool?> onChanged) {
  return CheckboxListTile(
    title: Text(title),
    value: currentValue,
    onChanged: onChanged,
  );
}
