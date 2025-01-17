import 'dart:io';
import 'package:automoto/api/api_localisation.dart';
import 'package:automoto/main.dart';
import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
import 'package:automoto/models/address.dart';
import 'package:automoto/models/brand.dart';
import 'package:automoto/models/commune.dart';
import 'package:automoto/models/departement.dart';
import 'package:automoto/models/feature.dart';
import 'package:automoto/models/fueaturemada.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/models/model_marque.dart';
import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/models/pays/pays_model.dart';
import 'package:automoto/models/region.dart';
import 'package:automoto/models/typevehicule.dart';
import 'package:automoto/repositories/brand_repository.dart';
import 'package:automoto/repositories/garages_repository.dart';
import 'package:automoto/repositories/localisation_repository.dart';
import 'package:automoto/repositories/model_repository.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/services/Motifs/motifs_service.dart';
import 'package:automoto/services/Pays/pays_service.dart';
import 'package:automoto/services/Vehicule/vehicule_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart'; // Import pour formater la date
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../widgets/region/region.dart';
import 'dart:convert';

class AddGarageScreen extends StatefulWidget {
  @override
  _AddGaragePageState createState() => _AddGaragePageState();
}

class _AddGaragePageState extends State<AddGarageScreen> {
  final _formKey = GlobalKey<FormState>();
  final GaragesService _garageService = GaragesService();
  final VehiculeService vehiculeService = VehiculeService();
  final _garageRepository = GaragesRepository();
  final ImagePicker _picker = ImagePicker();
  final CountriesService _countriesService = CountriesService();
  List<File> _selectedImages = [];
  bool isLoading = false;
  Map<String, dynamic>? features;

  bool isRegionsLoading = true;
  bool isDepartementLoading = true;
  bool isCommunesLoading = true;
  bool isAddressLoading = true;
  Pays? _selectedPays;
  Region? _selectedRegions;
  Departement? _selectedDepartement;
  List<String>? dataFeatures;
  List<String>? dataFeaturesmapMada = [];

  List<Feature> featuresList = [];
  Map<String, dynamic>? globalResponseData;

  Commune? _selectedCommune;
  Address? _selectedAddress;
  List<Region> listregions = [];

  List<Departement> listdepartement = [];
  List<Commune> listcommune = [];
  List<Address> listaddress = [];

  String? selectedRegion = "ANALAMANGA"; // Exemple de valeur initiale

  String? selectedDistrict;
  String? selectedCommune;
  String? selectedFokontany;
  final _localisationRepository = LocalisationRepository();

  Map<String, dynamic> selectedRegionData = {};
  Map<String, dynamic> selectedDistrictData = {};
  List<Map<String, dynamic>> selectedCommuneData = [];

  // Les contrôleurs pour capturer les données des champs
  final TextEditingController _garageNameController = TextEditingController();
  final TextEditingController _siretController = TextEditingController();
  final TextEditingController _sirenController = TextEditingController();
  final TextEditingController _nifController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _statController = TextEditingController();
  final TextEditingController _codePostalController = TextEditingController();

  final TextEditingController _paysController = TextEditingController();
  final TextEditingController _villeController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _languageController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _openingHoursController = TextEditingController();
  final TextEditingController _closeHoursController = TextEditingController();
  final TextEditingController _certificationController =
      TextEditingController();
  final TextEditingController _insuranceController =
      TextEditingController(); // Corrected insurance spelling
  final TextEditingController _technicianController = TextEditingController();
  final TextEditingController _responsibleNameController =
      TextEditingController();
  final TextEditingController _specialityController = TextEditingController();
  final TextEditingController _establishmentDateController =
      TextEditingController();
  final ApiLocalisation apiLocalisation = ApiLocalisation();
  final _brandRepository = BrandRepository();
  final _modelbrandRepository = ModelBrandRepository();
  final MotifsService _motifsService = MotifsService();

  List<Pays> _paysList = [
    Pays(name: 'France', flag: 'https://flagcdn.com/fr.svg'),
    // Pays(name: 'USA', flag: 'https://flagcdn.com/us.svg'),
    Pays(name: 'Madagascar', flag: 'https://flagcdn.com/mg.svg'),
  ];

  List<TypeVehicule> _typesVehiclesList = [];
  List<BrandVehicle> _brandVehiclesList = [];
  List<ModelBrand> _modeleVehiclesList = [];
  List<Motifs> _motifsList = [];

  String? _selectedLanguages;
  String? _selectedSpeciality;

  List<TypeVehicule> _selectedTypeVehicles = [];
  List<Motifs> _selectedMotifs = [];
  List<BrandVehicle> _selectedBrandVehicles = [];
  List<ModelBrand> _selectedModeleVehicles = [];

  final List<String> _languages = [
    'Français',
    'Anglais',
    'Espagnol',
    'Malgache'
  ];

  final List<String> _speciality = ['Voitures', 'Motos', 'Auto et Moto'];

