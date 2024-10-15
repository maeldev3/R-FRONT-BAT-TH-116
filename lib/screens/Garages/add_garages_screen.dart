// import 'dart:io'; // Importer le package pour utiliser File
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:automoto/services/Garages/garages_service.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter/foundation.dart' show kIsWeb;

// class AddGarageScreen extends StatefulWidget {
//   @override
//   _AddGarageScreenState createState() => _AddGarageScreenState();
// }

// class _AddGarageScreenState extends State<AddGarageScreen> {
//   final _garageService = GaragesService();
//   bool isLoading = false;

//   // Contrôleurs de texte
//   final TextEditingController _garageNameController = TextEditingController();
//   final TextEditingController _siretController = TextEditingController();
//   final TextEditingController _sirenController = TextEditingController();
//   final TextEditingController _nifController = TextEditingController();
//   final TextEditingController _bioController = TextEditingController();
//   final TextEditingController _statController = TextEditingController();
//   final TextEditingController _codePostalController = TextEditingController();
//   final TextEditingController _latitudeController = TextEditingController();
//   final TextEditingController _longitudeController = TextEditingController();
//   final TextEditingController _paysController = TextEditingController();
//   final TextEditingController _villeController = TextEditingController();
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _languageController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _openingHoursController = TextEditingController();
//   final TextEditingController _closeHoursController = TextEditingController();
//   final TextEditingController _certificationController =
//       TextEditingController();
//   final TextEditingController _insuranceController = TextEditingController();
//   final TextEditingController _technicianController = TextEditingController();
//   final TextEditingController _responsibleNameController =
//       TextEditingController();
//   final TextEditingController _specialityController = TextEditingController();
//   final bool _isActive = false;

//   // Liste pour stocker les images sélectionnées
//   List<File> _selectedImages = [];
//   final ImagePicker _picker = ImagePicker();

//   Future<void> _selectImages() async {
//     final List<XFile>? images = await _picker.pickMultiImage();
//     if (images != null) {
//       setState(() {
//         _selectedImages = images
//             .map((xfile) => File(xfile.path))
//             .toList(); // Conversion en File ici
//       });
//     }
//   }

//   Future<void> _submitGarage() async {
//     if (kIsWeb) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text(
//                 'Le téléversement d\'images n\'est pas supporté sur le Web.')),
//       );
//       return;
//     } else {
//       setState(() {
//         isLoading = true; // Afficher un loader pendant la soumission
//       });
//       // Validation des champs requis
//       if (_garageNameController.text.isEmpty || _paysController.text.isEmpty) {
//         print("MANDEHA");
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Veuillez remplir tous les champs requis.')),
//         );
//         setState(() {
//           isLoading = false; // Arrêter le loader
//         });
//         return;
//       }
//     }

//     try {
//       // Créer un objet Garage avec les données
//       Garage garage = Garage(
//         name: _garageNameController.text,
//         responsibleName: _responsibleNameController.text,
//         technician: _technicianController.text,
//         pays: _paysController.text,
//         ville: _villeController.text,
//         codePostal: _codePostalController.text,
//         address: _addressController.text,
//         languages: _languageController.text,
//         phone: _phoneController.text,
//         email: _emailController.text,
//         siret: _siretController.text,
//         siren: _sirenController.text,
//         nif: _nifController.text,
//         stat: _statController.text,
//         speciality: _specialityController.text,
//         bio: _bioController.text,
//         certifications: _certificationController.text,
//         insurance: _insuranceController.text,
//         openingHours: _openingHoursController.text,
//         closeHours: _closeHoursController.text,
//         is_active: _isActive,
//         images: [],
//       );

//       // Appeler le service pour ajouter le garage
//       await _garageService.createNewGarage(garage.toJson(), _selectedImages);

