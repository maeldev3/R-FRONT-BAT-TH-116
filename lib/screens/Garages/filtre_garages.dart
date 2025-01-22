import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
import 'package:automoto/models/City.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/model_marque.dart';
import 'package:automoto/repositories/brand_repository.dart';
import 'package:automoto/repositories/model_repository.dart';
import 'package:automoto/screens/Garages/brand_model_selection_screen.dart';
import 'package:automoto/screens/Garages/list_filtre_garage_screen.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/themes/code_couleur.dart';
import 'package:automoto/widgets/Garages/filter/filter_brand_vehicle.dart';
import 'package:automoto/widgets/Garages/filter/filter_type_vehicule.dart';
import 'package:automoto/widgets/Garages/filter/localisation_city.dart';
import 'package:automoto/widgets/Garages/filter/prestation_service.dart';
import 'package:automoto/widgets/data/liste_type_vechicule.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart';

class GarageFiltreListScreen extends StatefulWidget {
  @override
  _GarageFiltreListScreenState createState() => _GarageFiltreListScreenState();
}

class _GarageFiltreListScreenState extends State<GarageFiltreListScreen> {
  String selectedCountry = 'France';
  String location = '';
  int selectedRadius = 50;
  String? selectedVille;
  String? selectedSpeciality;
  String? selectedRegion;
  String? selectedDepartment;
  TextEditingController searchController = TextEditingController();
  int countprestationservice = 0;
  String selectedSpecialite = '';

  final _brandRepository = BrandRepository();
  final _modelbrandRepository = ModelBrandRepository();

  List<int> selectedVehicleIds = [];
  List<int> brandIds = [];
  List<int> modelIds = [];

  List<BrandVehicle> _brandVehiclesList = [];
  List<BrandVehicle> _selectedBrandVehicles = [];
  List<ModelBrand> _modeleVehiclesList = [];
  List<ModelBrand> _selectedModeleVehicles = [];

  bool isLoading = false;

  late Future<List<Garage>> futureGarages;
  List<Garage> garages = [];
  List<int> selectedMotifIndices = [];
  List<int> selectedServicesId = [];
  List<String> selectedServicesName = [];
  bool isSectionVisible = true;
  bool isVisibleEquipement = true;
  double lat = 0.0;
  double long = 0.0;
  int distance = 400000;

  final List<int> radiusOptions = [50, 100, 150, 200, 400, 1000, 50000];

  final List<City> villes = [
    City(nom: 'Paris', latitude: 48.8566, longitude: 2.3522),
    City(nom: 'Marseille', latitude: 43.2965, longitude: 5.3698),
    City(nom: 'Lyon', latitude: 45.7640, longitude: 4.8357),
    City(nom: 'Toulouse', latitude: 43.6047, longitude: 1.4442),
    City(nom: 'Montpellier', latitude: 43.6117, longitude: 3.8767),
    City(nom: 'Nantes', latitude: 47.2184, longitude: -1.5536),
    City(nom: 'Nice', latitude: 43.7102, longitude: 7.2620),
    City(nom: 'Rennes', latitude: 48.1173, longitude: -1.6778),
    City(nom: 'Bordeaux', latitude: 44.8378, longitude: -0.5792),
    City(nom: 'Reims', latitude: 49.2583, longitude: 4.0317),
  ];

  final List<String> listeSpecialite = ['Voiture', 'Motos', 'Auto et moto'];

  void resetFilters() {
    setState(() {
      selectedVehicleIds.clear();
      brandIds.clear();
      modelIds.clear();
      modelIds.clear();
      selectedMotifIndices.clear();
      selectedServicesId.clear();
      selectedSpecialite = '';
      selectedVille = null;
      selectedRadius = 50;
      location = '';
      lat = 0.0;
      long = 0.0;
      distance = 400000;
      countprestationservice = 0; // Réinitialiser le compteur à 0
      // selectedRadius = 0;
    });
  }

  @override
  void initState() {
    super.initState();
    // futureGarages = GaragesService().fetchAllGarages();
    // futureGarages.then((data) {
    //   setState(() {
    //     garages = data;
    //   });
    // }).catchError((error) {
    //   debugPrint('Erreur lors de la récupération des garages : $error');
    // });
    resetFilters();
    fetchBrands();
    fetchModelsBySelectedBrands;
  }

