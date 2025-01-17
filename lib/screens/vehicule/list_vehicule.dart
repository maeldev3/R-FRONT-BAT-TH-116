import 'package:automoto/widgets/vehucle/list/filter_dialogue.dart';
import 'package:flutter/material.dart';
import '../../repositories/vehicle_repository.dart';
import '../../models/vehicle.dart';
import '../../widgets/vehucle/list/vehicle_item.dart';
import '../../widgets/vehucle/list/skeleton_loading.dart'; // Importez le widget de squelette

class ListVehicleScreen extends StatefulWidget {
  final String item; // Change this to a single string
  // const ListVehicleScreen({Key? key}) : super(key: key);
  const ListVehicleScreen({Key? key, required this.item}) : super(key: key);

  @override
  _ListVehicleScreenState createState() => _ListVehicleScreenState();
}

class _ListVehicleScreenState extends State<ListVehicleScreen> {
  final VehicleRepository vehicleRepository = VehicleRepository();
  List<Vehicule> vehicles = [];
  List<Vehicule> filteredVehicles = [];
  bool isLoading = true;
  String searchQuery = '';
  String? selecteEnergie;

  // Les filtres appliqués
  String? selectedMake;
  String? selectedModel;
  int? selectedYear;
  String? selectedDoors;
  double? selectedPower;
  String? boitedevitesse;
  // double? selectedFiscalPower;
  // RangeValues priceRange = RangeValues(0, 100000);
  RangeValues powerRange = RangeValues(50, 500);
  RangeValues fiscalPowerRange = RangeValues(2, 20);

  @override
  void initState() {
    super.initState();
    fetchVehicles();
    print(widget.item);
  }

  void fetchVehicles() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Vehicule> fetchedVehicles =
          await vehicleRepository.fetchallVehiclesStatus(widget.item);
      setState(() {
        vehicles = fetchedVehicles;
        filteredVehicles = fetchedVehicles;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des véhicules  : $error'),
        ),
      );
    }
  }

  void _filterVehicles(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      filteredVehicles = vehicles.where((vehicle) {
        return (vehicle.marque?.toLowerCase().contains(searchQuery) ?? false) ||
            (vehicle.modele?.toLowerCase().contains(searchQuery) ?? false);
      }).toList();
    });
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return FilterDialog(
          vehicles: vehicles,
          onApplyFilters: (filters) {
            setState(() {
              selectedMake = filters['marque'];
              selectedModel = filters['modele'];
              selectedYear = filters['annee'];
              powerRange = filters['puissance'];
              fiscalPowerRange =
                  filters['puissance_fiscale'] ?? RangeValues(2, 20);
              selectedDoors = filters['nombre_de_place'];
              boitedevitesse = filters['boite_de_vitesse'];
              selecteEnergie = filters['type_carburant'];
            });

            // Ajoutez des prints pour vérifier les filtres appliqués
            // print("Marque sélectionnée : $selectedMake");
            // print("Modèle sélectionné : $selectedModel");
            // print("Année sélectionnée : $selectedYear");
            print("selecteEnergie : $selecteEnergie");
            // Appliquez ici le filtrage basé sur la marque, le modèle et l'année
            filteredVehicles = vehicles.where((vehicle) {
              bool matchesMake = selectedMake == null ||
                  vehicle.marque?.toLowerCase() == selectedMake?.toLowerCase();
              bool matchesModel = selectedModel == null ||
                  vehicle.modele?.toLowerCase() == selectedModel?.toLowerCase();
              bool matchesYear = selectedYear == null ||
                  vehicle.annee == selectedYear.toString();

              bool typeCarburant = selecteEnergie == null ||
                  vehicle.typeCarburant == selecteEnergie.toString();

              bool matchesDoor = selectedDoors == null ||
                  vehicle.nombreDePlace == int.parse(selectedDoors!);

              bool boiteDevitesee = boitedevitesse == null ||
                  vehicle.boite_de_vitesse == boitedevitesse.toString();

              // Filtre par puissance
              double vehiclePower =
                  double.tryParse(vehicle.puissance ?? '') ?? 0;

              bool matchesPower = vehiclePower >= powerRange.start &&
                  vehiclePower <= powerRange.end;

              // Filtre par puissance
              double vehiclePowerfiscal =
                  double.tryParse(vehicle.puissanceFiscale ?? '') ?? 0;

              bool matchesPowerFiscal =
                  vehiclePowerfiscal >= fiscalPowerRange.start &&
                      vehiclePowerfiscal <= fiscalPowerRange.end;

              return matchesMake &&
                  matchesModel &&
                  matchesYear &&
                  matchesPower &&
                  matchesDoor &&
                  boiteDevitesee &&
                  typeCarburant &&
                  matchesPowerFiscal;
            }).toList();

            // Affichez la liste filtrée après l'application des filtres
            print("Véhicules filtrés : ${filteredVehicles.length}");

            Navigator.of(context)
                .pop(); // Ferme la boîte de dialogue après l'application du filtre
          },
        );
      },
    );
  }

  void resetFilters() {
    setState(() {
      fetchVehicles(); // Réinitialise chaque élément de la liste à 'false'
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des véhicules'),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed:
                resetFilters, // Réinitialiser les filtres lorsque l'icône est cliquée
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: _filterVehicles,
              decoration: InputDecoration(
                labelText: 'Rechercher un véhicule',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: isLoading
                  ? ListView(
                      children:
                          List.generate(5, (index) => const SkeletonLoading()),
                    )
                  : filteredVehicles.isEmpty
                      ? Center(child: Text('Aucun véhicule trouvé.'))
                      : ListView.builder(
                          itemCount: filteredVehicles.length,
                          itemBuilder: (context, index) {
                            return VehicleItem(
                                vehicle: filteredVehicles[index]);
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