//       // Afficher un message de succès
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Garage ajouté avec succès!')),
//       );
//       Navigator.pop(context); // Fermer l'écran après ajout
//     } catch (e, stackTrace) {
//       // Gérer les erreurs ici
//       print('Erreur: $e');
//       print('Stack trace: $stackTrace');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Erreur lors de l\'ajout du garage: $e')),
//       );
//     } finally {
//       setState(() {
//         isLoading = false; // Arrêter le loader
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Ajouter un Garage'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             _buildTextField(_garageNameController, 'Nom du Garage'),
//             _buildTextField(
//                 _responsibleNameController, 'Nom du Responsable du Garage'),
//             _buildTextField(_technicianController, 'Nom du Technicien'),
//             _buildTextField(_paysController, 'Pays'),
//             _buildTextField(_villeController, 'Ville'),
//             _buildTextField(_codePostalController, 'Code Postal'),
//             _buildTextField(_addressController, 'Adresse du Garage'),
//             _buildTextField(_languageController, 'Langue Utilisée'),
//             _buildTextField(_phoneController, 'Téléphone'),
//             _buildTextField(_siretController, 'SIRET'),
//             _buildTextField(_sirenController, 'SIREN'),
//             _buildTextField(_nifController, 'NIF'),
//             _buildTextField(_statController, 'STAT'),
//             _buildTextField(_specialityController, 'Spécialité'),
//             _buildTextField(_bioController, 'Description'),
//             _buildTextField(_certificationController, 'Certifications'),
//             _buildTextField(_insuranceController, 'Assurances'),
//             _buildTextField(_openingHoursController, 'Heures d\'Ouverture'),
//             _buildTextField(_closeHoursController, 'Heures de Fermeture'),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _selectImages,
//               child: Text('Sélectionner des images'),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: isLoading ? null : _submitGarage,
//               child: isLoading
//                   ? CircularProgressIndicator()
//                   : Text('Ajouter le Garage'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Méthode pour créer des champs de texte
//   Widget _buildTextField(TextEditingController controller, String label) {
//     return TextField(
//       controller: controller,
//       decoration: InputDecoration(labelText: label),
//     );
//   }

//   @override
//   void dispose() {
//     _garageNameController.dispose();
//     _siretController.dispose();
//     _sirenController.dispose();
//     _nifController.dispose();
//     _bioController.dispose();
//     _statController.dispose();
//     _codePostalController.dispose();
//     _latitudeController.dispose();
//     _longitudeController.dispose();
//     _paysController.dispose();
//     _villeController.dispose();
//     _addressController.dispose();
//     _languageController.dispose();
//     _phoneController.dispose();
//     _emailController.dispose();
//     _openingHoursController.dispose();
//     _closeHoursController.dispose();
//     _certificationController.dispose();
//     _insuranceController.dispose();
//     _technicianController.dispose();
//     _responsibleNameController.dispose();
//     _specialityController.dispose();
//     super.dispose();
//   }
// }

// import 'dart:io';
// import 'package:automoto/main.dart';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:automoto/models/images/images_model.dart';
// import 'package:automoto/repositories/garages_repository.dart';
// import 'package:automoto/services/Garages/garages_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:image_picker/image_picker.dart';

// class AddGarageScreen extends StatefulWidget {
//   @override
//   _AddGaragePageState createState() => _AddGaragePageState();
// }

// class _AddGaragePageState extends State<AddGarageScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final GaragesService _garageService = GaragesService();
//   final _garageRepository = GaragesRepository();
//   final ImagePicker _picker = ImagePicker();
//   List<File> _selectedImages = [];
//   bool isLoading = false;

//   // Les contrôleurs pour capturer les données des champs
//   final TextEditingController _garageNameController = TextEditingController();
//   final TextEditingController _siretController = TextEditingController();
//   final TextEditingController _sirenController = TextEditingController();
//   final TextEditingController _nifController = TextEditingController();
//   final TextEditingController _bioController = TextEditingController();
//   final TextEditingController _statController = TextEditingController();
//   final TextEditingController _codePostalController = TextEditingController();
//   final TextEditingController _latitudeController = TextEditingController();
//   final TextEditingController _longitudeController = TextEditingController();
//   final TextEditingController _paysController = TextEditingController();
//   final TextEditingController _villeController = TextEditingController();
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _languageController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _openingHoursController = TextEditingController();
//   final TextEditingController _closeHoursController = TextEditingController();
//   final TextEditingController _certificationController =
//       TextEditingController();
//   final TextEditingController _insurranceController = TextEditingController();
//   final TextEditingController _technicianController = TextEditingController();
//   final TextEditingController _responsibleNameController =
//       TextEditingController();
//   final TextEditingController _specialityController = TextEditingController();
//   final TextEditingController _establishmentDate = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//   }

//   Future<void> _requestPermissions() async {
//     final cameraStatus = await Permission.camera.status;
//     final storageStatus = await Permission.storage.status;

//     if (!cameraStatus.isGranted) {
//       await Permission.camera.request();
//     }

//     if (!storageStatus.isGranted) {
//       await Permission.storage.request();
//     }
//   }

