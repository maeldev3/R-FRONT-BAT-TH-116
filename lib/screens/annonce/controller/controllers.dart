import 'package:flutter/widgets.dart';

class FormControllers {
  static final Map<String, TextEditingController> controllers = {
    'immatriculation': TextEditingController(),
    'vin': TextEditingController(),
    'moteur': TextEditingController(),
    'kilometrage': TextEditingController(),
    'title': TextEditingController(),
    'price': TextEditingController(),
    'typePort': TextEditingController(),
    'puissanceFiscal': TextEditingController(),
    'nbrPlace': TextEditingController(),
    'boiteVitesse': TextEditingController(),
    'nbrePort': TextEditingController(),
    'year': TextEditingController(),
    'puissance_dni': TextEditingController(),
    'puissance_fiscal': TextEditingController(),
    'type_de_carburant': TextEditingController(),
    'cosommation': TextEditingController(),
    'couleur_interieur': TextEditingController(),
    'couleur_exterieur': TextEditingController(),
    'type_vehicule': TextEditingController(),
    'niveu_equipement': TextEditingController(),
    'description': TextEditingController(),
    'indicateur_price': TextEditingController(),
    'type_de_vender': TextEditingController(),
    'trasaction_type': TextEditingController(),
    'garage_id': TextEditingController(),
    'crit_airs': TextEditingController(),
    'selerie': TextEditingController(),
    'date_en_circulation': TextEditingController(),
    'date_control_technique': TextEditingController(),
    'permis': TextEditingController(),
    'caracteristique': TextEditingController(),
    'etat_vehicule': TextEditingController(),
    'emission_c02': TextEditingController(),
    'contre_demande': TextEditingController(),
  };

  // Pour accéder à un contrôleur spécifique :
  static TextEditingController getController(String key) {
    return controllers[key] ?? TextEditingController();
  }

  // Pour libérer les ressources lors de la suppression du formulaire
  static void disposeControllers() {
    controllers.values.forEach((controller) => controller.dispose());
  }
}




// List<Step> _generateSteps() {
//   return [
//     _buildStep(
//       title: _buildStepTitle(Icons.description, 'Détails de l’Annonce', 0),
//       content: AnnonceStep(
//         titleController: _controllers['title']!,
//         indicateurPriceController: _controllers['indicateur_price']!,
//         typeVenderController: _controllers['type_de_vender']!,
//         transcationTypeController: _controllers['trasaction_type']!,
//         contredemandeTypeController: _controllers['contre_demande']!,
//         formKey: _formKeyStep1,
//       ),
//       isActive: _currentStep >= 0,
//     ),

//     _buildStep(
//       title: _buildStepTitle(Icons.category, 'Category', 1),
//       content: TypeVehiculeStep(
//         selectedType: _selectedType,
//         onTypeSelected: (type) {
//           setState(() {
//             _selectedType = type;
//           });
//         },
//         formKey: _formKeyStep2,
//       ),
//       isActive: _currentStep >= 1,
//     ),
//     _buildStep(
//       title: _buildStepTitle(
//           Icons.directions_car, 'Infos du Véhicule - Partie 1', 2),
//       content: _buildVehicleDetails(),
//       isActive: _currentStep >= 2,
//     ),
//     _buildStep(
//       title:
//           _buildStepTitle(Icons.car_repair, 'Infos du Véhicule - Partie 2', 3),
//       content: OtherInfosVehicule(
//         kilometrageController: _controllers['kilometrage']!,
//         numberPlaceController: _controllers['nbrPlace']!,
//         numberPrtController: _controllers['nbrePort']!,
//         puissanceController: _controllers['puissance_dni']!,
//         puissanceFiscalController: _controllers['puissance_fiscal']!,
//         permisController: _controllers['permis']!,
//       ),
//       isActive: _currentStep >= 3,
//     ),
//     _buildStep(
//       title: _buildStepTitle(Icons.speed, 'Infos du Véhicule - Partie 3', 4),
//       content: ConsomationVehicule(
//         consommationcontroller: _controllers['cosommation']!,
//         couleurExterieurController: _controllers['couleur_interieur']!,
//         couleurInterieurController: _controllers['couleur_exterieur']!,
//         typeVehiculeController: _controllers['type_vehicule']!,
//         niveauEquipementController: _controllers['niveu_equipement']!,
//         sellerieController: _controllers['selerie']!,
//       ),
//       isActive: _currentStep >= 4,
//     ),
//     _buildStep(
//       title: _buildStepTitle(Icons.build, 'Infos du Véhicule - Partie 4', 5),
//       content: AllEquipement(
//         onSelectionChanged: (selectedEquipments) {
//           print(selectedEquipments);
//         },
//         critaireControllers: _controllers['crit_airs']!,
//         caracteristiqueController: _controllers['caracteristique']!,
//         etatVehiculeController: _controllers['etat_vehicule']!,
//         emissionC02Controller: _controllers['emission_c02']!,
//       ),
//       isActive: _currentStep >= 5,
//     ),

//     _buildStep(
//       title: _buildStepTitle(Icons.description, 'Descrition de l’Annonce', 6),
//       content: DescriptionAnnonce(
//         // titleController: _controllers['title']!,
//         priceController: _controllers['price']!,
//         // indicateurPriceController: _controllers['indicateur_price']!,
//         descriptionController: _controllers['description']!,
//         transcationTypeController: _controllers['trasaction_type']!,
//         // typeVenderController: _controllers['type_de_vender']!
//       ),
//       isActive: _currentStep >= 6,
//     ),

//     // _buildStep(
//     //   title: _buildStepTitle(Icons.map, 'Localisation', 7),
//     //   content: MapAddressPicker(), // Ajoutez votre composant ici
//     //   isActive: _currentStep >= 6,
//     // ),
//   ];
// }
