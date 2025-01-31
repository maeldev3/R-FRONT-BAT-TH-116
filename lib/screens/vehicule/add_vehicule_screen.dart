import 'dart:io';
import 'package:automoto/models/Equipement.dart';
import 'package:automoto/repositories/equipement_reporitory.dart';
import 'package:automoto/widgets/vehucle/add/consommation.dart';
import 'package:automoto/widgets/vehucle/add/couleur_exterieur.dart';
import 'package:automoto/widgets/vehucle/add/couleur_interieur.dart';
import 'package:automoto/widgets/vehucle/add/data/energie.dart';
import 'package:automoto/widgets/vehucle/add/multiselectequipement.dart';
import 'package:automoto/widgets/vehucle/add/niveau_equipement.dart';
import 'package:automoto/widgets/vehucle/add/typevehicule.dart';
import 'package:automoto/widgets/vehucle/color/ext.dart';
import 'package:automoto/widgets/vehucle/color/int.dart';
import 'package:automoto/widgets/vehucle/add/data/consommation/consommation.dart';
import 'package:automoto/widgets/vehucle/add/data/niveauquipement/niveau.dart';
import 'package:automoto/widgets/vehucle/add/data/type.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import '../../repositories/vehicle_repository.dart';
import '../../repositories/brand_repository.dart';
import '../../models/vehicle.dart';
import '../../models/brand.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../main.dart';
import '../../repositories/model_repository.dart';
import '../../models/model_marque.dart';
import '../../widgets/vehucle/add/brand_dropdown.dart';
// import '../../widgets/color/flutter_colorpicker.dart';
import 'package:intl/intl.dart';
import '../../widgets/vehucle/add/text_field_widget.dart'; // L'import dépend de la structure de votre projet
import '../../widgets/vehucle/add/image_grid.dart';
import '../../widgets/vehucle/add/image_buttons.dart';
import '../../services/image_service.dart'; // Import the new service
import '../../widgets/equipements/equipments.dart';
import '../../widgets/vehucle/add/energy_selection.dart';

import '../../widgets/security/security.dart';
import 'package:automoto/widgets/vehucle/add/multiselectesecurity.dart';

class AddVehicleScreen extends StatefulWidget {
  @override
  _AddVehicleScreenState createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _vehicleRepository = VehicleRepository();
  final _brandRepository = BrandRepository();
  final _equipementRepository = EquipementReporitory();

  final _modelbrandRepository = ModelBrandRepository();
  final ImageService _imageService = ImageService(); // Initialize the service

  List<Map<String, dynamic>> _selectedEquipments = [];
  List<Map<String, dynamic>> _selectedSecurity = [];
  List<Brand> brands = [];
  List<Equipement> equipements = [];
  List<ModelBrand> modelsvehicule = [];
  bool isLoading = true;
  String? selectedValue; // Valeur sélectionnée

  String? selectedMarque;
  String? selectedBrandId;
  String? selectedModele;

  final TextEditingController _anneeController = TextEditingController();
  final TextEditingController _immatriculationController =
      TextEditingController();
  final TextEditingController _kilometrageController = TextEditingController();
  // final TextEditingController _equipementController = TextEditingController();
  final TextEditingController _garantieController = TextEditingController();
  final TextEditingController _equipementController = TextEditingController();
  final TextEditingController _securityController = TextEditingController();
  final TextEditingController _dated_achatController = TextEditingController();
  final TextEditingController _assuranceController = TextEditingController();

  final TextEditingController _emissionController = TextEditingController();
  final TextEditingController _couleurController = TextEditingController();
  final TextEditingController _carosserieController = TextEditingController();
  final TextEditingController _nbrPlaceController = TextEditingController();
  final TextEditingController _boiteVitesseController = TextEditingController();
  final TextEditingController _typePortController = TextEditingController();
  final TextEditingController _puissanceFiscalController =
      TextEditingController();
  final TextEditingController _moteurController = TextEditingController();
  final TextEditingController _puissanceController = TextEditingController();
  final TextEditingController _typeCarburantServicesController =
      TextEditingController();
  final TextEditingController _colorextController = TextEditingController();
  final TextEditingController _colorintController = TextEditingController();
  final TextEditingController _typeVehiculeController = TextEditingController();
  final TextEditingController _niveauEquipementController =
      TextEditingController();
  final TextEditingController _capaciteBateryController =
      TextEditingController();

