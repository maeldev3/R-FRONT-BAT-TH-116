import 'package:flutter/material.dart';
import 'package:automoto/models/vehicle.dart';

class FilterDialog extends StatefulWidget {
  final List<Vehicule> vehicles;
  final Function(Map<String, dynamic>) onApplyFilters;

  FilterDialog({required this.vehicles, required this.onApplyFilters});

  @override
  _FilterDialogState createState() => _FilterDialogState();
}

class _FilterDialogState extends State<FilterDialog> {
  // RangeValues priceRange = RangeValues(0, 100000);
  RangeValues fiscalPowerRange = RangeValues(2, 20);
  RangeValues powerRange = RangeValues(50, 500);
  String? selectedDoors;
  String? selecteEnergie;
  String? boitedevitesse;
  // bool hasPermit = false;
  // bool securePayment = false;
  final List<String> energies = [
    'diesel',
    'essence',
    'électrique',
    'hybrides',
    'hybrides rechargeables',
    'hybrides non rechargeables',
    'bicarburation essence / GPL',
    'bicarburation essence bioéthanol',
    'autres énergies alternatives'
  ];

  String? selectedMake;
  String? selectedModel;
  int? selectedYear;
  double? selectedPower;
  double? selectedFiscalPower;

  void _resetFilters() {
    setState(() {
      // priceRange = RangeValues(0, 100000);
      fiscalPowerRange = RangeValues(0, 20);
      powerRange = RangeValues(0, 500);
      selectedDoors = null;
      boitedevitesse = null;
      // hasPermit = false;
      // securePayment = false;
      selectedMake = null;
      selectedModel = null;
      selectedYear = null;
      selecteEnergie = null;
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
        .map((v) =>
            int.tryParse(v.puissance ?? '') ??
            0) // Convertir la puissance en entier
        .where((power) => power != 0) // Filtrer les puissances non nulles
        .toSet() // Éviter les doublons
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

    //  powerRange
    // RangeValues powerRange = RangeValues(minPower, maxPower);

// Initialiser la plage fiscale
    // RangeValues fiscalPowerRange = RangeValues(minFiscalPower, maxFiscalPower);

    // Calculer la puissance minimale et maximale pour définir la plage de filtrage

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

              Text(
                'Puissance (CV)', // Titre
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${powerRange.start.round()} CV', // Label pour la puissance minimale
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${powerRange.end.round()} CV', // Label pour la puissance maximale
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              RangeSlider(
                values: powerRange, // La plage actuellement sélectionnée
                min: minPower.toDouble(), // La valeur minimale possible
                max: maxPower.toDouble(), // La valeur maximale possible
                divisions: (maxPower - minPower)
                    .toInt(), // Divise la plage en segments cliquables
                labels: RangeLabels(
                  '${powerRange.start.round()} CV', // Label pour la puissance minimale
                  '${powerRange.end.round()} CV', // Label pour la puissance maximale
                ),
                onChanged: (RangeValues newRange) {
                  setState(() {
                    // powerRange = newRange; // Met à jour la plage sélectionnée
                    powerRange = RangeValues(
                      newRange.start
                          .clamp(minPower.toDouble(), maxPower.toDouble()),
                      newRange.end
                          .clamp(minPower.toDouble(), maxPower.toDouble()),
                    );
                  });
                },
              ),

              Text(
                'Puissance Fiscale (CV)', // Titre
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${fiscalPowerRange.start.round()} CV', // Label pour la puissance minimale
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${fiscalPowerRange.end.round()} CV', // Label pour la puissance maximale
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              RangeSlider(
                values: fiscalPowerRange, // La plage actuellement sélectionnée
                min: minFiscalPower.toDouble(), // La valeur minimale possible
                max: maxFiscalPower.toDouble(), // La valeur maximale possible
                divisions: (maxFiscalPower - minFiscalPower)
                    .toInt(), // Divise la plage en segments cliquables
                labels: RangeLabels(
                  '${fiscalPowerRange.start.round()} CV', // Label pour la puissance minimale
                  '${fiscalPowerRange.end.round()} CV', // Label pour la puissance maximale
                ),
                onChanged: (RangeValues newRange) {
                  setState(() {
                    // Met à jour la plage sélectionnée avec les limites définies
                    fiscalPowerRange = RangeValues(
                      newRange.start.clamp(
                          minFiscalPower.toDouble(), maxFiscalPower.toDouble()),
                      newRange.end.clamp(
                          minFiscalPower.toDouble(), maxFiscalPower.toDouble()),
                    );
                  });
                },
              ),

              // _buildRangeFilter('Prix', '€', priceRange, (newRange) {
              //   setState(() {
              //     priceRange = newRange;
              //   });
              // }),
              _buildSelectionFilter('Nombre de portes', doors, selectedDoors,
                  (value) {
                setState(() {
                  selectedDoors = value;
                });
              }),
              _buildSelectionFilter('Boîte de vitesse',
                  ['manuelle', 'automatique'], boitedevitesse, (value) {
                setState(() {
                  boitedevitesse = value;
                });
              }),
              _buildSelectionFilter('Energie', energies, selecteEnergie,
                  (value) {
                setState(() {
                  // selecteEnergie = value;
                  selecteEnergie = value;
                });
              }),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Navigator.of(context).pop();
                      widget.onApplyFilters({
                        'marque': selectedMake,
                        'modele': selectedModel,
                        'annee': selectedYear,
                        'puissance': powerRange, // Ajout du filtre de puissance
                        // 'power': selectedPower,
                        // 'fiscalPower': selectedFiscalPower,
                        // 'priceRange': priceRange,
                        // 'powerRange': powerRange,
                        'boite_de_vitesse': boitedevitesse,
                        'puissance_fiscale': fiscalPowerRange,
                        'nombreDePlace': selectedDoors,
                        'type_carburant': selecteEnergie,
                      });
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
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16.0,
            color: Colors.blueGrey, // Couleur de titre améliorée
          ),
        ),
      ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5.0),
        decoration: BoxDecoration(
          color: Colors.white, // Fond blanc pour un look propre
          borderRadius: BorderRadius.circular(8.0), // Bordures arrondies
          border: Border.all(
            color: Colors.blueGrey.shade200, // Couleur de la bordure
            width: 1.5,
          ),
        ),
        child: DropdownButton<String>(
          value: selectedValue,
          isExpanded: true,
          underline: SizedBox(), // Supprime la ligne par défaut
          hint: Text(
            'Sélectionnez',
            style: TextStyle(
              color: Colors.blueGrey.shade400, // Couleur du texte indicatif
            ),
          ),
          onChanged: onChanged,
          items: options.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 14.0,
                  color: Colors.black87, // Couleur du texte dans le dropdown
                ),
              ),
            );
          }).toList(),
        ),
      ),
      SizedBox(
          height:
              16.0), // Espace entre les éléments pour une meilleure lisibilité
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