  void handleSelectedData(List<int> selectedMotifIndices,
      List<int> selectedServicesId, List<String> selectedServicesName) {
    setState(() {
      print("object:$selectedServicesName");
      countprestationservice = selectedServicesId.length;
    });
  }

  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<BrandVehicle> fetchedBrand =
          await _brandRepository.fetchAllBrandVehicle();
      setState(() {
        _brandVehiclesList = fetchedBrand;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des marques : $error'),
        ),
      );
    }
  }

  void fetchModelsBySelectedBrands() async {
    setState(() {
      isLoading = true;
    });

    try {
      List<int> selectedBrandIds =
          _selectedBrandVehicles.map((brand) => brand.id!).toList();

      List<ModelBrand> fetchedModels =
          await _modelbrandRepository.fetchModelsByBrandId(selectedBrandIds);

      setState(() {
        _modeleVehiclesList = fetchedModels;
        isLoading = false;
      });

      // Afficher les modèles récupérés groupés par marque
      Map<int, List<String>> modelsByBrand = {};
      for (var brandId in selectedBrandIds) {
        modelsByBrand[brandId] = fetchedModels
            .where((model) => model.brandId == brandId)
            .map((m) => m.name ?? "Nom inconnu")
            .toList();
      }

      modelsByBrand.forEach((brandId, models) {
        print(
            "Marque ID $brandId : ${models.isNotEmpty ? models : "Aucun modèle trouvé"}");
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Erreur lors du chargement des modèles : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget buildSelectedFiltersChips() {
      List<Widget> chips = [];

      // Ajout des marques sélectionnées
      if (_selectedBrandVehicles.isNotEmpty) {
        chips.addAll(_selectedBrandVehicles.map((brand) {
          return Chip(
            label: Text("Marque: ${brand.name}"),
            onDeleted: () {
              setState(() {
                _selectedBrandVehicles.remove(brand);
              });
            },
          );
        }).toList());
      }

      // Ajout des modèles sélectionnés
      if (_selectedModeleVehicles.isNotEmpty) {
        chips.addAll(_selectedModeleVehicles.map((model) {
          print("MODEL:$model");
          return Chip(
            label: Text("Modèle: ${model.name}"),
            onDeleted: () {
              setState(() {
                _selectedModeleVehicles.remove(model);
              });
            },
          );
        }).toList());
      }

      // Ajout des prestations sélectionnées
      // if (selectedServicesId.isNotEmpty) {
      //   chips.addAll(selectedServicesId.map((serviceId) {
      //     print("IDDDDD: $serviceId");
      //     return Chip(
      //       label: Text("Prestation ID: $serviceId"),
      //       onDeleted: () {
      //         setState(() {
      //           selectedServicesId.remove(serviceId);
      //         });
      //       },
      //     );
      //   }).toList());
      // }

      // Ajout des prestations sélectionnées
      if (selectedServicesName.isNotEmpty) {
        chips.addAll(selectedServicesName.map((serviceName) {
          return Chip(
            label: Text("Prestation: $serviceName"),
            onDeleted: () {
              setState(() {
                selectedServicesName.remove(serviceName);
              });
            },
          );
        }).toList());
      }

      // Ajout de la spécialité sélectionnée
      if (selectedSpecialite.isNotEmpty) {
        chips.add(
          Chip(
            label: Text("Spécialité: $selectedSpecialite"),
            onDeleted: () {
              setState(() {
                selectedSpecialite = '';
              });
            },
          ),
        );
      }

      // Ajout de la ville sélectionnée
      if (selectedVille != null && selectedVille!.isNotEmpty) {
        chips.add(
          Chip(
            label: Text("Ville: $selectedVille"),
            onDeleted: () {
              setState(() {
                selectedVille = null;
              });
            },
          ),
        );
      }

      // Ajout du rayon sélectionné
      if (selectedRadius != null) {
        chips.add(
          Chip(
            label: Text("Rayon: ${selectedRadius} km"),
            onDeleted: () {
              setState(() {
                selectedRadius = 50; // Réinitialise à la valeur par défaut
              });
            },
          ),
        );
      }

      // Ajout des types de véhicules sélectionnés
      List<String> selectedVehicleNames = listeTypesVechicules
          .where((vehicule) => selectedVehicleIds.contains(vehicule["id"]))
          .map((vehicule) => vehicule["name"] as String)
          .toList();

      if (selectedVehicleNames.isNotEmpty) {
        chips.addAll(selectedVehicleNames.map((vehicleName) {
          return Chip(
            label: Text("Type: $vehicleName"),
            onDeleted: () {
              setState(() {
                selectedVehicleIds.removeWhere((id) =>
                    listeTypesVechicules
                        .firstWhere((v) => v["name"] == vehicleName)["id"] ==
                    id);
              });
            },
          );
        }).toList());
      }

      return Wrap(
        spacing: 8.0,
        runSpacing: 4.0,
        children: chips,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chercher'),
        leading: IconButton(
          icon: Icon(Icons.close), // Close icon
          onPressed: () {
            Navigator.pop(
                context); // Ferme l'écran actuel et revient à l'écran précédent
          },
        ),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.refresh), // Reset filter icon
            onPressed: () {
              resetFilters();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
            color: Colors.white, // Couleur de fond pour différencier
            child: SingleChildScrollView(
              scrollDirection:
                  Axis.horizontal, // Défilement horizontal des chips
              child: buildSelectedFiltersChips(),
            ),
          ),
          const Divider(height: 1), // Séparateur visuel
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SingleChildScrollView(
                    //   scrollDirection: Axis.horizontal,
                    //   child: buildSelectedFiltersChips(),
                    // ),

                    Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      elevation: 2,
                      margin: EdgeInsets.symmetric(vertical: 8.0),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.directions_car,
                                  color: Colors.black,
                                ),
                                SizedBox(
                                  width: 8.0,
                                ),
                                Text(
                                  "Marque & Modèle",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13.0),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            _selectedBrandVehicles.isEmpty
                                ? Text("Aucune marque ou modèle sélectionné",
                                    style: TextStyle(color: Colors.grey))
                                : Container(
                                    height:
                                        200, // Limite la hauteur et active le scroll
                                    child: SingleChildScrollView(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children:
                                            _selectedBrandVehicles.map((brand) {
                                          List<ModelBrand> modelsForBrand =
                                              _selectedModeleVehicles
                                                  .where((model) =>
                                                      model.brandId == brand.id)
                                                  .toList();
                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text("Marque : ${brand.name}",
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 14)),
                                                  IconButton(
                                                    icon: Icon(Icons.close,
                                                        color: Colors.red),
                                                    onPressed: () {
                                                      setState(() {
                                                        _selectedBrandVehicles
                                                            .remove(brand);
                                                        _selectedModeleVehicles
                                                            .removeWhere((model) =>
                                                                model.brandId ==
                                                                brand.id);
                                                        brandIds
                                                            .remove(brand.id);
                                                        modelIds.removeWhere(
                                                            (id) => modelsForBrand
                                                                .any((m) =>
                                                                    int.parse(m
                                                                        .id!) ==
                                                                    id));
                                                      });
                                                    },
                                                  )
                                                ],
                                              ),
                                              if (modelsForBrand.isNotEmpty)
                                                Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 16.0),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: modelsForBrand
                                                        .map((model) {
                                                      return Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                              "- ${model.name ?? "Modèle inconnu"}"),
                                                          IconButton(
                                                            icon: Icon(
                                                                Icons.close,
                                                                color: Colors
                                                                    .grey),
                                                            onPressed: () {
                                                              setState(() {
                                                                _selectedModeleVehicles
                                                                    .remove(
                                                                        model);
                                                                modelIds.remove(
                                                                    int.parse(model
                                                                        .id!));

                                                                // Vérifier si la marque doit être supprimée
                                                                if (!_selectedModeleVehicles
                                                                    .any((m) =>
                                                                        m.brandId ==
                                                                        brand
                                                                            .id)) {
                                                                  _selectedBrandVehicles
                                                                      .remove(
                                                                          brand);
                                                                  brandIds.remove(
                                                                      brand.id);
                                                                }
                                                              });
                                                            },
                                                          )
                                                        ],
                                                      );
                                                    }).toList(),
                                                  ),
                                                ),
                                              SizedBox(height: 8),
                                            ],
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ),
                            SizedBox(
                              height: 20,
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        BrandModelSelectionScreen(
                                      brandVehiclesList: _brandVehiclesList,
                                      onSelectBrand:
                                          (selectedBrand, selectedModels) {
                                        setState(() {
                                          if (!_selectedBrandVehicles.any(
                                              (brand) =>
                                                  brand.id ==
                                                  selectedBrand.id)) {
                                            _selectedBrandVehicles
                                                .add(selectedBrand);
                                            brandIds.add(selectedBrand.id!);
                                          }

                                          // Ajout des modèles sans supprimer les anciens
                                          for (var model in selectedModels) {
                                            if (!_selectedModeleVehicles
                                                .any((m) => m.id == model.id)) {
                                              _selectedModeleVehicles
                                                  .add(model);
                                            }
                                          }

                                          // Mise à jour des modelIds
                                          for (var model in selectedModels) {
                                            if (!modelIds.contains(
                                                int.parse(model.id!))) {
                                              modelIds
                                                  .add(int.parse(model.id!));
                                            }
                                          }
                                        });
                                      },
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 15),
                                  textStyle: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15))),
                              child: Text("Seléctionnez marques et modèles"),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    PrestationService(
                      selectedMotifIndices: selectedMotifIndices,
                      selectedServicesId: selectedServicesId,
                      selectedServicesName: selectedServicesName,
                      onDataSelected: handleSelectedData,
                      specialiteOptions: listeSpecialite,
                      onspecialiteOptionsChanged: (value) {
                        setState(() {
                          selectedSpecialite = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    LocalisationCity(
                      selectedCountry: selectedCountry,
                      location: location,
                      villes: villes,
                      radiusOptions: radiusOptions,
                      onCountryChanged: (value) {
                        setState(() {
                          selectedCountry = value;
                        });
                      },
                      onLocationChanged: (value) {
                        setState(() {
                          location = value;
                        });
                      },
                      onVilleChanged: (latitude, longitude) {
                        setState(() {
                          lat = latitude;
                          long = longitude;
                          selectedVille = villes
                              .firstWhere((city) =>
                                  city.latitude == latitude &&
                                  city.longitude == longitude)
                              .nom;
                          print(
                              "Ville sélectionnée (onVilleChanged): $selectedVille");
                          // Utilisez la latitude et la longitude comme nécessaire
                          // print('Latitude: $latitude, Longitude: $longitude');
                          // Vous pouvez stocker ces valeurs dans des variables d'état si nécessaire
                        });
                      },
                      onRadiusChanged: (value) {
                        setState(() {
                          selectedRadius = value;
                          distance = selectedRadius;
                          print('selectedRadius: $selectedRadius');
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    buildFilter(
                      title: 'Type de Vehicule',
                      icon: Icons.directions_car, // Icône correspondant
                      isSectionVisible: isSectionVisible,
                      toggleVisibility: () {
                        setState(() {
                          isVisibleEquipement = !isVisibleEquipement;
                        });
                      },
                      toggleText: isSectionVisible ? "" : "",
                      content: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Affichage dynamique des cases à cocher avec checkbox à droite
                          ...listeTypesVechicules.take(3).map((equipment) {
                            return CheckboxListTile(
                              value: equipment["isSelected"],
                              onChanged: (bool? value) {
                                setState(() {
                                  // Mettre à jour la sélection
                                  equipment["isSelected"] = value ?? false;

                                  if (equipment["isSelected"]) {
                                    // Ajouter l'ID au tableau s'il est sélectionné
                                    if (!selectedVehicleIds
                                        .contains(equipment["id"])) {
                                      selectedVehicleIds.add(equipment["id"]);
                                    }
                                  } else {
                                    // Retirer l'ID du tableau s'il est désélectionné
                                    selectedVehicleIds.remove(equipment["id"]);
                                  }

                                  // Debug: Afficher la liste des IDs sélectionnés
                                  print(
                                      "IDs sélectionnés : $selectedVehicleIds");
                                });
                              },
                              title: Text(equipment["name"]),
                              controlAffinity: ListTileControlAffinity
                                  .trailing, // Checkbox à droite
                              activeColor: Colors.blue,
                              dense: true,
                            );
                          }).toList(),

                          ElevatedButton(
                            onPressed: showAllEquipmentDialog,
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              // backgroundColor: Colors
                              //     .blue, // Button background color (optional)
                            ),
                            child: Text(
                              "Afficher Tout",
                              style: TextStyle(
                                color: Colors.blue, // Text color set to blue
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        height: 45.0,
        width: 350.0,
        child: FloatingActionButton.extended(
          onPressed: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    Material(
                        child: ListFiltreGarageScreen(
                            filters: {'speciality': selectedSpecialite},
                            filterMotif: selectedMotifIndices,
                            filterServiceIds: selectedServicesId,
                            selectedVehicleIds: selectedVehicleIds,
                            brandIds: brandIds,
                            modelIds: modelIds,
                            lat: lat!,
                            long: long!,
                            distance: distance!)),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                  const begin = Offset(1.0, 0.0);
                  const end = Offset.zero;
                  final tween = Tween(begin: begin, end: end);
                  final offsetAnimation = animation.drive(tween);

                  return SlideTransition(
                    position: offsetAnimation,
                    child: child,
                  );
                },
              ),
            );
          },
          // label: Text(
          //   " Valider cette prestation ${countprestationservice}",
          //   style: const TextStyle(
          //     fontWeight: FontWeight.bold,
          //     fontSize: 16,
          //   ),
          // ),
          label: Text(
            // "Valider cette prestation"
            "Services: $countprestationservice  ${selectedRadius} km Type: ${selectedVehicleIds.length} ",
            // "Ville: ${selectedVille ?? 'Non sélectionnée'}\n"
            // "Rayon: ${selectedRadius} km\n"
            // "Véhicules: ${selectedVehicleIds.length}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              height: 1.4, // Adds spacing for multiple lines
            ),
            textAlign: TextAlign.center, // Center the text
            overflow: TextOverflow.ellipsis, // Truncate with '...'
            maxLines: 3, // Limit the number of lines
          ),

          icon: const Icon(Icons.handyman, size: 24),
          backgroundColor: CodeCouleur.lightTheme.primaryColor,
          foregroundColor: Colors.white,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  void showAllEquipmentDialog() {
    // Initialiser les cases à cocher en fonction des équipements sélectionnés.
    for (var equipment in listeTypesVechicules) {
      equipment["isSelected"] = selectedVehicleIds.contains(equipment["id"]);
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // Coins arrondis
          ),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(16.0), // Padding général
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // En-tête avec un titre et une icône de fermeture
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Liste des types véhicules",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                SizedBox(height: 10),

                // Liste des équipements avec des cases à cocher
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: listeTypesVechicules.length,
                    itemBuilder: (context, index) {
                      var equipment = listeTypesVechicules[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: CheckboxListTile(
                          value: equipment["isSelected"],
                          onChanged: (bool? value) {
                            setState(() {
                              equipment["isSelected"] = value ?? false;

                              if (equipment["isSelected"]) {
                                // Ajouter l'ID si sélectionné
                                if (!selectedVehicleIds
                                    .contains(equipment["id"])) {
                                  selectedVehicleIds.add(equipment["id"]);
                                }
                              } else {
                                // Retirer l'ID si désélectionné
                                selectedVehicleIds.remove(equipment["id"]);
                              }

                              // Débogage : Afficher les IDs sélectionnés
                              print("IDs sélectionnés : $selectedVehicleIds");
                            });
                          },
                          title: Text(
                            equipment["name"],
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                          controlAffinity: ListTileControlAffinity.trailing,
                          activeColor: Colors.blue,
                          dense: false,
                        ),
                      );
                    },
                  ),
                ),

                // Boutons d'action
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        textStyle: TextStyle(fontSize: 16),
                      ),
                      child: Text("Annuler"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        textStyle: TextStyle(fontSize: 16),
                      ),
                      child: Text("Fermer"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