  @override
  void initState() {
    super.initState();
    _requestPermissions();
    _loadRegions();
    loadCommuneFkt("Fandriana", "Amoron'i Mania");
    _loadTypesVehicles();
    _loadMotifs();
    fetchBrands();
    fetchModelsBySelectedBrands();
  }

  Future<void> _loadTypesVehicles() async {
    try {
      List<TypeVehicule> types = await vehiculeService.fetchAllTypesVehicles();

      setState(() {
        _typesVehiclesList = types;
      });
    } catch (e) {
      print("ERRORA: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur de chargement des types de véhicules: $e'),
        ),
      );
    }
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

  Future<void> _loadMotifs() async {
    try {
      List<Motifs> motifs = await _motifsService.fetchAllMotifs();
      setState(() {
        _motifsList = motifs;
      });
    } catch (e) {
      Fluttertoast.showToast(
          msg: 'Erreur lors de la récupération des Motifs: $e',
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM);
    }
  }

  void _handleSelectedModels(List<int> modelIds) {
    // Exemple : vous pouvez enregistrer les IDs, les envoyer à une API, etc.
    print("Traitement des IDs des modèles : $modelIds");

    // Si vous avez besoin d'utiliser ces IDs pour autre chose, ajoutez la logique ici
  }
  // void fetchModelsBySelectedBrands() async {
  //   setState(() {
  //     isLoading = true;
  //   });

  //   try {
  //     List<int> selectedBrandIds =
  //         _selectedBrandVehicles.map((brand) => brand.id!).toList();

  //     List<ModelBrand> fetchedModels =
  //         await _modelbrandRepository.fetchModelsByBrandId(selectedBrandIds);

  //     setState(() {
  //       _modeleVehiclesList = fetchedModels;
  //       isLoading = false;
  //     });
  //   } catch (error) {
  //     setState(() {
  //       isLoading = false;
  //     });
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('Erreur lors du chargement des modèles : $error'),
  //       ),
  //     );
  //   }
  // }

  // void fetchModelsBySelectedBrands() async {
  //   setState(() {
  //     isLoading = true;
  //   });

  //   try {
  //     List<int> selectedBrandIds =
  //         _selectedBrandVehicles.map((brand) => brand.id!).toList();

  //     print("Marques sélectionnées : $selectedBrandIds");
  //     List<ModelBrand> fetchedModels =
  //         await _modelbrandRepository.fetchModelsByBrandId(selectedBrandIds);

  //     final a = selectedBrandIds.map((m) => m);
  //     print("Marques : $a");

  //     setState(() {
  //       _modeleVehiclesList = fetchedModels;
  //       isLoading = false;
  //     });

  //     print(
  //         "Modèles récupérés : ${_modeleVehiclesList.map((m) => m.name).toList()}");
  //   } catch (error) {
  //     setState(() {
  //       isLoading = false;
  //     });
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('Erreur lors du chargement des modèles : $error'),
  //       ),
  //     );
  //   }
  // }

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

  Map<String, List<ModelBrand>> _groupModelsByBrand() {
    Map<String, List<ModelBrand>> groupedModels = {};

    for (var model in _modeleVehiclesList) {
      // Trouver la marque correspondante à partir de son ID
      var brand = _selectedBrandVehicles.firstWhere(
        (b) => b.id == model.brandId,
        orElse: () => BrandVehicle(id: model.brandId, name: "Marque inconnue"),
      );

      String brandName = brand.name ?? "Marque inconnue";

      if (!groupedModels.containsKey(brandName)) {
        groupedModels[brandName] = [];
      }
      groupedModels[brandName]!.add(model);
    }

    return groupedModels;
  }

  Future<void> loadCommuneFkt(String fkt, String commune) async {
    final quartierfonkontany =
        await apiLocalisation.fetchComuneQuartier(fkt, commune);

    List<String>? tmpdata = quartierfonkontany.body.split(',');

    dataFeaturesmapMada = tmpdata;

    // final jsonData = json.decode(quartierfonkontany.body);
    // print('jsonData $jsonData');
    // FuaturemapMada test = FuaturemapMada.fromJson(jsonData);
    // print('test $test');
  }

