import 'package:automoto/models/filter_item.dart';
import 'package:flutter/material.dart';

class FilterState {
  // État des filtres
  bool isAlarmSelected = false;
  bool isAntiDemarrageSelected = false;

  // Contrôleurs
  ScrollController scrollController = ScrollController();

  // Valeurs des filtres
  RangeValues priceRange = const RangeValues(1000, 10000);

  // Visibilité des sections
  bool isSectionVisible = true;
  bool isConsommationSectionVisible = true;
  bool isYearSectionVisible = true;
  bool isMileageSectionVisible = true;
  bool isVisiblePrix = true;
  bool togglePowerVisibility = true;
  bool isPowerSectionVisible = true;
  bool isVisibleEquipement = true;
  bool isTechSectionVisible = true;

  // Valeurs sélectionnées
  String? selectedModel;
  String? selectedBrand;
  String? selectedLocation;
  String? selectedPayment;
  int selectedEuroValue = 1; // Euro 1 par défaut
  String? selectedColor;
  String? selectedVignette;

  // Listes pour les filtres sélectionnés
  List<String> selectedExteriorColors = [];
  List<String> selectedInteriorColors = [];
  List<String> selectedGarniture = [];
  List<String> selectedEmissionc02 = [];
  List<String> selectedCritairs = [];

  List<String> selectedType_vehicule = [];
  List<String> selectedBoitedeVitesse = [];
  List<String> selectedtypecarburant = [];
  List<String> selectedAnnee = [];
  List<String> selectedModele = [];
  List<String> selectedMarque = [];
  List<String> selectedKilometrage = [];

  bool? isFiltreParticules;
  bool? isCatalyseur;

  // Autres données
  // List<String> items = [];
  final List<FilterItem> items = [];
  final List<String> models = ['SUV', 'Berline', 'Moto'];
  final List<String> brands = ['Toyota', 'BMW', 'Harley-Davidson'];
  final List<String> locations = ['Paris', 'Lyon', 'Marseille'];
  final List<String> payments = ['Espèces', 'Carte', 'Virement'];

  // Données des annonces
  late int totalResults = 54;
  bool isLoading = true;
  int countAnnonce = 0;

  // Références à des objets externes
  late dynamic annonceRepository;
  late Future<dynamic> annoncesResponse;
  int count_annonce = 0;
}
