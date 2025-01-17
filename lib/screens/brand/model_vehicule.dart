// import 'package:automoto/models/Vehicle.dart';
import '../../models/vehicle.dart';
import 'package:flutter/material.dart';
import '../../../config.dart';
import '../../repositories/models_repository.dart';
import '../../models/model_marque.dart';
import '../../../screens/vehicule/VehicleDetailScreen.dart';

class BrandModelVehiculScreen extends StatefulWidget {
  final int brandId;

  BrandModelVehiculScreen({required this.brandId});

  @override
  _BrandModelVehiculScreenState createState() =>
      _BrandModelVehiculScreenState();
}

class _BrandModelVehiculScreenState extends State<BrandModelVehiculScreen> {
  List<ModelBrand> modelVehicule = []; // Liste des modèles de véhicule
  bool isLoading = true; // Afficher un état de chargement
  List<Map<String, dynamic>> modelWithVehicule = [];
  ModelsWithVehiculeRepository repository = ModelsWithVehiculeRepository();

  @override
  void initState() {
    super.initState();
    _fetchVehicleModels(); // Récupérer les modèles de véhicules au lancement
  }

  // Récupérer les modèles de véhicules du dépôt
  void _fetchVehicleModels() async {
    setState(() {
      isLoading = true;
    });

    try {
      Map<String, dynamic> fetchedData =
          await repository.fetchModelswithVehicule(widget.brandId);

      List<ModelBrand> fetchedModels = fetchedData['models'];
      List<dynamic> fetchedVehicles = fetchedData['vehiculewithmodel'];

      setState(() {
        modelVehicule = fetchedModels;
        modelWithVehicule = fetchedVehicles.cast<Map<String, dynamic>>();
        isLoading = false;
      });
    } catch (error) {
      print("Erreur lors de la récupération des véhicules : $error");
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
        title: Text('Choisissez Votre Modèle'),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16),
                  _buildCategoryFilters(), // Filtres pour les catégories de modèles
                  SizedBox(height: 16),
                  Expanded(child: _buildVehicleGrid()), // Grille des véhicules
                ],
              ),
            ),
    );
  }

  // Filtres par catégorie
  Widget _buildCategoryFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        children: modelVehicule.map((category) {
          return FilterChip(
            label: Text(category.name!),
            onSelected: (bool value) {},
          );
        }).toList(),
      ),
    );
  }

  // Grille de véhicules groupée par modèle
  Widget _buildVehicleGrid() {
    Map<String, List<Map<String, dynamic>>> categorizedVehicles = {};

    modelWithVehicule.forEach((vehicle) {
      String vehicleName = vehicle['name']?.toString() ?? 'Unknown';
      categorizedVehicles.putIfAbsent(vehicleName, () => []).add(vehicle);
    });

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: categorizedVehicles.entries.map((entry) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.key,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: entry.value.map<Widget>((vehicle) {
                    return _buildVehiclesRow(
                        vehicle); // Affichage des véhicules
                  }).toList(),
                ),
              ),
              SizedBox(height: 20),
            ],
          );
        }).toList(),
      ),
    );
  }

  // Ligne des véhicules par catégorie
  Widget _buildVehiclesRow(Map<String, dynamic> vehicle) {
    if (vehicle['vehicles'] != null && vehicle['vehicles'] is List) {
      List<Widget> vehicleCards =
          (vehicle['vehicles'] as List).map<Widget>((item) {
        return _buildVehicleCard(Vehicule.fromJson(item));
      }).toList();

      return Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        children: vehicleCards,
      );
    } else {
      return SizedBox(); // Retourne un widget vide si aucun véhicule n'est trouvé
    }
  }

  // Carte de véhicule individuelle avec navigation vers le détail
  Widget _buildVehicleCard(Vehicule vehicle) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                VehicleDetailScreen(vehicle: vehicle),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0); // Commence à droite
              const end = Offset.zero; // Se termine à la position d'origine
              final tween = Tween(begin: begin, end: end);
              final offsetAnimation = animation.drive(tween);

              return SlideTransition(
                position: offsetAnimation,
                child: child, // La nouvelle page
              );
            },
          ),
        );
      },
      child: Card(
        elevation: 4,
        margin: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (vehicle.images != null && vehicle.images.isNotEmpty)
              Image.network(
                vehicle.images[0].url, // Correction de l'accès à l'image
                height: 120,
                fit: BoxFit.cover,
                width: 200,
              )
            else
              _buildSkeletonImage(),
            // Image.asset(
            //   'assets/images/car.jpg', // Image par défaut si aucune image
            //   height: 120,
            //   width: 200,
            //   fit: BoxFit.cover,
            // ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vehicle.marque ?? 'Marque inconnue',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    vehicle.modele ?? 'Modèle inconnu',
                    style: TextStyle(fontSize: 14),
                  ),
                  Text(
                    'Année: ${vehicle.annee ?? 'Inconnue'}',
                    style: TextStyle(fontSize: 12),
                  ),
                  Text(
                    'Kilométrage: ${vehicle.kilometrage ?? 'Inconnu'}',
                    style: TextStyle(fontSize: 12),
                  ),
                  if (vehicle.puissance != null)
                    Text(
                      'Puissance: ${vehicle.puissance}',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  // Fonction pour afficher une image "skeleton" par défaut en cas d'erreur de chargement de l'image
}

Widget _buildSkeletonImage() {
  return Container(
    height: 120,
    width: 200,
    color: Colors.grey[300], // Couleur grise pour simuler le skeleton
    child: Icon(
      Icons.directions_car, // Icône par défaut
      color: Colors.grey[600],
      size: 60,
    ),
  );
}