//   // Fonction pour sélectionner une image depuis la galerie
//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImages.add(File(pickedFile.path));
//       });
//     }
//   }

//   Future<void> _captureImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImages.add(File(pickedFile.path));
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Ajouter un Garage'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             TextField(
//               controller: _garageNameController,
//               decoration: InputDecoration(labelText: 'Nom du Garage'),
//             ),
//             TextField(
//               controller: _responsibleNameController,
//               decoration:
//                   InputDecoration(labelText: 'Nom du Responsable du Garage'),
//             ),
//             TextField(
//               controller: _technicianController,
//               decoration: InputDecoration(
//                   labelText: 'Nom du Technicien responsable du Garage'),
//             ),
//             TextField(
//               controller: _paysController,
//               decoration: InputDecoration(labelText: 'Pays'),
//             ),
//             TextField(
//               controller: _villeController,
//               decoration: InputDecoration(labelText: 'Ville'),
//             ),
//             TextField(
//               controller: _codePostalController,
//               decoration: InputDecoration(labelText: 'Code Postal'),
//             ),
//             TextField(
//               controller: _addressController,
//               decoration: InputDecoration(labelText: 'Adresse du Garage'),
//             ),
//             TextField(
//               controller: _languageController,
//               decoration: InputDecoration(labelText: 'Language Utilisé'),
//             ),
//             TextField(
//               controller: _phoneController,
//               decoration: InputDecoration(labelText: 'Télephone'),
//             ),
//             TextField(
//               controller: _siretController,
//               decoration: InputDecoration(labelText: 'SIRET'),
//             ),
//             TextField(
//               controller: _sirenController,
//               decoration: InputDecoration(labelText: 'SIREN'),
//             ),
//             TextField(
//               controller: _nifController,
//               decoration: InputDecoration(labelText: 'NIF'),
//             ),
//             TextField(
//               controller: _statController,
//               decoration: InputDecoration(labelText: 'STAT'),
//             ),
//             TextField(
//               controller: _emailController,
//               decoration: InputDecoration(labelText: 'E-mail du Garage'),
//             ),
//             TextField(
//               controller: _specialityController,
//               decoration: InputDecoration(labelText: 'Spécialité'),
//             ),
//             TextField(
//               controller: _establishmentDate,
//               decoration: InputDecoration(labelText: 'Date de Création'),
//             ),
//             TextField(
//               controller: _openingHoursController,
//               decoration: InputDecoration(labelText: 'Heure Ouverture'),
//             ),
//             TextField(
//               controller: _closeHoursController,
//               decoration: InputDecoration(labelText: 'Heure de fermeture'),
//             ),
//             TextField(
//               controller: _bioController,
//               decoration: InputDecoration(labelText: 'Biographie du Garage'),
//             ),
//             TextField(
//               controller: _certificationController,
//               decoration: InputDecoration(labelText: 'Certification'),
//             ),
//             TextField(
//               controller: _insurranceController,
//               decoration: InputDecoration(labelText: 'Assurance'),
//             ),
//             // Ajoutez d'autres TextField ici pour tous les autres champs...
//             ElevatedButton(
//               onPressed: _pickImage,
//               child: Text('Sélectionner des images'),
//             ),
//             SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: _submitGarage,
//               child: Text('Soumettre'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     TextInputType? inputType,
//     List<TextInputFormatter>? inputFormatters,
//     String? Function(String?)? validator,
//     int? maxLines, // Paramètre pour le nombre maximum de lignes
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: inputType,
//         inputFormatters: inputFormatters,
//         maxLines: maxLines ?? 1, // Définit le nombre de lignes, par défaut 1
//         decoration: InputDecoration(
//           labelText: label,
//           filled: true,
//           fillColor: Colors.grey[100],
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide.none,
//           ),
//           contentPadding:
//               EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
//         ),
//         validator: validator ??
//             (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Veuillez entrer $label';
//               }
//               return null;
//             },
//       ),
//     );
//   }