  void _loadRegions() async {
    setState(() {
      isRegionsLoading = true; // Start loading brands
    });

    try {
      List<Region> fetchedRegions =
          await _localisationRepository.fetchRegions();
      if (mounted) {
        setState(() {
          listregions = fetchedRegions;
          isRegionsLoading = false; // End loading brands
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          isRegionsLoading = false; // End loading in case of error
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading _loadRegions: $error')),
      );
    }
  }

  void fetchDepartments(String item) async {
    setState(() {
      isDepartementLoading = true; // Start loading brands
    });

    try {
      List<Departement> fetchedDepartement =
          await _localisationRepository.fetchDepartments(item);
      if (mounted) {
        setState(() {
          listdepartement = fetchedDepartement;
          isDepartementLoading = false; // End loading brands
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          isDepartementLoading = false; // End loading in case of error
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading fetchDepartments: $error')),
      );
    }
  }

  void fetchCommune(String item) async {
    // print('item $item');
    setState(() {
      isCommunesLoading = true;
    });

    try {
      List<Commune> fetchedCommunes =
          await _localisationRepository.fetchCommunes(item);

      if (mounted) {
        setState(() {
          listcommune = fetchedCommunes;
          // print('listcommune $listcommune');
          isCommunesLoading = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          isCommunesLoading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading communue: $error')),
      );
    }
  }

  void fetchAddressDetails(String address, List<String> codesPostaux) async {
    setState(() {
      isAddressLoading = true;
    });

    try {
      // Appel de la méthode asynchrone
      Map<String, dynamic> response = await _localisationRepository
          .fetchAddressDetails(address, codesPostaux);

      // Récupération des données
      List<Address> addresses = response['addressDetails'];
      Map<String, dynamic> additionalData = response['data'];
      var globalResponseData = {};

      if (mounted) {
        setState(() {
          listaddress = addresses;
          isAddressLoading = false;
          features = additionalData;

          if (features != null && features!['features'] is List) {
            List<dynamic> featureList = features!['features'];

            List<String> jsonStringList = featureList.map((item) {
              if (item != null && item is Map<String, dynamic>) {
                Feature feature = Feature.fromJson(item);
                return feature.toCustomJson();
              } else {
                return '{}'; // ou autre valeur par défaut
              }
            }).toList();

            dataFeatures = jsonStringList;
            print('JSON Stringified dataFeatures: $dataFeatures');
            // print('JSON encode features: ${jsonEncode(jsonStringList)}');
          }
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          isAddressLoading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading fetchAddressDetails: $error')),
      );
    }
  }

  Future<void> _requestPermissions() async {
    if (kIsWeb) {
      // Pas besoin de demander des permissions sur le Web
      print("Permissions not required for the Web platform.");
    } else {
      // Vérifier et demander des permissions pour Android/iOS
      final cameraStatus = await Permission.camera.status;
      final storageStatus = await Permission.storage.status;

      if (!cameraStatus.isGranted) {
        await Permission.camera.request();
      }

      if (!storageStatus.isGranted) {
        await Permission.storage.request();
      }
    }
  }

  // Fonction pour sélectionner une image depuis la galerie
  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImages.add(File(pickedFile.path));
      });
    }
  }

  Future<void> _captureImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _selectedImages.add(File(pickedFile.path));
      });
    }
  }

