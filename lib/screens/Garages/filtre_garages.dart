import 'package:automoto/models/departement.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/region.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GarageFiltreListScreen extends StatefulWidget {
  @override
  _GarageFiltreListScreenState createState() => _GarageFiltreListScreenState();
}

class _GarageFiltreListScreenState extends State<GarageFiltreListScreen> {
  String selectedCountry = 'France';
  String location = '';
  double selectedRadius = 50;
    int selectedSpecialityIndex = 0; // Indice de l'élément sélectionné pour la spécialité
  int selectedMotifIndex = -1; // Indice de l'élément sélectionné pour les motifs


  final List<double> radiusOptions = [50, 100, 150, 200, 400];

  List<Garage> garages = [
    Garage(
      id: 1,
      name: 'Garage AutoFix',
      ville: 'Paris',
      address: '12 Rue de la Paix',
      speciality: 'Mécanique générale',
      phone: '01 23 45 67 89',
      email: 'contact@autofix.com',
      siret: '12345678901234',
      region: Region(nom: 'Île-de-France', code: 'IDF'),
      department: Departement(nom: 'Paris', code: '75', codeRegion: 'IDF'),
      establishment_date: '2025-02-02',
      latitude: 48.8566,
      longitude: 2.3522,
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
      siret: '98765432109876',
      region: Region(nom: 'Auvergne-Rhône-Alpes', code: 'ARA'),
      department: Departement(nom: 'Lyon', code: '69', codeRegion: 'ARA'),
      establishment_date: '2025-02-02',
      latitude: 45.764,
      longitude: 4.8357,
      images: [],
    ),
  ];

  String? selectedVille;
  String? selectedSpeciality;
  String? selectedRegion;
  String? selectedDepartment;
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    List<Garage> filteredGarages = garages.where((garage) {
      bool matchesVille =
          selectedVille == null || garage.ville == selectedVille;
      bool matchesSpeciality =
          selectedSpeciality == null || garage.speciality == selectedSpeciality;
      bool matchesRegion =
          selectedRegion == null || garage.region!.nom! == selectedRegion;
      bool matchesDepartment = selectedDepartment == null ||
          garage.department!.nom == selectedDepartment;
      bool matchesSiret = searchController.text.isEmpty ||
          (garage.siret != null &&
              garage.siret!.contains(searchController.text));

      return matchesVille &&
          matchesSpeciality &&
          matchesRegion &&
          matchesDepartment &&
          matchesSiret;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Filtres des garages'),
      ),
      body: SingleChildScrollView(
        physics:
            const BouncingScrollPhysics(), // Effet de rebond lors du défilement
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTechnicalDataFilter(),
              const SizedBox(height: 16),
              _buildFilterCard(),

              const SizedBox(height: 16),
              _buildDropdownFilters(),
              const SizedBox(height: 16),
              _buildSearchField(),
              const SizedBox(height: 16),

              // Utilisez une hauteur définie pour la liste des garages
              SizedBox(
                height: MediaQuery.of(context).size.height *
                    0.6, // Hauteur dynamique
                child: ListView.builder(
                  physics:
                      const BouncingScrollPhysics(), // Ajout d'un effet de rebond
                  itemCount: filteredGarages.length,
                  itemBuilder: (context, index) {
                    final garage = filteredGarages[index];
                    return _buildGarageCard(garage);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterCard() {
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
                  value: selectedCountry,
                  icon: const Icon(Icons.arrow_drop_down),
                  onChanged: (value) {
                    setState(() {
                      selectedCountry = value!;
                    });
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
              onChanged: (value) {
                setState(() {
                  location = value;
                });
              },
            ),
            const SizedBox(height: 16),
            const Text('Rayon (km)',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: radiusOptions.map((radius) {
                return ChoiceChip(
                  label: Text(radius.toString()),
                  selected: selectedRadius == radius,
                  onSelected: (isSelected) {
                    setState(() {
                      selectedRadius = radius;
                    });
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownFilters() {
    return Row(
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
            items: garages.map((garage) {
              return DropdownMenuItem(
                value: garage.ville,
                child: Text(garage.ville ?? ''),
              );
            }).toList(),
          ),
        ),
        const SizedBox(width: 16),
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
            items: garages.map((garage) {
              return DropdownMenuItem(
                value: garage.speciality,
                child: Text(garage.speciality ?? ''),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: searchController,
      decoration: InputDecoration(
        labelText: 'Rechercher par SIRET',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onChanged: (value) {
        setState(() {});
      },
    );
  }

  Widget _buildGarageCard(Garage garage) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(garage.name ?? 'Nom non disponible'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ville: ${garage.ville ?? 'N/A'}'),
            Text('Adresse: ${garage.address ?? 'N/A'}'),
            Text('Téléphone: ${garage.phone ?? 'N/A'}'),
            Text('Email: ${garage.email ?? 'N/A'}'),
            Text('SIRET: ${garage.siret ?? 'N/A'}'),
          ],
        ),
      ),
    );
  }

 Widget _buildTechnicalDataFilter() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.settings, color: Colors.black),
                SizedBox(width: 8),
                Text(
                  'Specialité',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildFilterSection(
              title: 'Specialité',
              options: [
                'Auto',
                'Moto',
                'Auto moto'
              ],
              selectedIndex: selectedSpecialityIndex, // Indice de sélection actuel
              onSelect: (index) {
                setState(() {
                  selectedSpecialityIndex = index; // Mise à jour de l'index sélectionné
                });
              },
            ),
            const SizedBox(height: 16),
            _buildFilterSection(
              title: 'Motifs',
              options: [
                'Entretien',
                'Reparation',
                'Accessoires',
                'Controle technique',
                'Diagnostique'
              ],
              selectedIndex: selectedMotifIndex, // Indice de sélection actuel
              onSelect: (index) {
                setState(() {
                  selectedMotifIndex = index; // Mise à jour de l'index sélectionné
                });
              },
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                // Handle hiding unused filters
              },
              child: const Text(
                '— Masquer tous les filtres inutilisés',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterSection({
    required String title,
    required List<String> options,
    required int selectedIndex,
    required Function(int) onSelect,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: options.asMap().entries.map((entry) {
            int index = entry.key;
            String option = entry.value;
            return ChoiceChip(
              label: Text(option),
              selected: selectedIndex == index,
              selectedColor: Colors.black,
              labelStyle: TextStyle(
                color: selectedIndex == index ? Colors.white : Colors.black,
              ),
              onSelected: (isSelected) {
                onSelect(index);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
