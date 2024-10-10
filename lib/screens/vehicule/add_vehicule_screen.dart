import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import '../../repositories/vehicle_repository.dart';
import '../../repositories/brand_respository.dart';
import '../../models/vehicle.dart';
import '../../models/brand.dart';
import 'package:permission_handler/permission_handler.dart';

class AddVehicleScreen extends StatefulWidget {
  @override
  _AddVehicleScreenState createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _vehicleRepository = VehicleRepository();
  final _brandRepository = BrandRespository();
  List<Brand> brands = [];
  bool isLoading = true;

  // Controllers for the input fields
  final TextEditingController _marqueController = TextEditingController();
  final TextEditingController _modeleController = TextEditingController();
  final TextEditingController _anneeController = TextEditingController();
  final TextEditingController _immatriculationController =
      TextEditingController();
  final TextEditingController _kilometrageController = TextEditingController();
  final TextEditingController _moteurController = TextEditingController();
  final TextEditingController _puissanceController = TextEditingController();
  final TextEditingController _historiqueServicesController =
      TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  File? _selectedImage; // Store the selected image
  final ImagePicker _picker = ImagePicker();
  Brand? _selectedBrand;
  List<File> _selectedImages = [];

  @override
  void initState() {
    super.initState();
    _requestPermissions();
    fetchBrands();
  }

  Future<void> _requestPermissions() async {
    final cameraStatus = await Permission.camera.status;
    final storageStatus = await Permission.storage.status;

    if (!cameraStatus.isGranted) {
      await Permission.camera.request();
    }

    if (!storageStatus.isGranted) {
      await Permission.storage.request();
    }
  }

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
        // Afficher la liste des noms de marques dans la console
        print(
            'Liste des marques: ${brands.map((brand) => brand.name).toList()}');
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajouter un Véhicule',
            style: TextStyle(color: const Color.fromARGB(255, 35, 34, 34))),
        // Adjusted color to match theme
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Use custom style for each text field
                // _buildTextField(_marqueController, 'Marque'),
                // // _buildBrandDropdown(),
                // _buildTextField(_modeleController, 'Modèle'),
                // _buildTextField(_anneeController, 'Année'),
                // _buildTextField(_immatriculationController, 'Immatriculation'),
                // _buildTextField(_kilometrageController, 'Kilométrage'),
                // _buildTextField(_moteurController, 'Moteur'),
                // _buildTextField(_puissanceController, 'Puissance'),
                // _buildTextField(
                //     _historiqueServicesController, 'Historique des Services'),
                // _buildTextField(_descriptionController, 'Description'),

                _buildTextField(_marqueController, 'Marque'),
                _buildTextField(_anneeController, 'Année', validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer une année';
                  }
                  int? year = int.tryParse(value);
                  int currentYear = DateTime.now().year;
                  if (year == null || year < 1700 || year > currentYear) {
                    return 'Veuillez entrer une année valide (1900 - $currentYear)';
                  }

                  return null;
                }),
                _buildTextField(_immatriculationController, 'Immatriculation',
                    validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer une immatriculation';
                  }
                  return null; // Vous pouvez ajouter d'autres règles ici
                }),
                _buildTextField(_kilometrageController, 'Kilométrage',
                    validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer le kilométrage';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Veuillez entrer un nombre valide';
                  }
                  return null;
                }),
                _buildTextField(_moteurController, 'Moteur',
                    validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer le type de moteur';
                  }
                  return null;
                }),
                _buildTextField(_puissanceController, 'Puissance',
                    validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer la puissance';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Veuillez entrer un nombre valide';
                  }
                  return null;
                }),
                _buildTextField(
                    _historiqueServicesController, 'Historique des Services',
                    validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer l\'historique des services';
                  }
                  return null;
                }),
                _buildTextField(_descriptionController, 'Description',
                    validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer une description';
                  }
                  return null;
                }),

                SizedBox(height: 20),

                // Display the selected image
                // _selectedImage == null
                //     ? Text('Aucune image sélectionnée.',
                //         style: TextStyle(color: Colors.grey))
                //     : Image.file(_selectedImage!,
                //         height: 200, width: 200, fit: BoxFit.cover),

                ..._selectedImages
                    .map((image) => Image.file(image,
                        height: 200, width: 200, fit: BoxFit.cover))
                    .toList(),

                if (_selectedImages.isEmpty)
                  Text('Aucune image sélectionnée.',
                      style: TextStyle(color: Colors.grey)),

                SizedBox(height: 20),

                // Buttons for picking and capturing images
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
                      label: Text('Galerie',
                          style: TextStyle(color: Colors.white)),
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

                SizedBox(height: 30),

                // Submit button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _submitForm,
                  child: Text('Ajouter le Véhicule',
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrandDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<Brand>(
        value: _selectedBrand, // Utiliser la marque sélectionnée
        items: brands.map((brand) {
          return DropdownMenuItem<Brand>(
            value: brand,
            child: Text(brand.name ??
                'Unknown'), // Vérifiez que brand.name n'est pas null
          );
        }).toList(),
        onChanged: (Brand? newValue) {
          setState(() {
            _selectedBrand = newValue; // Assigner l'objet de type Brand
          });
        },
        decoration: InputDecoration(
          labelText: 'Marque',
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        ),
        validator: (value) {
          if (value == null) {
            return 'Veuillez sélectionner une marque';
          }
          return null;
        },
      ),
    );
  }

  // Build text fields with custom styling
  Widget _buildTextField(TextEditingController controller, String label,
      {String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        ),
        validator: validator ??
            (value) {
              if (value == null || value.isEmpty) {
                return 'Veuillez entrer $label';
              }
              return null;
            },
      ),
    );
  }

  // Submit form method
  // void _submitForm() async {
  //   if (_formKey.currentState?.validate() ?? false) {
  //     final vehicle = Vehicle(
  //       marque: _marqueController.text,
  //       modele: _modeleController.text,
  //       annee: _anneeController.text,
  //       immatriculation: _immatriculationController.text,
  //       kilometrage: _kilometrageController.text,
  //       moteur: _moteurController.text,
  //       puissance: _puissanceController.text,
  //       historique_services: _historiqueServicesController.text,
  //       description: _descriptionController.text,
  //       imageUrl: _selectedImage?.path ?? '', // Use selected image path
  //       images: _selectedImages
  //           .map((file) => VehicleImage(url: file.path))
  //           .toList(), // Liste des images
  //     );

  //     try {
  //       print('form : $vehicle');
  //       await _vehicleRepository.createVehicle(vehicle);
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Véhicule ajouté avec succès!')),
  //       );
  //       _formKey.currentState?.reset();
  //       setState(() {
  //         _selectedImage = null; // Reset the selected image
  //       });
  //     } catch (e) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Erreur lors de l\'ajout du véhicule: $e')),
  //       );
  //     }
  //   }
  // }

  void _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      final vehicle = Vehicle(
        marque: _marqueController.text,
        modele: _modeleController.text,
        annee: _anneeController.text,
        immatriculation: _immatriculationController.text,
        kilometrage: _kilometrageController.text,
        moteur: _moteurController.text,
        puissance: _puissanceController.text,
        historique_services: _historiqueServicesController.text,
        description: _descriptionController.text,

        //imageUrl: _selectedImage?.path ?? '',
        images: _selectedImages
            .map((file) => VehicleImage(url: file.path))
            .toList(),
      );

      try {
        await _vehicleRepository.createVehicle(vehicle, _selectedImages);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Véhicule ajouté avec succès!')),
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