//   // Fonction pour soumettre le formulaire
//   Future<void> _submitGarage() async {
//     print("GAGAGAGAGAGA");
//     if (_formKey.currentState?.validate() ?? false) {
//       final garage = Garage(
//         name: _garageNameController.text,
//         siret: _siretController.text,
//         siren: _sirenController.text,
//         nif: _nifController.text,
//         bio: _bioController.text,
//         stat: _statController.text,
//         codePostal: _codePostalController.text,
//         latitude: double.tryParse(_latitudeController.text),
//         longitude: double.tryParse(_longitudeController.text),
//         ville: _villeController.text,
//         address: _addressController.text,
//         phone: _phoneController.text,
//         email: _emailController.text,
//         openingHours: _openingHoursController.text,
//         closeHours: _closeHoursController.text,
//         technician: _technicianController.text,
//         responsibleName: _responsibleNameController.text,
//         speciality: _specialityController.text,
//         pays: _paysController.text, // Exemple
//         establishment_date: DateTime.now(), // Exemple
//         // establishmentDate: DateTime.now(), // Exemple
//         certifications: 'ISO 9001', // Exemple
//         insurance: 'AXA', // Exemple
//         languages: 'Français, Anglais', // Exemple
//         is_active: true,

//         images:
//             _selectedImages.map((file) => GarageImage(url: file.path)).toList(),
//       );
//       try {
//         await _garageRepository.createGarage(garage, _selectedImages);
//         Fluttertoast.showToast(
//           msg: "Garage ajouté avec succès !",
//           toastLength: Toast.LENGTH_SHORT,
//           gravity: ToastGravity.BOTTOM,
//           backgroundColor: Colors.black54,
//           textColor: Colors.white,
//           fontSize: 16.0,
//         );
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => HomeScreen(),
//           ),
//         );

//         _formKey.currentState?.reset();
//         setState(() {
//           _selectedImages.clear(); // Reset la liste des images
//         });
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Erreur lors de l\'ajout du Garage: $e')),
//         );
//       }
//     }
//   }
// }

// import 'dart:io';
// import 'package:automoto/main.dart';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:automoto/models/images/images_model.dart';
// import 'package:automoto/repositories/garages_repository.dart';
// import 'package:automoto/services/Garages/garages_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:image_picker/image_picker.dart';

// class AddGarageScreen extends StatefulWidget {
//   @override
//   _AddGaragePageState createState() => _AddGaragePageState();
// }

// class _AddGaragePageState extends State<AddGarageScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final GaragesService _garageService = GaragesService();
//   final _garageRepository = GaragesRepository();
//   final ImagePicker _picker = ImagePicker();
//   List<File> _selectedImages = [];
//   bool isLoading = false;

//   // Les contrôleurs pour capturer les données des champs
//   final TextEditingController _garageNameController = TextEditingController();
//   final TextEditingController _siretController = TextEditingController();
//   final TextEditingController _sirenController = TextEditingController();
//   final TextEditingController _nifController = TextEditingController();
//   final TextEditingController _bioController = TextEditingController();
//   final TextEditingController _statController = TextEditingController();
//   final TextEditingController _codePostalController = TextEditingController();
//   final TextEditingController _latitudeController = TextEditingController();
//   final TextEditingController _longitudeController = TextEditingController();
//   final TextEditingController _paysController = TextEditingController();
//   final TextEditingController _villeController = TextEditingController();
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _languageController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _openingHoursController = TextEditingController();
//   final TextEditingController _closeHoursController = TextEditingController();
//   final TextEditingController _certificationController =
//       TextEditingController();
//   final TextEditingController _insurranceController = TextEditingController();
//   final TextEditingController _technicianController = TextEditingController();
//   final TextEditingController _responsibleNameController =
//       TextEditingController();
//   final TextEditingController _specialityController = TextEditingController();
//   final TextEditingController _establishmentDateController =
//       TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//   }

//   Future<void> _requestPermissions() async {
//     final cameraStatus = await Permission.camera.status;
//     final storageStatus = await Permission.storage.status;

//     if (!cameraStatus.isGranted) {
//       await Permission.camera.request();
//     }

//     if (!storageStatus.isGranted) {
//       await Permission.storage.request();
//     }
//   }

//   // Fonction pour sélectionner une image depuis la galerie
//   Future<void> _pickImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImages.add(File(pickedFile.path));
//       });
//     }
//   }

