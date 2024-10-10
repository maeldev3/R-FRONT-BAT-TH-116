// import 'package:flutter/material.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Text(
//         'Bienvenue dans l\'Accueil',
//         style: TextStyle(fontSize: 24),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../repositories/vehicle_repository.dart';
import '../models/vehicle.dart';
import './vehicule/VehicleDetailScreen.dart';
import '../screens/vehicule/add_vehicule_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final VehicleRepository vehicleRepository = VehicleRepository();
  List<Vehicle> vehicles = [];
  bool isLoading = true;
  bool _isExpanded = false; // Ajouté pour gérer l'état d'expansion des FABs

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
      List<Vehicle> fetchedVehicles = await vehicleRepository.fetchVehicles();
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

  void _toggleFab() {
    setState(() {
      _isExpanded = !_isExpanded; // Alterne l'état d'expansion
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section des meilleures marques
                _buildSectionTitle('Meilleure marque', () {}),
                SizedBox(height: 10),
                _buildBrandFilter(),
                SizedBox(height: 20),

                // Section des meilleurs tarifs
                _buildSectionTitle('Meilleur tarif', () {}),
                SizedBox(height: 10),
                isLoading
                    ? Center(child: CircularProgressIndicator())
                    : vehicles.isEmpty
                        ? Center(child: Text('Aucun véhicule trouvé.'))
                        : _buildVehicleList(),
                SizedBox(height: 20),

                // Section des voitures de luxe
                _buildSectionTitle('Voitures de luxe', () {}),
                _buildLuxuryVehicleList(),
              ],
            ),
          ),

          // Bouton flottant principal
          Align(
            alignment: Alignment.bottomRight,
            child: Stack(
              children: [
                // Boutons supplémentaires qui apparaissent lors de l'expansion
                if (_isExpanded) ...[
                  Positioned(
                    bottom: 80,
                    right: 30,
                    child: FloatingActionButton(
                      onPressed: () {
                        // Action pour créer une voiture
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => AddVehicleScreen()),
                        );
                      },
                      backgroundColor: Colors.green,
                      child: Icon(Icons.car_repair),
                    ),
                  ),
                  Positioned(
                    bottom: 140,
                    right: 30,
                    child: FloatingActionButton(
                      onPressed: () {
                        // Action pour accéder au garage
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => GarageScreen()),
                        );
                      },
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.garage),
                    ),
                  ),
                ],
                // Bouton flottant principal
                FloatingActionButton(
                  onPressed: _toggleFab,
                  child: Icon(_isExpanded ? Icons.close : Icons.add),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget d'aide pour les titres de section
  Widget _buildSectionTitle(String title, VoidCallback onSeeAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: Text(
            'Voir Tout',
            style: TextStyle(color: Colors.blue),
          ),
        ),
      ],
    );
  }

  // Boutons de filtre des marques principales
  Widget _buildBrandFilter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildBrandButton('All'),
        _buildBrandButton('Mercedes'),
        _buildBrandButton('Audi'),
        _buildBrandButton('Tesla'),
      ],
    );
  }

  Widget _buildBrandButton(String brand) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[200], // couleur d'arrière-plan
        foregroundColor: Colors.black, // couleur du texte
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(brand),
    );
  }

  // Liste des véhicules les mieux notés à partir des données récupérées
  Widget _buildVehicleList() {
    return Column(
      children: vehicles.map((vehicle) {
        return _buildVehicleItem(
            vehicle.marque ?? 'Marque non spécifiée',
            vehicle.modele,
            vehicle.kilometrage != null
                ? '${vehicle.kilometrage} (${vehicle.annee})'
                : 'Aucune évaluation disponible',
            vehicle.images.isNotEmpty
                ? vehicle.images[0].url
                : 'assets/images/car.jpg',
            vehicle);
      }).toList(),
    );
  }

  // Carte d'élément de véhicule
  Widget _buildVehicleItem(
      String name, price, String rating, String imageUrl, vehicle) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              height: 100,
              width: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 5),
                Text('$price',
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.yellow, size: 16),
                    SizedBox(width: 5),
                    Text(rating, style: TextStyle(fontSize: 12)),
                  ],
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 25, // Définir la hauteur souhaitée du bouton
                  width: 100, // Définir la largeur souhaitée du bouton
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              VehicleDetailScreen(vehicle: vehicle),
                        ),
                      );
                    },
                    child: Text('Détail'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
          Icon(Icons.favorite_border),
          SizedBox(width: 10),
        ],
      ),
    );
  }

  // Liste des véhicules de luxe
  Widget _buildLuxuryVehicleList() {
    return Column(
      children: [
        _buildVehicleItem(
            'Audi Q7',
            '6,00,000',
            '4.8 (200 reviews)',
            'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
            'x'),
        SizedBox(height: 10),
        _buildVehicleItem(
            'Porsche Panamera',
            '7,00,000',
            '4.9 (100 reviews)',
            'http://192.168.88.16:8000/storage/images/vehicles/default/default.jpg',
            'q'),
      ],
    );
  }
}

class GarageScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Garage")),
      body: Center(child: Text("Écran du garage")),
    );
  }
}
