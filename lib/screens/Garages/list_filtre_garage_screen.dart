import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/repositories/garages_repository.dart';
import 'package:automoto/screens/Garages/filtre_garages.dart';
import 'package:automoto/widgets/Garages/AllGarages/map_garage.dart';
import 'package:automoto/widgets/Garages/menu_floating_garage.dart';
import 'package:flutter/material.dart';
import 'package:automoto/screens/Garages/garage_detail_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class ListFiltreGarageScreen extends StatefulWidget {
  final Map<String, String> filters;
  final List<int> filterMotif;
  final List<int> filterServiceIds;
  final List<int> selectedVehicleIds;
  final List<int> brandIds;
  final List<int> modelIds;
  final double lat;
  final double long;
  final int distance;

  const ListFiltreGarageScreen({
    Key? key,
    required this.filters,
    required this.filterMotif,
    required this.filterServiceIds,
    required this.selectedVehicleIds,
    required this.brandIds,
    required this.modelIds,
    required this.lat,
    required this.long,
    required this.distance,
  }) : super(key: key);

  @override
  State<ListFiltreGarageScreen> createState() => _GaragesListScreenState();
}

class _GaragesListScreenState extends State<ListFiltreGarageScreen> {
  late Future<List<Garage>> futureGarages;
  List<Garage> allGarages = [];
  List<Garage> filteredGarages = [];
  TextEditingController _searchController = TextEditingController();

  // late Future<List<Garage>> futureGarages;
  final GaragesRepository garageRepository = GaragesRepository();

  @override
  void initState() {
    super.initState();

    futureGarages = garageRepository.fetchFilteredGarages(
        widget.filters,
        widget.filterMotif,
        widget.filterServiceIds,
        widget.selectedVehicleIds,
        widget.brandIds,
        widget.modelIds,
        widget.lat,
        widget.long,
        widget.distance);
    futureGarages.then((garages) {
      setState(() {
        allGarages = garages;
        filteredGarages =
            allGarages; // Initialiser filteredGarages avec tous les garages
      });
    });

    // Ajouter l'écouteur sur le champ de recherche
    _searchController.addListener(_filterGarages);
  }

  void _filterGarages() {
    setState(() {
      filteredGarages = allGarages
          .where((garage) =>
              garage.name != null &&
              garage.name!
                  .toLowerCase()
                  .contains(_searchController.text.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterGarages);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Liste des garages filtrés',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 12,
            // fontWeight: FontWeight.bold,
          ),
        ),
        // iconTheme: const IconThemeData(color: Colors.black),
        // leading: IconButton(
        //   icon: const Icon(Icons.close),
        //   onPressed: () {
        //     Navigator.of(context).pop();
        //   },
        // ),
        // backgroundColor: Colors.blueAccent,
        // actions: [
        //   IconButton(
        //     icon: Icon(Icons.trip_origin),
        //     onPressed: () {
        //       // Action pour les notifications
        //     },
        //   ),
        // ],
      ),
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 15, top: 15, right: 10, bottom: 10),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          labelText: 'Rechercher un garage',
                          prefixIcon: Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Contenu principal
              Expanded(
                child: FutureBuilder<List<Garage>>(
                  future: futureGarages,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text("Erreur de chargement : ${snapshot.error}"),
                      );
                    } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                      // Liste des garages
                      final garages = snapshot.data!;
                      return ListView.builder(
                        itemCount: filteredGarages.length,
                        itemBuilder: (context, index) {
                          final garage = filteredGarages[index];

                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation,
                                          secondaryAnimation) =>
                                      GarageDetailScreen(garage: garage),
                                  transitionsBuilder: (context, animation,
                                      secondaryAnimation, child) {
                                    var fadeAnimation =
                                        Tween(begin: 0.0, end: 1.0)
                                            .animate(animation);
                                    var slideAnimation = Tween(
                                            begin: const Offset(1.0, 0.0),
                                            end: Offset.zero)
                                        .chain(
                                            CurveTween(curve: Curves.easeInOut))
                                        .animate(animation);

                                    return FadeTransition(
                                      opacity: fadeAnimation,
                                      child: SlideTransition(
                                          position: slideAnimation,
                                          child: child),
                                    );
                                  },
                                ),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.grey,
                                    spreadRadius: 4,
                                    blurRadius: 6,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Image du garage
                                      Stack(
                                        children: [
                                          Container(
                                            height: 200,
                                            width: double.infinity,
                                            child: garage.images.isNotEmpty
                                                ? Image.network(
                                                    garage.images[0].url,
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context,
                                                        error, stackTrace) {
                                                      return _buildGarageSkeleton();
                                                    },
                                                  )
                                                : _buildGarageSkeleton(),
                                          ),
                                          // Bouton favori
                                          Positioned(
                                            top: 5,
                                            right: -15,
                                            child: MaterialButton(
                                              color: Colors.white,
                                              shape: const CircleBorder(),
                                              onPressed: () {
                                                // Ajoutez votre logique pour le bouton favori ici
                                              },
                                              child: const Icon(
                                                Icons.favorite_outline_rounded,
                                                color: Colors.green,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 15),

                                      // Nom et icône de localisation
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            garage.name ?? "",
                                            style: GoogleFonts.nunito(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            garage?.distance != null
                                                ? "${garage!.distance!.toStringAsFixed(2)} km"
                                                : "0.00 km",
                                            style: GoogleFonts.nunito(
                                              fontSize: 12,
                                              // fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "${garage.totalTarif?.toStringAsFixed(2) ?? ""} €",
                                            style: GoogleFonts.nunito(
                                              fontSize: 12,
                                              // fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          if (garage.latitude != null &&
                                              garage.longitude != null &&
                                              garage.latitude != 0.0 &&
                                              garage.longitude != 0.0)
                                            GestureDetector(
                                              onTap: () {
                                                showDialog(
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) {
                                                    return StaticMapDialog(
                                                      title: 'Localisation',
                                                      message:
                                                          'Voici une carte statique de l\'emplacement.',
                                                      latitude:
                                                          garage.latitude!,
                                                      longitude:
                                                          garage.longitude!,
                                                    );
                                                  },
                                                );
                                              },
                                              child: const Icon(
                                                Icons.place,
                                                size: 24.0,
                                                color: Colors.red,
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 16),

                                      // Adresse et téléphone
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              garage.address ?? "",
                                              style: GoogleFonts.nunito(
                                                fontSize: 14,
                                                color: Colors.grey[700],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Row(
                                            children: [
                                              const Icon(Icons.phone,
                                                  color: Colors.green,
                                                  size: 14),
                                              Text(
                                                garage.phone ??
                                                    "Aucun Téléphone",
                                                style: GoogleFonts.nunito(
                                                  fontSize: 14,
                                                  color: Colors.grey[500],
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),

                                      // Évaluation
                                      Row(
                                        children: List.generate(
                                          5,
                                          (index) => const Icon(
                                            Icons.star,
                                            size: 15,
                                            color: Color.fromARGB(
                                                255, 235, 133, 38),
                                          ),
                                        )..add(
                                            const SizedBox(width: 20),
                                          ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    } else {
                      return const Center(
                        child: Text("Aucun garage disponible."),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildGarageSkeleton() {
  return Container(
    height: 200,
    width: double.infinity,
    color: Colors.grey[300], // Couleur grise pour simuler le skeleton
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.store, // Icône de garage par défaut
          color: Colors.grey[600],
          size: 60,
        ),
        const SizedBox(height: 10),
        Text(
          'Aucune image disponible', // Texte par défaut
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    ),
  );
}