//   Future<void> _captureImage() async {
//     final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImages.add(File(pickedFile.path));
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Ajouter un Garage'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               _buildTextField(
//                   controller: _garageNameController, label: 'Nom du Garage'),
//               _buildTextField(
//                   controller: _responsibleNameController,
//                   label: 'Nom du Responsable'),
//               _buildTextField(
//                   controller: _technicianController,
//                   label: 'Nom du Technicien'),
//               _buildTextField(controller: _paysController, label: 'Pays'),
//               _buildTextField(controller: _villeController, label: 'Ville'),
//               _buildTextField(
//                   controller: _codePostalController, label: 'Code Postal'),
//               _buildTextField(controller: _addressController, label: 'Adresse'),
//               _buildTextField(
//                   controller: _languageController, label: 'Langue Utilisée'),
//               _buildTextField(
//                   controller: _phoneController,
//                   label: 'Téléphone',
//                   inputType: TextInputType.phone),
//               _buildTextField(controller: _siretController, label: 'SIRET'),
//               _buildTextField(controller: _sirenController, label: 'SIREN'),
//               _buildTextField(controller: _nifController, label: 'NIF'),
//               _buildTextField(controller: _statController, label: 'STAT'),
//               _buildTextField(
//                   controller: _emailController,
//                   label: 'E-mail',
//                   inputType: TextInputType.emailAddress),
//               _buildTextField(
//                   controller: _specialityController, label: 'Spécialité'),
//               _buildTextField(
//                   controller: _establishmentDateController,
//                   label: 'Date de Création',
//                   inputType: TextInputType.datetime),
//               _buildTextField(
//                   controller: _openingHoursController,
//                   label: 'Heure d\'Ouverture'),
//               _buildTextField(
//                   controller: _closeHoursController,
//                   label: 'Heure de Fermeture'),
//               _buildTextField(
//                   controller: _bioController, label: 'Biographie', maxLines: 3),
//               _buildTextField(
//                   controller: _certificationController,
//                   label: 'Certifications'),
//               _buildTextField(
//                   controller: _insurranceController, label: 'Assurance'),

//               SizedBox(
//                 height: 20,
//               ),
//               _selectedImages.isNotEmpty
//                   ? GridView.builder(
//                       shrinkWrap: true,
//                       physics: NeverScrollableScrollPhysics(),
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                         crossAxisCount: 3, // 3 images par ligne
//                         crossAxisSpacing: 10,
//                         mainAxisSpacing: 10,
//                       ),
//                       itemCount: _selectedImages.length,
//                       itemBuilder: (context, index) {
//                         return ClipRRect(
//                           borderRadius: BorderRadius.circular(10),
//                           child: Image.file(
//                             _selectedImages[index],
//                             fit: BoxFit.cover,
//                           ),
//                         );
//                       },
//                     )
//                   : Text('Aucune image sélectionnée.',
//                       style: TextStyle(color: Colors.grey)),
//               SizedBox(height: 20),

//               // Buttons for picking and capturing images
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blueAccent,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8)),
//                     ),
//                     icon: Icon(Icons.photo_library, color: Colors.white),
//                     label:
//                         Text('Galerie', style: TextStyle(color: Colors.white)),
//                     onPressed: _pickImage,
//                   ),
//                   ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blueAccent,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8)),
//                     ),
//                     icon: Icon(Icons.camera_alt, color: Colors.white),
//                     label:
//                         Text('Caméra', style: TextStyle(color: Colors.white)),
//                     onPressed: _captureImage,
//                   ),
//                 ],
//               ),

//               // ElevatedButton(
//               //   onPressed: _pickImage,
//               //   child: Text('Sélectionner des images'),
//               // ),
//               SizedBox(height: 10),
//               ElevatedButton(
//                 onPressed: _submitGarage,
//                 child: Text('Soumettre'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     TextInputType? inputType,
//     List<TextInputFormatter>? inputFormatters,
//     String? Function(String?)? validator,
//     int? maxLines,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: inputType,
//         inputFormatters: inputFormatters,
//         maxLines: maxLines ?? 1,
//         decoration: InputDecoration(
//           labelText: label,
//           filled: true,
//           fillColor: Colors.grey[100],
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide.none,
//           ),
//           contentPadding:
//               EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
//         ),
//         validator: validator ??
//             (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Veuillez entrer $label';
//               }
//               return null;
//             },
//       ),
//     );
//   }

//   // Fonction pour soumettre le formulaire
//   Future<void> _submitGarage() async {
//     if (_selectedImages.isEmpty) {
//       Fluttertoast.showToast(
//         msg: "Veuillez sélectionner au moins une image.",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM,
//         backgroundColor: Colors.redAccent,
//         textColor: Colors.white,
//       );
//       return;
//     }

