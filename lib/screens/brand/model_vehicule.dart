import 'package:flutter/material.dart';
import '../../../config.dart';

class BrandModelVehiculScreen extends StatelessWidget {
  final List<Map<String, String>> categories = [
    {"name": "Berline"},
    {"name": "Break"},
    {"name": "Citadine"},
    {"name": "Monospace"},
    {"name": "4x4 - SUV - Crossover"},
    {"name": "Fourgonette/Fourgon"},
  ];

  final List<Map<String, String>> vehicles = [
    {
      "image": AppConfig.defaultvehicule,
      "name": "MEGANE 4",
      "price": "31 500 €",
      "category": "Berline"
    },
    {
      "image": AppConfig.defaultvehicule,
      "name": "MEGANE 5",
      "price": "34 000 €",
      "category": "Berline"
    },
    {
      "image": AppConfig.defaultvehicule,
      "name": "MEGANE 4 RS",
      "price": "53 450 €",
      "category": "Berline"
    },
    {
      "image": AppConfig.defaultvehicule,
      "name": "GRAND KANGOO 3",
      "price": "29 000 €",
      "category": "Break"
    },
    {
      "image": AppConfig.defaultvehicule,
      "name": "KANGOO 3",
      "price": "25 900 €",
      "category": "Break"
    },
    {
      "image": AppConfig.defaultvehicule,
      "name": "MEGANE 4 ESTATE",
      "price": "32 500 €",
      "category": "Break"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Choisissez Votre Modèle'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CHOISISSEZ VOTRE MODÈLE',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            _buildCategoryFilters(),
            SizedBox(height: 16),
            Expanded(child: _buildVehicleGrid()),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryFilters() {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: categories.map((category) {
        return FilterChip(
          label: Text(category["name"]!),
          onSelected: (bool value) {},
        );
      }).toList(),
    );
  }

  Widget _buildVehicleGrid() {
    Map<String, List<Map<String, String>>> categorizedVehicles = {};
    vehicles.forEach((vehicle) {
      categorizedVehicles
          .putIfAbsent(vehicle['category']!, () => [])
          .add(vehicle);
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
                  children: entry.value.map((vehicle) {
                    return _buildVehicleCard(vehicle);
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

  Widget _buildVehicleCard(Map<String, String> vehicle) {
    return Container(
      width: 200, // Set a fixed width for each vehicle card
      child: Card(
        elevation: 4,
        margin: EdgeInsets.all(8),
        child: Column(
          children: [
            Image.network(
              vehicle['image']!,
              height: 120,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 8),
            Text(
              vehicle['name']!,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 4),
            Text(
              vehicle['price']!,
              style: TextStyle(fontSize: 14),
            ),
            Text(
              "(prix catalogue)",
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