  final ImagePicker _picker = ImagePicker();
  Brand? _selectedBrand;
  List<File> _selectedImages = [];
  String? selectedEnergy; // Variable pour stocker l'énergie sélectionnée
  String? selectedColorExt; // Variable pour stocker l'énergie sélectionnée
  String? selectedColorInt; // Variable pour stocker l'énergie sélectionnée
  String? selectedConsommation;
  String? selectedTypevehicule;
  String? selectedniveauEquipement;

  @override
  void initState() {
    super.initState();
    // _requestPermissions();
    _imageService.requestPermissions(); // Request permissions when initializing

    fetchBrands();
    fetchModelbrand();
    fetchEquipement();
  }

  // Future<void> _requestPermissions() async {
  //   final cameraStatus = await Permission.camera.status;
  //   final storageStatus = await Permission.storage.status;

  //   if (!cameraStatus.isGranted) {
  //     await Permission.camera.request();
  //   }

  //   if (!storageStatus.isGranted) {
  //     await Permission.storage.request();
  //   }
  // }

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

  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Brand> fetchedBrand = await _brandRepository.fetchBrands();
      setState(() {
        brands = fetchedBrand;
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

  void fetchEquipement() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Equipement> fetchedquipement =
          await _equipementRepository.fetchEquipement();
      setState(() {
        equipements = fetchedquipement;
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

  void fetchModelbrand() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<ModelBrand> fetchedModelVehicule =
          await _modelbrandRepository.fetchModelbrand();
      setState(() {
        modelsvehicule = fetchedModelVehicule;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des model marque : $error'),
        ),
      );
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) {
      setState(() {
        // Formatter la date en YYYY-MM-DD
        _dated_achatController.text =
            DateFormat('yyyy-MM-dd').format(pickedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajouter un Véhicule',
            style: TextStyle(color: const Color.fromARGB(255, 35, 34, 34))),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _anneeController,
                        label: 'Année',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(4),
                        ],
                        validator: (value) {
                          int currentYear = DateTime.now().year;
                          if (value == null || value.isEmpty) {
                            return '(1700 - $currentYear)';
                          }
                          int? year = int.tryParse(value);

                          if (year == null ||
                              year < 1700 ||
                              year > currentYear) {
                            return '(1700 - $currentYear)';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: _immatriculationController,
                        label: 'Immatriculation',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer une immatriculation';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                SearchChoicesExample(
                  onBrandSelected: (marque) {
                    setState(() {
                      selectedMarque = marque;
                    });
                  },
                  onModelSelected: (modele) {
                    setState(() {
                      selectedModele = modele;
                    });
                  },
                  onBrandIdSelected: (modele) {
                    setState(() {
                      selectedBrandId = modele;
                    });
                  },
                ),

                // Champ pour le kilométrage et le type de moteur
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _kilometrageController,
                        label: 'Kilométrage',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer le kilométrage';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Veuillez entrer un nombre valide';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: _moteurController,
                        label: 'Moteur',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer le type de moteur';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),

                // Champ pour le kilométrage et le type de moteur
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _typePortController,
                        label: 'Nombre port',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer le type port';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Veuillez entrer un nombre valide';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: _puissanceFiscalController,
                        label: 'Puissance fiscal',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer puissance fiscal';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Veuillez entrer un nombre valide';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),

                // Champ pour le kilométrage et le type de moteur
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _nbrPlaceController,
                        label: 'Nombre de place',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer Nombre de place';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Veuillez entrer un nombre valide';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _boiteVitesseController.text.isNotEmpty
                            ? _boiteVitesseController.text
                            : null,
                        decoration: InputDecoration(
                          labelText: 'Boite de vitesse',
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        items: [
                          DropdownMenuItem(
                            value: 'Automatique',
                            child: Text('Automatique'),
                          ),
                          DropdownMenuItem(
                            value: 'Manuelle',
                            child: Text('Manuelle'),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _boiteVitesseController.text = value!;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez choisir un type de boite de vitesse';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),

                // Champ pour le kilométrage et le type de moteur
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _couleurController,
                        label: 'Couleur',
                      ),
                    ),
                    // ColorPickerDemo(couleurController: _couleurController),
                    SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: _carosserieController,
                        label: 'Carosserie',
                      ),
                    ),
                  ],
                ),

                // Champ pour la puissance et l'historique des services
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _puissanceController,
                        label: 'Puissance',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer la puissance';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Veuillez entrer un nombre valide';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: _garantieController,
                        label: 'Garantie',
                        // validator: (value) {
                        //   if (value == null || value.isEmpty) {
                        //     return 'Veuillez entrer le Garantie';
                        //   }
                        //   return null;
                        // },
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: EnergySelection(
                        selectedEnergy: selectedEnergy,
                        energies: data_energies,
                        onChanged: (value) {
                          setState(() {
                            selectedEnergy = value;
                            // Set the text controller or handle the selection accordingly
                            _typeCarburantServicesController.text =
                                selectedEnergy ?? '';
                          });
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                // Champ pour le kilométrage et le type de moteur
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _selectDate(context),
                        child: AbsorbPointer(
                          child: TextFormField(
                            controller: _dated_achatController,
                            decoration: InputDecoration(
                              labelText: 'Date d\'achat',
                              hintText: 'Sélectionnez une date',
                              filled: true,
                              fillColor: Colors.grey[100],
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Veuillez entrer la date d\'achat';
                              }
                              return null;
                            },
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Consommation(
                        selectedEnergy: selectedConsommation,
                        energies: data_consommation,
                        onChanged: (value) {
                          setState(() {
                            selectedConsommation = value;
                            _emissionController.text =
                                selectedConsommation ?? '';
                          });
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 10),

                Row(
                  children: [
                    // Champ Description
                    Expanded(
                      child: CustomTextField(
                        controller: _capaciteBateryController,
                        label: 'Capaticité batterie',
                        inputType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer une Capaticité batterie';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 16), // Espacement entre les champs

                    // Champ Note
                    Expanded(
                      child: CustomTextField(
                        controller: _assuranceController,
                        label: 'Assurance',
                        // maxLines: 3,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Veuillez entrer une assurance';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 10),

                Row(
                  children: [
                    // Champ Description
                    Expanded(
                      child: ColorInt(
                        selectedEnergy: selectedColorInt,
                        energies: color_int,
                        onChanged: (value) {
                          setState(() {
                            selectedColorInt = value;
                            // Set the text controller or handle the selection accordingly
                            _colorintController.text = selectedColorInt ?? '';
                          });
                        },
                      ),
                    ),
                    SizedBox(width: 16), // Espacement entre les champs

                    // Champ Note
                    Expanded(
                      child: ColorExt(
                        selectedEnergy: selectedColorExt,
                        energies: color_ext,
                        onChanged: (value) {
                          setState(() {
                            selectedColorExt = value;
                            _colorextController.text = selectedColorExt ?? '';
                          });
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                Row(
                  children: [
                    // Champ Description
                    Expanded(
                      child: Typevehicule(
                        selectedEnergy: selectedTypevehicule,
                        energies: data_type_vehicle,
                        onChanged: (value) {
                          setState(() {
                            selectedTypevehicule = value;
                            _typeVehiculeController.text =
                                selectedTypevehicule ?? '';
                          });
                        },
                      ),
                    ),
                    SizedBox(width: 10),

                    // Champ Note
                    Expanded(
                      child: NiveauEquipement(
                        selectedEnergy: selectedniveauEquipement,
                        energies: data_niveau_equipement,
                        onChanged: (value) {
                          setState(() {
                            selectedniveauEquipement = value;
                            _niveauEquipementController.text =
                                selectedniveauEquipement ?? '';
                          });
                        },
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),

                // MultiSelectEquipments(
                //   allEquipments: allEquipments,
                //   onSelectionChanged: (selected) {
                //     setState(() {
                //       _selectedEquipments =
                //           selected.cast<Map<String, dynamic>>();
                //     });
                //   },
                // ),

                MultiSelectEquipments(
                  allEquipments: equipements,
                  onSelectionChanged: (selected) {
                    setState(() {
                      _selectedEquipments =
                          selected.cast<Map<String, dynamic>>();
                    });
                  },
                ),

                SizedBox(height: 10),

                // MultiSelectSecurity(
                //   allSecurity: allSecurity,
                //   onSelectionChanged: (selected) {
                //     setState(() {
                //       _selectedSecurity = selected.cast<Map<String, dynamic>>();
                //     });
                //   },
                // ),

                SizedBox(height: 20),

                ImageGrid(
                  images: _selectedImages,
                  onRemoveImage:
                      _removeImage, // Passer la méthode de suppression
                ),

                SizedBox(height: 20),

                ImageButtons(
                  onPickImage: _pickImage,
                  onCaptureImage: _captureImage,
                  // images: [
                  //   AssetImage(''),
                  //   null, // Place-holder pour tester
                  // ],
                ),

                SizedBox(height: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _submitForm,
                  child: Text('Envoyer', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  void _submitForm() async {
    if (selectedMarque == null || selectedMarque!.isEmpty) {
      Fluttertoast.showToast(
        msg: "Veuillez sélectionner une marque",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      return;
    }

    if (selectedModele == null || selectedModele!.isEmpty) {
      Fluttertoast.showToast(
        msg: "Veuillez sélectionner un modèle",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      return;
    }

    if (_typeCarburantServicesController == null ||
        _typeCarburantServicesController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: "Veuillez sélectionner un type de carburant",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      return;
    }

    if (_selectedEquipments == null || _selectedEquipments!.isEmpty) {
      Fluttertoast.showToast(
        msg: "Veuillez sélectionner un equipement",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      return;
    }

    if (_selectedSecurity == null || _selectedSecurity!.isEmpty) {
      Fluttertoast.showToast(
        msg: "Veuillez sélectionner un securité",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      final vehicle = Vehicule(
        marque: selectedMarque,
        // brandId: selectedBrandId,
        modelId: int.tryParse(selectedBrandId ?? '') ?? 0,
        modele: selectedModele,
        annee: _anneeController.text,
        immatriculation: _immatriculationController.text,
        kilometrage: _kilometrageController.text,
        typePort: _typePortController.text,
        puissanceFiscale: _puissanceFiscalController.text,
        moteur: _moteurController.text,
        puissance: _puissanceController.text,
        typeCarburant: _typeCarburantServicesController.text,
        nombreDePlace: int.tryParse(_nbrPlaceController.text),
        boite_de_vitesse: _boiteVitesseController.text,
        carrosserie: _carosserieController.text,
        couleur: _couleurController.text,
        garantie: _garantieController.text,
        consommation: _emissionController.text,
        dateAchat: _dated_achatController.text,
        // notes: _assuranceController.text,
        capacite_batterie: _capaciteBateryController.text,
        assurance: _assuranceController.text,
        equipements: _selectedEquipments,
        security: _selectedSecurity,

        images: _selectedImages
            .map((file) => VehicleImage(url: file.path))
            .toList(),
      );

      try {
        await _vehicleRepository.createVehicle(vehicle, _selectedImages);

        Fluttertoast.showToast(
          msg: "Véhicule ajouté avec succès !",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.black54,
          textColor: Colors.white,
          fontSize: 16.0,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HomeScreen(),
          ),
        );

        _formKey.currentState?.reset();
        setState(() {
          _selectedImages.clear(); // Reset la liste des images
        });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de l\'ajout du véhicule: $e')),
        );
      }
    }
  }
}