//     if (_formKey.currentState?.validate() ?? false) {
//       final garage = Garage(
//         name: _garageNameController.text,
//         siret: _siretController.text,
//         siren: _sirenController.text,
//         nif: _nifController.text,
//         bio: _bioController.text,
//         stat: _statController.text,
//         codePostal: _codePostalController.text,
//         latitude: double.tryParse(_latitudeController.text),
//         longitude: double.tryParse(_longitudeController.text),
//         ville: _villeController.text,
//         address: _addressController.text,
//         phone: _phoneController.text,
//         email: _emailController.text,
//         openingHours: _openingHoursController.text,
//         closeHours: _closeHoursController.text,
//         technician: _technicianController.text,
//         responsibleName: _responsibleNameController.text,
//         speciality: _specialityController.text,
//         pays: _paysController.text,
//         establishment_date: DateTime.parse(_establishmentDateController.text),
//         certifications: _certificationController.text,
//         insurance: _insurranceController.text,
//         languages: _languageController.text,
//         is_active: true,
//         images:
//             _selectedImages.map((file) => GarageImage(url: file.path)).toList(),
//       );

//       try {
//         await _garageRepository.createGarage(garage, _selectedImages);
//         Fluttertoast.showToast(
//           msg: "Garage ajouté avec succès !",
//           toastLength: Toast.LENGTH_SHORT,
//           gravity: ToastGravity.BOTTOM,
//           backgroundColor: Colors.black54,
//           textColor: Colors.white,
//           fontSize: 16.0,
//         );
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => HomeScreen(),
//           ),
//         );

//         _formKey.currentState?.reset();
//         setState(() {
//           _selectedImages.clear(); // Reset la liste des images
//         });
//       } catch (e) {
//         print(e);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Erreur lors de l\'ajout du Garage: $e')),
//         );
//       }
//     }
//   }
// }

import 'dart:io';
import 'package:automoto/main.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/images/images_model.dart';
import 'package:automoto/repositories/garages_repository.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart'; // Import pour formater la date

class AddGarageScreen extends StatefulWidget {
  @override
  _AddGaragePageState createState() => _AddGaragePageState();
}

class _AddGaragePageState extends State<AddGarageScreen> {
  final _formKey = GlobalKey<FormState>();
  final GaragesService _garageService = GaragesService();
  final _garageRepository = GaragesRepository();
  final ImagePicker _picker = ImagePicker();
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

  @override
  void initState() {
    super.initState();
    _requestPermissions();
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
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      setState(() {
        _establishmentDateController.text =
            DateFormat('yyyy-MM-dd').format(pickedDate); // Formater la date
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
              _buildTextField(controller: _paysController, label: 'Pays'),
              _buildTextField(controller: _villeController, label: 'Ville'),
              _buildTextField(
                  controller: _codePostalController, label: 'Code Postal'),
              _buildTextField(controller: _addressController, label: 'Adresse'),
              _buildTextField(
                  controller: _languageController, label: 'Langue Utilisée'),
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
              _buildTextField(
                  controller: _specialityController, label: 'Spécialité'),

              // Utilisation d'un champ de saisie non éditable pour la date, avec un bouton pour le sélecteur
              GestureDetector(
                onTap: () => _selectDate(context),
                child: AbsorbPointer(
                  child: _buildTextField(
                    controller: _establishmentDateController,
                    label: 'Date de Création',
                    inputType: TextInputType.datetime,
                  ),
                ),
              ),

              _buildTextField(
                  controller: _openingHoursController,
                  label: 'Heure d\'Ouverture'),
              _buildTextField(
                  controller: _closeHoursController,
                  label: 'Heure de Fermeture'),
              _buildTextField(
                  controller: _bioController, label: 'Biographie', maxLines: 3),
              _buildTextField(
                  controller: _certificationController,
                  label: 'Certifications'),
              _buildTextField(
                  controller: _insuranceController,
                  label: 'Assurance'), // Corrected spelling

              // Rendu des images sélectionnées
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
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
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
        languages: _languageController.text,
        ville: _villeController.text,
        address: _addressController.text,
        phone: _phoneController.text,
        email: _emailController.text,
        openingHours: _openingHoursController.text,
        closeHours: _closeHoursController.text,
        technician: _technicianController.text,
        responsibleName: _responsibleNameController.text,
        speciality: _specialityController.text,
        pays: _paysController.text,
        certifications: _certificationController.text,
        insurance: _insuranceController.text,
        is_active: true,
        images:
            _selectedImages.map((file) => GarageImage(url: file.path)).toList(),
      );

      try {
        await _garageRepository.createGarage(garage, _selectedImages);
        print("TONGAGAGAAGGA");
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
        print("Error details: ${e.toString()}");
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
