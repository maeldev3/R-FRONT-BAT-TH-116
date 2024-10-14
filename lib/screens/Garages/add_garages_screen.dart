import 'dart:io'; // Importer le package pour utiliser File
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddGarageScreen extends StatefulWidget {
  @override
  _AddGarageScreenState createState() => _AddGarageScreenState();
}

class _AddGarageScreenState extends State<AddGarageScreen> {
  final _garageService = GaragesService();
  bool isLoading = false;

  // Contrôleurs de texte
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
  final TextEditingController _insuranceController = TextEditingController();
  final TextEditingController _technicianController = TextEditingController();
  final TextEditingController _responsibleNameController =
      TextEditingController();
  final TextEditingController _specialityController = TextEditingController();

  // Liste pour stocker les images sélectionnées
  List<File> _selectedImages = [];
  final ImagePicker _picker = ImagePicker();

  Future<void> _selectImages() async {
    final List<XFile>? images = await _picker.pickMultiImage();
    if (images != null) {
      setState(() {
        _selectedImages = images
            .map((xfile) => File(xfile.path))
            .toList(); // Conversion en File ici
      });
    }
  }

  Future<void> _submitGarage() async {
    setState(() {
      isLoading = true; // Afficher un loader pendant la soumission
    });

    // Validation des champs requis
    if (_garageNameController.text.isEmpty || _paysController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez remplir tous les champs requis.')),
      );
      setState(() {
        isLoading = false; // Arrêter le loader
      });
      return;
    }

    try {
      // Créer un objet Garage avec les données
      Garage garage = Garage(
        name: _garageNameController.text,
        responsibleName: _responsibleNameController.text,
        technician: _technicianController.text,
        pays: _paysController.text,
        ville: _villeController.text,
        codePostal: _codePostalController.text,
        address: _addressController.text,
        languages: _languageController.text,
        phone: _phoneController.text,
        email: _emailController.text,
        siret: _siretController.text,
        siren: _sirenController.text,
        nif: _nifController.text,
        stat: _statController.text,
        speciality: _specialityController.text,
        bio: _bioController.text,
        certifications: _certificationController.text,
        insurance: _insuranceController.text,
        openingHours: _openingHoursController.text,
        closeHours: _closeHoursController.text,
      );

      // Appeler le service pour ajouter le garage
      await _garageService.createNewGarage(garage.toJson(), _selectedImages);

      // Afficher un message de succès
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Garage ajouté avec succès!')),
      );
      Navigator.pop(context); // Fermer l'écran après ajout
    } catch (e) {
      // Gérer les erreurs ici
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de l\'ajout du garage: $e')),
      );
    } finally {
      setState(() {
        isLoading = false; // Arrêter le loader
      });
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
        child: ListView(
          children: [
            _buildTextField(_garageNameController, 'Nom du Garage'),
            _buildTextField(
                _responsibleNameController, 'Nom du Responsable du Garage'),
            _buildTextField(_technicianController, 'Nom du Technicien'),
            _buildTextField(_paysController, 'Pays'),
            _buildTextField(_villeController, 'Ville'),
            _buildTextField(_codePostalController, 'Code Postal'),
            _buildTextField(_addressController, 'Adresse du Garage'),
            _buildTextField(_languageController, 'Langue Utilisée'),
            _buildTextField(_phoneController, 'Téléphone'),
            _buildTextField(_siretController, 'SIRET'),
            _buildTextField(_sirenController, 'SIREN'),
            _buildTextField(_nifController, 'NIF'),
            _buildTextField(_statController, 'STAT'),
            _buildTextField(_specialityController, 'Spécialité'),
            _buildTextField(_bioController, 'Description'),
            _buildTextField(_certificationController, 'Certifications'),
            _buildTextField(_insuranceController, 'Assurances'),
            _buildTextField(_openingHoursController, 'Heures d\'Ouverture'),
            _buildTextField(_closeHoursController, 'Heures de Fermeture'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _selectImages,
              child: Text('Sélectionner des images'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : _submitGarage,
              child: isLoading
                  ? CircularProgressIndicator()
                  : Text('Ajouter le Garage'),
            ),
          ],
        ),
      ),
    );
  }

  // Méthode pour créer des champs de texte
  Widget _buildTextField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
    );
  }

  @override
  void dispose() {
    // Ne pas oublier de libérer les ressources
    _garageNameController.dispose();
    _siretController.dispose();
    _sirenController.dispose();
    _nifController.dispose();
    _bioController.dispose();
    _statController.dispose();
    _codePostalController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    _paysController.dispose();
    _villeController.dispose();
    _addressController.dispose();
    _languageController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _openingHoursController.dispose();
    _closeHoursController.dispose();
    _certificationController.dispose();
    _insuranceController.dispose();
    _technicianController.dispose();
    _responsibleNameController.dispose();
    _specialityController.dispose();
    super.dispose();
  }
}
