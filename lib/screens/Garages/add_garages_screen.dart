import 'dart:io';
import 'package:automoto/main.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/models/pays/pays_model.dart';
import 'package:automoto/repositories/garages_repository.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:automoto/services/Pays/pays_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart'; // Import pour formater la date
import 'package:flutter/foundation.dart'
    show kIsWeb; // Import pour vérifier la plateforme

class AddGarageScreen extends StatefulWidget {
  @override
  _AddGaragePageState createState() => _AddGaragePageState();
}

class _AddGaragePageState extends State<AddGarageScreen> {
  final _formKey = GlobalKey<FormState>();
  final GaragesService _garageService = GaragesService();
  final _garageRepository = GaragesRepository();
  final ImagePicker _picker = ImagePicker();
  final CountriesService _countriesService = CountriesService();
  List<File> _selectedImages = [];
  bool isLoading = false;

  // Les contrôleurs pour capturer les données des champs
  final TextEditingController _garageNameController = TextEditingController();
  final TextEditingController _siretController = TextEditingController();
  final TextEditingController _sirenController = TextEditingController();
  final TextEditingController _nifController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _statController = TextEditingController();
  final TextEditingController _codePostalController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();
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

  List<Pays> _paysList = [];
  Pays? _selectedPays; // Pays sélectionné

  String? _selectedLanguages;
  String? _selectedSpeciality;

  final List<String> _languages = [
    'Français',
    'Anglais',
    'Espagnol',
    'Malgache'
  ];

  final List<String> _speciality = ['Auto', 'Moto', 'Auto et Moto'];

  @override
  void initState() {
    super.initState();
    _requestPermissions();
    _loadPays();
  }

  Future<void> _loadPays() async {
    try {
      // Récupérer la liste des pays depuis le service
      List<Pays> countries = await _countriesService.fetchAllCountries();
      setState(() {
        _paysList = countries;
      });
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Erreur lors de la récupération des pays: $e',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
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
              _buildTextField(
                  controller: _garageNameController, label: 'Nom du Garage'),
              _buildTextField(
                  controller: _responsibleNameController,
                  label: 'Nom du Responsable'),
              _buildTextField(
                  controller: _technicianController,
                  label: 'Nom du Technicien'),
              // _buildTextField(controller: _paysController, label: 'Pays'),
              // DropdownButton pour sélectionner un pays
              DropdownButtonFormField<Pays>(
                // decoration: InputDecoration(
                //   labelText: 'Pays',
                //   border: OutlineInputBorder(),
                // ),
                decoration: InputDecoration(
                  // hintText: hintText,
                  labelText: 'Pays',
                  filled: true,
                  fillColor: const Color(0xFFF3F4F8),
                  // prefixIcon: Icon(prefixIcon, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                value: _selectedPays,
                items: _paysList.map((Pays pays) {
                  return DropdownMenuItem<Pays>(
                    value: pays,
                    child: Text(pays.name ?? ''),
                  );
                }).toList(),
                onChanged: (Pays? newValue) {
                  setState(() {
                    _selectedPays = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Veuillez sélectionner un pays';
                  }
                  return null;
                },
              ),
              _buildTextField(controller: _villeController, label: 'Ville'),
              _buildTextField(
                  controller: _codePostalController, label: 'Code Postal'),
              _buildTextField(controller: _addressController, label: 'Adresse'),
              // _buildTextField(
              //     controller: _languageController, label: 'Langue Utilisée'),
              DropdownButtonFormField(
                // decoration: InputDecoration(
                //   labelText: 'Langue',
                //   border: OutlineInputBorder(),
                // ),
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
              _buildTextField(
                  controller: _phoneController,
                  label: 'Téléphone',
                  inputType: TextInputType.phone),
              _buildTextField(controller: _siretController, label: 'SIRET'),
              _buildTextField(controller: _sirenController, label: 'SIREN'),
              _buildTextField(controller: _nifController, label: 'NIF'),
              _buildTextField(controller: _statController, label: 'STAT'),
              _buildTextField(
                  controller: _emailController,
                  label: 'E-mail',
                  inputType: TextInputType.emailAddress),
              // _buildTextField(
              //     controller: _specialityController, label: 'Spécialité'),
              DropdownButtonFormField(
                // decoration: InputDecoration(
                //   labelText: 'Spécialité',
                //   border: OutlineInputBorder(),
                // ),
                decoration: InputDecoration(
                  // hintText: hintText,
                  labelText: 'Spécialité',
                  filled: true,
                  fillColor: const Color(0xFFF3F4F8),
                  // prefixIcon: Icon(prefixIcon, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                value: _selectedSpeciality,
                items: _speciality.map((String speciality) {
                  return DropdownMenuItem<String>(
                    value: speciality,
                    child: Text(speciality),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedSpeciality = newValue;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Veuillez Sélectionner Votre Spécialité';
                  }
                  return null;
                },
              ),

              // Utilisation d'un champ de saisie non éditable pour la date, avec un bouton pour le sélecteur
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

              GestureDetector(
                onTap: () => _selectTime(context, _openingHoursController),
                child: AbsorbPointer(
                  child: _buildTextField(
                    controller: _openingHoursController,
                    label: 'Heure d\'Ouverture',
                    inputType: TextInputType.datetime,
                  ),
                ),
              ),

              // Champ pour l'heure de fermeture
              GestureDetector(
                onTap: () => _selectTime(context, _closeHoursController),
                child: AbsorbPointer(
                  child: _buildTextField(
                    controller: _closeHoursController,
                    label: 'Heure de Fermeture',
                    inputType: TextInputType.datetime,
                  ),
                ),
              ),
              _buildTextField(
                  controller: _bioController, label: 'Biographie', maxLines: 3),
              _buildTextField(
                  controller: _certificationController,
                  label: 'Certifications'),
              _buildTextField(
                  controller: _insuranceController,
                  label: 'Assurance'), // Corrected spelling

              // // Rendu des images sélectionnées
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
        // decoration: InputDecoration(
        //   labelText: label,
        //   border: OutlineInputBorder(),
        // ),
        decoration: InputDecoration(
          // hintText: hintText,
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

      final garage = Garage(
        name: _garageNameController.text,
        siret: _sirenController.text,
        siren: _sirenController.text,
        nif: _nifController.text,
        stat: _statController.text,
        bio: _bioController.text,
        codePostal: _codePostalController.text,
        languages: _selectedLanguages,
        ville: _villeController.text,
        address: _addressController.text,
        phone: _phoneController.text,
        email: _emailController.text,
        openingHours: _openingHoursController.text,
        closeHours: _closeHoursController.text,
        establishment_date: _establishmentDateController.text,
        technician: _technicianController.text,
        responsibleName: _responsibleNameController.text,
        speciality: _selectedSpeciality,
        pays: _selectedPays?.name,
        certifications: _certificationController.text,
        insurance: _insuranceController.text,
        is_active: true,
        images:
            _selectedImages.map((file) => GarageImage(url: file.path)).toList(),
      );

      try {
        await _garageRepository.createGarage(garage, _selectedImages);
        Fluttertoast.showToast(
            msg: "Garage ajouté avec succès",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM);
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
          SnackBar(content: Text('Erreur lors de l\'ajout du Garage: $e')),
        );
      }

      // setState(() {
      //   isLoading = false;
      // });
    }
  }
}