  // Fonction pour afficher le sélecteur de date
  Future<void> _selectDate(
      BuildContext context, TextEditingController controller) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      final formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      controller.text = formattedDate;
    }
  }

  Future<void> _selectTime(
      BuildContext context, TextEditingController controller) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      final now = DateTime.now();
      final formattedTime = DateFormat('HH:mm').format(DateTime(
          now.year, now.month, now.day, pickedTime.hour, pickedTime.minute));
      controller.text = formattedTime;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajouter un Garage'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _garageNameController,
                      label: 'Nom du Garage',
                    ),
                  ),
                  const SizedBox(width: 10), // Espacement entre les champs
                  Expanded(
                    child: _buildTextField(
                      controller: _responsibleNameController,
                      label: 'Nom du Responsable',
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _technicianController,
                      label: 'Nom du Technicien',
                    ),
                  ),
                  const SizedBox(width: 10), // Espacement entre les champs
                  Expanded(
                    child: _buildTextField(
                        controller: _phoneController,
                        label: 'Téléphone',
                        inputType: TextInputType.phone),
                  ),
                ],
              ),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _siretController,
                      label: 'SIRET',
                    ),
                  ),
                  const SizedBox(width: 10), // Espacement entre les champs
                  Expanded(
                    child: _buildTextField(
                      controller: _sirenController,
                      label: 'SIREN',
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _nifController,
                      label: 'NIF',
                    ),
                  ),
                  const SizedBox(width: 10), // Espacement entre les champs
                  Expanded(
                    child: _buildTextField(
                      controller: _statController,
                      label: 'STAT',
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              _buildMultiSelectDropdownBrand(
                label: "Choisissez votre specialite par marque",
                items: _brandVehiclesList,
                onSelectionChanged: (selectedItems) {
                  setState(() {
                    _selectedBrandVehicles = selectedItems;
                  });
                  // fetchModelsBySelectedBrands();
                },
              ),
              SizedBox(
                height: 20,
              ),
              _buildMultiSelectDropdownModel(
                label: "Choisissez vos modèles",
                items: _modeleVehiclesList,
                onSelectionChanged: (selectedModels) {
                  setState(() {
                    _selectedModeleVehicles = selectedModels;

                    final selectedModelIds =
                        selectedModels.map((model) => model.id).toList();
                  });
                },
                isEnabled: _selectedBrandVehicles.isNotEmpty,
              ),

              SizedBox(
                height: 15,
              ),
              _buildMultiSelectDropdownMotif(
                label: "Spécialité du garage pour la préstation",
                items: _motifsList,
                onSelectionChanged: (selectedItems) {
                  setState(() {
                    _selectedMotifs = selectedItems;
                  });
                },
              ),

              SizedBox(
                height: 20,
              ),

              _buildMultiSelectDropdown(
                label: "Choisir type de véhicule",
                items: _typesVehiclesList,
                onSelectionChanged: (selectedItems) {
                  setState(() {
                    _selectedTypeVehicles = selectedItems;
                  });
                },
              ),
              SizedBox(
                height: 20,
              ),

              DropdownButtonFormField(
                decoration: InputDecoration(
                  // hintText: hintText,
                  labelText: 'Spécialité de votre garage',
                  filled: true,
                  fillColor: const Color(0xFFF3F4F8),
                  // prefixIcon: Icon(prefixIcon, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                value: _selectedSpeciality,
                items: _speciality.map((String Speciality) {
                  return DropdownMenuItem<String>(
                    value: Speciality,
                    child: Text(Speciality),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedSpeciality = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Veuillez Sélectionner une spécialité';
                  }
                  return null;
                },
              ),

              Row(
                children: [
                  // Expanded(
                  //   child: _buildTextField(
                  //     controller: _specialityController,
                  //     label: 'Spécialité',
                  //   ),
                  // ),
                  const SizedBox(width: 10), // Espacement entre les champs
                  Expanded(
                    child: _buildTextField(
                      controller: _bioController,
                      label: 'Biographie',
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          _selectTime(context, _openingHoursController),
                      child: AbsorbPointer(
                        child: _buildTextField(
                          controller: _openingHoursController,
                          label: 'Heure d\'Ouverture',
                          inputType: TextInputType.datetime,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10), // Espacement entre les champs
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _selectTime(context, _closeHoursController),
                      child: AbsorbPointer(
                        child: _buildTextField(
                          controller: _closeHoursController,
                          label: 'Heure de Fermeture',
                          inputType: TextInputType.datetime,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              GestureDetector(
                onTap: () => _selectDate(context, _establishmentDateController),
                child: AbsorbPointer(
                  child: _buildTextField(
                    controller: _establishmentDateController,
                    label: 'Date de Création',
                    inputType: TextInputType.datetime,
                  ),
                ),
              ),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _certificationController,
                      label: 'Certifications',
                    ),
                  ),
                  const SizedBox(width: 10), // Espacement entre les champs
                  Expanded(
                    child: _buildTextField(
                      controller: _insuranceController,
                      label: 'Assurance',
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _emailController,
                      label: 'Email',
                    ),
                  ),
                  const SizedBox(width: 10), // Espacement entre les champs
                  // Expanded(
                  //   child: _buildTextField(
                  //     controller: _insuranceController,
                  //     label: 'Assurance',
                  //   ),
                  // ),
                ],
              ),

              const SizedBox(height: 5),

              DropdownButtonFormField<Pays>(
                decoration: InputDecoration(
                  labelText: 'Pays',
                  filled: true,
                  fillColor: const Color(0xFFF3F4F8),
                  prefixIcon: const Icon(Icons.flag, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                value: _selectedPays,
                items: _paysList.map((Pays pays) {
                  return DropdownMenuItem<Pays>(
                    value: pays,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (pays.flag != null && pays.flag!.isNotEmpty)
                          SizedBox(
                            width: 20,
                            height: 15,
                            child: SvgPicture.network(
                              pays.flag!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        const SizedBox(width: 10),
                        Text(
                          pays.name ?? '',
                          style:
                              const TextStyle(fontSize: 14), // Police ajustée
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (Pays? value) {
                  setState(() {
                    _selectedPays = value;
                    if (_selectedPays?.name == "France") {
                      selectedRegion = null;
                      selectedDistrict = null;
                      selectedCommune = null;
                      selectedFokontany = null;
                      _addressController.text = '';
                      dataFeaturesmapMada = null;
                    } else {
                      _selectedRegions = null;
                      _selectedDepartement = null;
                      _selectedCommune = null;
                      _selectedAddress = null;
                      features = null;
                    }
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Veuillez sélectionner un pays';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              if (_selectedPays?.name == 'France') ...[
                if (isRegionsLoading)
                  const Center(child: CircularProgressIndicator()),
                if (!isRegionsLoading)
                  DropdownButtonFormField<Region>(
                    decoration: InputDecoration(
                      labelText: 'Régions',
                      filled: true,
                      fillColor: const Color(0xFFF3F4F8),
                      prefixIcon: const Icon(Icons.map, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    value: _selectedRegions,
                    items: listregions.isEmpty
                        ? null
                        : listregions.map((Region item) {
                            return DropdownMenuItem<Region>(
                              value: item,
                              child: Row(
                                children: [
                                  Text(
                                    item!.nom!,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                    onChanged: (Region? value) {
                      setState(() {
                        _selectedRegions = value;
                        _selectedDepartement = null;
                        listdepartement = [];
                        if (value != null) {
                          fetchDepartments(value!.code!);
                        }
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Veuillez sélectionner une région';
                      }
                      return null;
                    },
                    hint: const Text(
                        'Sélectionnez une région'), // Texte par défaut
                  ),
                const SizedBox(height: 20),
                if (!isDepartementLoading && _selectedRegions != null)
                  DropdownButtonFormField<Departement>(
                    decoration: InputDecoration(
                      labelText: 'Départements',
                      filled: true,
                      fillColor: const Color(0xFFF3F4F8),
                      prefixIcon:
                          const Icon(Icons.location_on, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    value: _selectedDepartement,
                    items: listdepartement.isEmpty
                        ? null
                        : listdepartement.map((Departement item) {
                            return DropdownMenuItem<Departement>(
                              value: item,
                              child: Text(
                                item.nom,
                                style: const TextStyle(fontSize: 14),
                              ),
                            );
                          }).toList(),
                    onChanged: (Departement? value) {
                      setState(() {
                        _selectedDepartement = value;
                        _selectedCommune = null;
                        listcommune = [];
                        if (value != null) {
                          fetchCommune(value.code);
                        }
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Veuillez sélectionner un département';
                      }
                      return null;
                    },
                    hint: const Text('Sélectionnez un département'),
                  ),
                const SizedBox(height: 20),
                if (isCommunesLoading)
                  const Center(child: CircularProgressIndicator())
                else if (_selectedDepartement != null)
                  DropdownButtonFormField<Commune>(
                    decoration: InputDecoration(
                      labelText: 'Commune',
                      filled: true,
                      fillColor: const Color(0xFFF3F4F8),
                      prefixIcon: const Icon(Icons.place, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),

                    value: _selectedCommune,
                    items: listcommune.isEmpty
                        ? null
                        : listcommune.map((Commune item) {
                            return DropdownMenuItem<Commune>(
                              value: item,
                              child: Text(
                                item!.nom!,
                                style: const TextStyle(fontSize: 14),
                              ),
                            );
                          }).toList(),
                    onChanged: (Commune? value) {
                      setState(() {
                        _selectedCommune = value;
                        _selectedAddress = null;
                        listaddress = [];
                        if (value != null) {
                          fetchAddressDetails(
                              value!.nom!, value!.codesPostaux!);
                        }
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Veuillez sélectionner un commune';
                      }
                      return null;
                    },
                    hint: const Text(
                        'Sélectionnez un commune'), // Texte par défaut
                  ),
                const SizedBox(height: 20),
                // if (isAddressLoading)
                //   const Center(child: CircularProgressIndicator())
                if (_selectedCommune != null)
                  DropdownButtonFormField<Address>(
                    decoration: InputDecoration(
                      labelText: 'Address',
                      filled: true,
                      fillColor: const Color(0xFFF3F4F8),
                      prefixIcon:
                          const Icon(Icons.pin_drop, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),

                    value: _selectedAddress,
                    items: listaddress.isEmpty
                        ? null
                        : listaddress.map((Address item) {
                            return DropdownMenuItem<Address>(
                              value: item,
                              child:
                                  // Text(
                                  //   item!.label!,
                                  //   style: const TextStyle(fontSize: 14),
                                  // ),
                                  //     SingleChildScrollView(
                                  //   scrollDirection:
                                  //       Axis.horizontal, // Défilement horizontal
                                  //   child: Text(
                                  //     item!.label!,
                                  //     style: const TextStyle(fontSize: 14),
                                  //   ),
                                  // ),

                                  SingleChildScrollView(
                                child: Container(
                                  // width: 500,
                                  child: Text(
                                    item!.label!,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                    onChanged: (Address? value) {
                      setState(() {
                        _selectedAddress = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Veuillez sélectionner un Address';
                      }
                      return null;
                    },
                    hint: const Text(
                        'Sélectionnez un Address'), // Texte par défaut
                  ),
                const SizedBox(height: 20),
              ] else if (_selectedPays?.name == 'Madagascar') ...[
                DropdownButtonFormField<String>(
                  // hint: Text("Choisir Region"),
                  // decoration: const InputDecoration(
                  //   labelText: 'Régions ',
                  //   border: OutlineInputBorder(),
                  // ),
                  decoration: InputDecoration(
                    labelText: 'Régions',
                    filled: true,
                    fillColor: const Color(0xFFF3F4F8),
                    prefixIcon: const Icon(Icons.map, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  value: selectedRegion,
                  onChanged: (String? newRegion) {
                    setState(() {
                      selectedRegion = newRegion;
                      selectedDistrict = null;
                      selectedCommune = null;
                      selectedRegionData = mapmada[0][newRegion] ?? {};
                    });
                  },
                  items: mapmada
                      .expand((item) {
                        List<String> regions = item.keys.toList();
                        return regions.map((region) {
                          return DropdownMenuItem<String>(
                            value: region,
                            child: Text(region),
                          );
                        }).toList();
                      })
                      .toSet()
                      .toList(),
                ),
                const SizedBox(height: 20),
                // Dropdown pour la sélection du district
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Départements',
                    filled: true,
                    fillColor: const Color(0xFFF3F4F8),
                    prefixIcon:
                        const Icon(Icons.location_on, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  value: selectedDistrict,
                  onChanged: (String? newDistrict) {
                    setState(() {
                      selectedDistrict = newDistrict;
                      selectedCommune = null; // Réinitialise la commune
                      selectedDistrictData =
                          selectedRegionData[newDistrict!] ?? {};
                    });
                  },
                  items: selectedRegionData.isNotEmpty
                      ? selectedRegionData.keys.map((district) {
                          return DropdownMenuItem<String>(
                            value: district,
                            child: Text(district),
                          );
                        }).toList()
                      : [],
                ),
                const SizedBox(height: 20),
                // Dropdown pour la sélection de la commune
                DropdownButtonFormField<String>(
                  // decoration: const InputDecoration(
                  //   labelText: 'Commune',
                  //   border: OutlineInputBorder(),
                  // ),
                  decoration: InputDecoration(
                    labelText: 'Commune',
                    filled: true,
                    fillColor: const Color(0xFFF3F4F8),
                    prefixIcon: const Icon(Icons.place, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  value: selectedCommune,
                  onChanged: (String? newCommune) {
                    setState(() {
                      selectedFokontany = null;
                      selectedCommune = newCommune;
                      selectedCommuneData =
                          selectedDistrictData[newCommune!] ?? [];
                    });
                  },
                  items: selectedDistrictData.keys.map((commune) {
                    // Seul le nom parent (clé) est affiché
                    return DropdownMenuItem<String>(
                      value: commune,
                      child: Text(commune),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  // decoration: const InputDecoration(
                  //   labelText: 'Quartier ',
                  //   border: OutlineInputBorder(),
                  // ),
                  decoration: InputDecoration(
                    labelText: 'Quartier',
                    filled: true,
                    fillColor: const Color(0xFFF3F4F8),
                    prefixIcon: const Icon(Icons.pin_drop, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  value: selectedFokontany,
                  onChanged: (String? newFokontany) {
                    setState(() {
                      selectedFokontany = newFokontany;
                      if (selectedCommune != null && newFokontany != null) {
                        loadCommuneFkt(newFokontany!, selectedCommune!);
                      }
                    });
                  },
                  items: selectedCommuneData.map((data) {
                    return DropdownMenuItem<String>(
                      value: data['fokontany'],
                      child: Text(data['fokontany']),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                _buildTextField(
                    controller: _addressController, label: 'Address'),

                const SizedBox(height: 20),
              ],

              DropdownButtonFormField(
                decoration: InputDecoration(
                  // hintText: hintText,
                  labelText: 'Langue',
                  filled: true,
                  fillColor: const Color(0xFFF3F4F8),
                  // prefixIcon: Icon(prefixIcon, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                value: _selectedLanguages,
                items: _languages.map((String language) {
                  return DropdownMenuItem<String>(
                    value: language,
                    child: Text(language),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedLanguages = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Veuillez Sélectionner une language';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),
              SizedBox(
                height: 20,
              ),
              _selectedImages.isNotEmpty
                  ? GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3, // 3 images par ligne
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: _selectedImages.length,
                      itemBuilder: (context, index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(
                            _selectedImages[index],
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    )
                  : Text('Aucune image sélectionnée.',
                      style: TextStyle(color: Colors.grey)),
              SizedBox(height: 20),

              // Boutons pour la sélection et la capture d'images
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    icon: Icon(Icons.photo_library, color: Colors.white),
                    label:
                        Text('Galerie', style: TextStyle(color: Colors.white)),
                    onPressed: _pickImage,
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    icon: Icon(Icons.camera_alt, color: Colors.white),
                    label:
                        Text('Caméra', style: TextStyle(color: Colors.white)),
                    onPressed: _captureImage,
                  ),
                ],
              ),

              SizedBox(height: 10),
              ElevatedButton(
                onPressed: _submitGarage,
                child: Text('Soumettre'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMultiSelectDropdown({
    required String label,
    required List<TypeVehicule> items,
    required Function(List<TypeVehicule>) onSelectionChanged,
  }) {
    return GestureDetector(
      onTap: () async {
        final selectedValues = await showDialog<List<TypeVehicule>>(
          context: context,
          builder: (BuildContext context) {
            List<TypeVehicule> tempSelected = List.from(_selectedTypeVehicles);

            return StatefulBuilder(
              builder: (context, setDialogState) {
                // Permet de rafraîchir la boîte de dialogue
                return AlertDialog(
                  title: Text(label),
                  content: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: items.map((typeV) {
                        return CheckboxListTile(
                          title: Text(typeV.name),
                          value: tempSelected.contains(typeV),
                          onChanged: (bool? isChecked) {
                            setDialogState(() {
                              // Met à jour l'affichage des checkboxes
                              if (isChecked == true) {
                                tempSelected.add(typeV);
                              } else {
                                tempSelected.remove(typeV);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  actions: [
                    TextButton(
                      child: Text("Annuler"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    TextButton(
                      child: Text("OK"),
                      onPressed: () {
                        Navigator.pop(context, tempSelected);
                      },
                    ),
                  ],
                );
              },
            );
          },
        );

        if (selectedValues != null) {
          onSelectionChanged(selectedValues);
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                _selectedTypeVehicles.isNotEmpty
                    ? _selectedTypeVehicles
                        .map((e) => e.name)
                        .join(", ") // Afficher les types sélectionnés
                    : label,
                style: TextStyle(fontSize: 16, color: Colors.black),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(Icons.arrow_drop_down, color: Colors.black),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiSelectDropdownBrand({
    required String label,
    required List<BrandVehicle> items,
    required Function(List<BrandVehicle>) onSelectionChanged,
  }) {
    return GestureDetector(
      onTap: () async {
        final selectedValues = await showDialog<List<BrandVehicle>>(
          context: context,
          builder: (BuildContext context) {
            List<BrandVehicle> tempSelected = List.from(_selectedBrandVehicles);

            return StatefulBuilder(
              builder: (context, setDialogState) {
                // Permet de rafraîchir la boîte de dialogue
                return AlertDialog(
                  title: Text(label),
                  content: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: items.map((brandV) {
                        return CheckboxListTile(
                          title: Text(brandV.name ?? "Non Inconnu"),
                          value: tempSelected.contains(brandV),
                          onChanged: (bool? isChecked) {
                            setDialogState(() {
                              // Met à jour l'affichage des checkboxes
                              if (isChecked == true) {
                                tempSelected.add(brandV);
                              } else {
                                tempSelected.remove(brandV);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  actions: [
                    TextButton(
                      child: Text("Annuler"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    TextButton(
                      child: Text("OK"),
                      onPressed: () {
                        Navigator.pop(context, tempSelected);
                      },
                    ),
                  ],
                );
              },
            );
          },
        );

        // if (selectedValues != null) {
        //   onSelectionChanged(selectedValues);
        // }
        if (selectedValues != null) {
          setState(() {
            _selectedBrandVehicles = selectedValues;
          });
          fetchModelsBySelectedBrands();
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                _selectedBrandVehicles.isNotEmpty
                    ? _selectedBrandVehicles
                        .map((e) => e.name)
                        .join(", ") // Afficher les types sélectionnés
                    : label,
                style: TextStyle(fontSize: 16, color: Colors.black),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(Icons.arrow_drop_down, color: Colors.black),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiSelectDropdownModel({
    required String label,
    required List<ModelBrand> items,
    required Function(List<ModelBrand>) onSelectionChanged,
    required bool isEnabled,
  }) {
    return GestureDetector(
      onTap: isEnabled
          ? () async {
              final groupedModels = _groupModelsByBrand();
              final selectedValues = await showDialog<List<ModelBrand>>(
                context: context,
                builder: (BuildContext context) {
                  List<ModelBrand> tempSelected =
                      List.from(_selectedModeleVehicles);

                  return StatefulBuilder(
                    builder: (context, setDialogState) {
                      return AlertDialog(
                        title: Text(label),
                        content: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: groupedModels.entries.expand((entry) {
                              String brandName = entry.key;
                              List<ModelBrand> models = entry.value;

                              return [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Text(
                                    brandName,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Colors.blueAccent,
                                    ),
                                  ),
                                ),
                                ...models.map((model) {
                                  return CheckboxListTile(
                                    title: Text(model.name ?? "Modèle inconnu"),
                                    value: tempSelected.contains(model),
                                    onChanged: (bool? isChecked) {
                                      setDialogState(() {
                                        if (isChecked == true) {
                                          tempSelected.add(model);
                                        } else {
                                          tempSelected.remove(model);
                                        }
                                      });
                                    },
                                  );
                                }).toList(),
                              ];
                            }).toList(),
                          ),
                        ),
                        actions: [
                          TextButton(
                            child: Text("Annuler"),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                          TextButton(
                            child: Text("OK"),
                            onPressed: () {
                              Navigator.pop(context, tempSelected);
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              );

              if (selectedValues != null) {
                setState(() {
                  _selectedModeleVehicles = selectedValues;
                });
                onSelectionChanged(selectedValues);
              }
            }
          : null,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        decoration: BoxDecoration(
          color: isEnabled ? Colors.grey[200] : Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
          border:
              Border.all(color: isEnabled ? Colors.grey : Colors.grey[400]!),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                _selectedModeleVehicles.isNotEmpty
                    ? _selectedModeleVehicles.map((e) => e.name).join(", ")
                    : label,
                style: TextStyle(
                    fontSize: 16,
                    color: isEnabled ? Colors.black : Colors.grey),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(Icons.arrow_drop_down,
                color: isEnabled ? Colors.black : Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiSelectDropdownMotif({
    required String label,
    required List<Motifs> items,
    required Function(List<Motifs>) onSelectionChanged,
  }) {
    return GestureDetector(
      onTap: () async {
        final selectedValues = await showDialog<List<Motifs>>(
          context: context,
          builder: (BuildContext context) {
            List<Motifs> tempSelected = List.from(_selectedMotifs);

            return StatefulBuilder(
              builder: (context, setDialogState) {
                // Permet de rafraîchir la boîte de dialogue
                return AlertDialog(
                  title: Text(label),
                  content: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: items.map((motifPre) {
                        return CheckboxListTile(
                          title: Text(motifPre.name ?? "Non Inconnu"),
                          value: tempSelected.contains(motifPre),
                          onChanged: (bool? isChecked) {
                            setDialogState(() {
                              // Met à jour l'affichage des checkboxes
                              if (isChecked == true) {
                                tempSelected.add(motifPre);
                              } else {
                                tempSelected.remove(motifPre);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  actions: [
                    TextButton(
                      child: Text("Annuler"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    TextButton(
                      child: Text("OK"),
                      onPressed: () {
                        Navigator.pop(context, tempSelected);
                      },
                    ),
                  ],
                );
              },
            );
          },
        );

        if (selectedValues != null) {
          onSelectionChanged(selectedValues);
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                _selectedMotifs.isNotEmpty
                    ? _selectedMotifs
                        .map((e) => e.name)
                        .join(", ") // Afficher les types sélectionnés
                    : label,
                style: TextStyle(fontSize: 16, color: Colors.black),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(Icons.arrow_drop_down, color: Colors.black),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
    FormFieldValidator<T>? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.0),
      child: DropdownButtonFormField<T>(
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[200],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        ),
        value: value,
        items: items,
        onChanged: onChanged,
        validator: validator,
      ),
    );
  }

  Widget _buildTextField(
      {required TextEditingController controller,
      required String label,
      TextInputType inputType = TextInputType.text,
      int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: const Color(0xFFF3F4F8),
          // prefixIcon: Icon(prefixIcon, color: Colors.grey),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Ce champ est requis';
          }
          return null;
        },
      ),
    );
  }

  Future<void> _submitGarage() async {
    if (_formKey.currentState!.validate() ?? false) {
      // setState(() {
      //   isLoading = true;
      // });

      final List<int> typeVehicleIds =
          _selectedTypeVehicles.map((vehicle) => vehicle.id).toList();

      final List<int> motifsPrestationIds =
          _selectedMotifs.map((vehicle) => vehicle.id!).toList();

      final List<int> brandVehicleIds = _selectedBrandVehicles
          .map((brand) => brand.id)
          .whereType<int>()
          .toList();

      // final List<int> modelsVehicleIds = _selectedModeleVehicles
      //     .map((model) => model.id)
      //     .whereType<int>()
      //     .toList();

      final List<int> modelsVehicleIds = _selectedModeleVehicles
          .map((model) => int.tryParse(model.id ?? '0'))
          .whereType<int>()
          .toList();

      print("Models sélectionnés: $_selectedModeleVehicles");
      print("Models IDs sélectionnés: $modelsVehicleIds");

      if (typeVehicleIds == null) {
        Fluttertoast.showToast(msg: "Certaines valeurs sont invalides");
      }

      final garage = Garage(
          name: _garageNameController.text,
          siret: _sirenController.text,
          siren: _sirenController.text,
          nif: _nifController.text,
          stat: _statController.text,
          bio: _bioController.text,
          languages: _selectedLanguages,
          phone: _phoneController.text,
          email: _emailController.text,
          openingHours: _openingHoursController.text,
          closeHours: _closeHoursController.text,
          establishment_date: _establishmentDateController.text,
          technician: _technicianController.text,
          responsibleName: _responsibleNameController.text,
          speciality: _selectedSpeciality,
          type_vehicule_id: typeVehicleIds,
          brand_id: brandVehicleIds,
          model_id: modelsVehicleIds,
          motif_id: motifsPrestationIds,
          certifications: _certificationController.text,
          insurance: _insuranceController.text,
          is_active: true,
          images: _selectedImages
              .map((file) => GarageImage(url: file.path))
              .toList(),
          pays: _selectedPays?.name ?? '',
          codePostal: _codePostalController.text,
          ville: selectedCommune ?? _selectedAddress?.city,
          address: _addressController.text.trim().isNotEmpty
              ? _addressController.text.trim()
              : _selectedAddress?.label,
          region: _selectedRegions,
          department: _selectedDepartement,
          municipality: _selectedCommune,
          features: dataFeatures,
          // features: dataFeaturesmapMada,
          regionMada: selectedRegion,
          departementMada: selectedDistrict,
          communeMada: selectedCommune,
          quartierMada: selectedFokontany,
          featuresmapMada: dataFeaturesmapMada);

      try {
        await _garageRepository.createGarage(garage, _selectedImages);
        // Fluttertoast.showToast(
        //     msg: "Garage ajouté avec succès",
        //     toastLength: Toast.LENGTH_SHORT,
        //     gravity: ToastGravity.BOTTOM);
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => HomeScreen(),
        //   ),
        // );

        // _formKey.currentState?.reset();
        // setState(() {
        //   _selectedImages.clear(); // Reset la liste des images
        // });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de l\'ajout du Garage: $e')),
        );
      }

      // setState(() {
      //   isLoading = false;
      // });
    }
  }
}
