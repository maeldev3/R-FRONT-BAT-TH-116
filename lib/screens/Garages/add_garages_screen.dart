import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddGarageScreen extends StatefulWidget {
  @override
  _AddGarageScreenState createState() => _AddGarageScreenState();
}

class _AddGarageScreenState extends State<AddGarageScreen> {
  final _garageService = GaragesService();
  bool isLoading = true;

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
  final TextEditingController _insurranceController = TextEditingController();
  final TextEditingController _technicianController = TextEditingController();
  final TextEditingController _responsibleNameController =
      TextEditingController();
  final TextEditingController _specialityController = TextEditingController();

  // List to hold selected images
  List<XFile> _selectedImages = [];

  final ImagePicker _picker = ImagePicker();

  Future<void> _selectImages() async {
    final List<XFile>? images = await _picker.pickMultiImage();
    if (images != null) {
      setState(() {
        _selectedImages = images;
      });
    }
  }

  void _submitGarage() {
    final garage = Garage(
      id: 0, // géré par le backend
      userId: 1, // Remplacer par l'ID utilisateur authentifié
      name: _garageNameController.text,
      siret: _siretController.text,
      siren: _sirenController.text,
      nif: _nifController.text,
      bio: _bioController.text,
      stat: _statController.text,
      codePostal: _codePostalController.text,
      latitude: double.tryParse(_latitudeController.text),
      longitude: double.tryParse(_longitudeController.text),
      ville: _villeController.text,
      address: _addressController.text,
      phone: _phoneController.text,
      email: _emailController.text,
      openingHours: _openingHoursController.text,
      closeHours: _closeHoursController.text,
      technician: _technicianController.text,
      responsibleName: _responsibleNameController.text,
      speciality: _specialityController.text,
      pays: 'France', // Exemple
      establishmentDate: DateTime.now(), // Exemple
      certifications: 'ISO 9001', // Exemple
      insurance: 'AXA', // Exemple
      languages: 'Français, Anglais', // Exemple
      isActive: true,
      user: User(
          id: '1',
          username: 'admin',
          email: 'admin@example.com',
          isActive: true,
          isSuperAdmin: false,
          password: 'password',
          token: 'token',
          profileImage: 'profile.jpg'),
      images: _selectedImages.map((image) {
        return ImageModel(
          id: 0,
          imageableType: 'garage',
          imageableId: 1, // Exemple
          filename: image.name,
          path: image.path,
          size: image.lengthSync(),
          mimeType: 'image/jpeg', // Exemples
          url: image.path, // Exemple
          status: 1, // Exemple
        );
      }).toList(),
    );

    // Appel de la fonction pour ajouter un garage
    addGarage(garage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajouter un Garage'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextField(
              controller: _garageNameController,
              decoration: InputDecoration(labelText: 'Nom du Garage'),
            ),
            TextField(
              controller: _responsibleNameController,
              decoration:
                  InputDecoration(labelText: 'Nom du Responsable du Garage'),
            ),
            TextField(
              controller: _technicianController,
              decoration: InputDecoration(
                  labelText: 'Nom du Technicien responsable du Garage'),
            ),
            TextField(
              controller: _paysController,
              decoration: InputDecoration(labelText: 'Pays'),
            ),
            TextField(
              controller: _villeController,
              decoration: InputDecoration(labelText: 'Ville'),
            ),
            TextField(
              controller: _codePostalController,
              decoration: InputDecoration(labelText: 'Code Postal'),
            ),
            TextField(
              controller: _addressController,
              decoration: InputDecoration(labelText: 'Adresse du Garage'),
            ),
            TextField(
              controller: _languageController,
              decoration: InputDecoration(labelText: 'Language Utilisé'),
            ),
            TextField(
              controller: _phoneController,
              decoration: InputDecoration(labelText: 'Télephone'),
            ),
            TextField(
              controller: _garageNameController,
              decoration: InputDecoration(labelText: 'Nom du Garage'),
            ),
            TextField(
              controller: _siretController,
              decoration: InputDecoration(labelText: 'SIRET'),
            ),
            TextField(
              controller: _sirenController,
              decoration: InputDecoration(labelText: 'SIREN'),
            ),
            TextField(
              controller: _nifController,
              decoration: InputDecoration(labelText: 'NIF'),
            ),
            TextField(
              controller: _statController,
              decoration: InputDecoration(labelText: 'STAT'),
            ),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'E-mail du Garage'),
            ),
            TextField(
              controller: _specialityController,
              decoration: InputDecoration(labelText: 'Spécialité'),
            ),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'Date de Création'),
            ),
            TextField(
              controller: _openingHoursController,
              decoration: InputDecoration(labelText: 'Heure Ouverture'),
            ),
            TextField(
              controller: _closeHoursController,
              decoration: InputDecoration(labelText: 'Heure de fermeture'),
            ),
            TextField(
              controller: _bioController,
              decoration: InputDecoration(labelText: 'Biographie du Garage'),
            ),
            TextField(
              controller: _certificationController,
              decoration: InputDecoration(labelText: 'Certification'),
            ),
            TextField(
              controller: _insurranceController,
              decoration: InputDecoration(labelText: 'Assurance'),
            ),
            // Ajoutez d'autres TextField ici pour tous les autres champs...
            ElevatedButton(
              onPressed: _selectImages,
              child: Text('Sélectionner des images'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _submitGarage,
              child: Text('Soumettre'),
            ),
          ],
        ),
      ),
    );
  }
}
