import 'dart:io';

import 'package:automoto/api/api_annonce.dart';
import 'package:automoto/screens/annonce/controller/controllers.dart';
import 'package:automoto/screens/annonce/step/animate/animated_step_content.dart';
import 'package:automoto/screens/annonce/step/annonce/description_annonce.dart';
import 'package:automoto/screens/annonce/step/validator/step_validation.dart';
import 'package:automoto/screens/annonce/step/vehicule/all_equipement.dart';
import 'package:automoto/screens/annonce/step/vehicule/consomation_vehicule.dart';
import 'package:automoto/screens/annonce/step/vehicule/infogeneralvehicul.dart';
import 'package:automoto/screens/annonce/step/vehicule/send_media_vehicule.dart';
import 'package:flutter/material.dart';
import 'package:automoto/screens/annonce/step/vehicule/other_infos_vehicule.dart';
import 'package:automoto/screens/annonce/step/vehicule/type_vehicule_step.dart';
import 'package:automoto/screens/annonce/step/annonce/annonce_step.dart';
import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/vehucle/add/select_brand_model.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CreateAnnonceScreen extends StatefulWidget {
  @override
  _CreateAnnonceScreenState createState() => _CreateAnnonceScreenState();
}

class _CreateAnnonceScreenState extends State<CreateAnnonceScreen> {
  int _currentStep = 0;
  bool isLoading = false; // Variable pour suivre l'état de chargement
  List<Map<String, String>> annonces = []; // Liste pour stocker les annonces
  final AnnonceApiService _apiAnnonce = AnnonceApiService();
  final GlobalKey<FormState> _formKeyStep1 = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKeyStep2 = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKeyStep3 = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKeyStep4 = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKeyStep5 = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKeyStep6 = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKeyStep7 = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKeyStep8 = GlobalKey<FormState>();

  String? _selectedType;
  String? selectedMarque, selectedBrandId, selectedModele;
  List<Step>? _steps;
  ValueNotifier<List<File>> imagesNotifier = ValueNotifier<List<File>>([]);
  late AnimationController _controller;
  @override
  void dispose() {
    imagesNotifier.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _steps = _generateSteps(); // Générer une seule fois.
  }

  List<Step> _generateSteps() {
    if (!mounted) return [];
    return [
      _buildStep(
        title: _buildStepTitle(Icons.description, 'Détails de l’Annonce', 0),
        content: AnnonceStep(
          titleController: FormControllers.getController('title'),
          indicateurPriceController:
              FormControllers.getController('indicateur_price'),
          typeVenderController: FormControllers.getController('type_de_vender'),
          transcationTypeController:
              FormControllers.getController('trasaction_type'),
          contredemandeTypeController:
              FormControllers.getController('contre_demande'),
          formKey: _formKeyStep1,
        ),
        isActive: _currentStep >= 0,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.category, 'Category', 1),
        content: TypeVehiculeStep(
          selectedType: _selectedType,
          onTypeSelected: (type) {
            setState(() {
              _selectedType = type;
            });
          },
          formKey: _formKeyStep2,
        ),
        isActive: _currentStep >= 1,
      ),
      _buildStep(
        title: _buildStepTitle(
            Icons.directions_car, 'Infos du Véhicule - Partie 1', 2),
        content: _buildVehicleDetails(),
        isActive: _currentStep >= 2,
      ),
      _buildStep(
        title: _buildStepTitle(
            Icons.car_repair, 'Infos du Véhicule - Partie 2', 3),
        content: OtherInfosVehicule(
            kilometrageController: FormControllers.getController('kilometrage'),
            numberPlaceController: FormControllers.getController('nbrPlace'),
            numberPrtController: FormControllers.getController('nbrePort'),
            puissanceController: FormControllers.getController('puissance_dni'),
            puissanceFiscalController:
                FormControllers.getController('puissance_fiscal'),
            permisController: FormControllers.getController('permis'),
            formKey: _formKeyStep4),
        isActive: _currentStep >= 3,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.speed, 'Infos du Véhicule - Partie 3', 4),
        content: ConsomationVehicule(
            consommationcontroller:
                FormControllers.getController('cosommation'),
            couleurExterieurController:
                FormControllers.getController('couleur_interieur'),
            couleurInterieurController:
                FormControllers.getController('couleur_exterieur'),
            typeVehiculeController:
                FormControllers.getController('type_vehicule'),
            niveauEquipementController:
                FormControllers.getController('niveu_equipement'),
            sellerieController: FormControllers.getController('selerie'),
            formKey: _formKeyStep5),
        isActive: _currentStep >= 4,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.build, 'Infos du Véhicule - Partie 4', 5),
        content: AllEquipement(
            onSelectionChanged: (selectedEquipments) {
              print(selectedEquipments);
            },
            critaireControllers: FormControllers.getController('crit_airs'),
            caracteristiqueController:
                FormControllers.getController('caracteristique'),
            etatVehiculeController:
                FormControllers.getController('etat_vehicule'),
            emissionC02Controller:
                FormControllers.getController('emission_c02'),
            valeurNeuveController:
                FormControllers.getController('valeur_neuve'),
            formKey: _formKeyStep6),
        isActive: _currentStep >= 5,
      ),
      _buildStep(
        title:
            _buildStepTitle(Icons.description, 'Description de l’Annonce', 6),
        content: DescriptionAnnonce(
            priceController: FormControllers.getController('price'),
            descriptionController: FormControllers.getController('description'),
            formKey: _formKeyStep7),
        isActive: _currentStep >= 6,
      ),
      _buildStep(
        title: _buildStepTitle(Icons.photo_album, 'Photos vehicule', 7),
        content: SendMediaVehicule(
            imagesController: imagesNotifier!, formKey: _formKeyStep8),
        isActive: _currentStep >= 7,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Créer une Annonce')),
      body: Stepper(
        type: StepperType.vertical,
        currentStep: _currentStep,
        onStepContinue: _handleStepContinue,
        onStepCancel: _handleStepCancel,
        steps: _generateSteps(),
        controlsBuilder: (context, details) {
          final isLastStep = _currentStep == (_generateSteps().length - 1);
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // "Retour" button with fade animation
              AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: _currentStep > 0 ? 1.0 : 0.0,
                child: TextButton(
                  onPressed: details.onStepCancel,
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.grey.shade500,
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  child: const Text("Retour"),
                ),
              ),
              Row(
                children: [
                  // Button animations using AnimatedSwitcher
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: isLastStep
                        ? ElevatedButton.icon(
                            key: const ValueKey("EnvoyerButton"),
                            onPressed: _submitForm,
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.orange.shade700,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            icon: const Icon(
                              Icons.send,
                              size: 18,
                              color: Colors.white,
                            ),
                            label: const Text(
                              "Envoyer",
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold),
                            ),
                          )
                        : ElevatedButton.icon(
                            key: const ValueKey("ContinuerButton"),
                            onPressed: details.onStepContinue,
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.blue.shade800,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            icon: const Icon(
                              Icons.arrow_forward,
                              size: 18,
                              color: Colors.white,
                            ),
                            label: const Text(
                              "Continuer",
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold),
                            ),
                          ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  void _handleStepContinue() {
    // Liste des clés de formulaire
    final formKeys = [
      _formKeyStep1,
      _formKeyStep2,
      _formKeyStep3,
      _formKeyStep4,
      _formKeyStep5,
      _formKeyStep6,
      _formKeyStep7,
      _formKeyStep8,
    ];

    // Liste des fonctions de validation pour chaque étape
    final validationFunctions = [
      () => validateStep1(
            FormControllers.getController('indicateur_price')?.text ?? '',
            FormControllers.getController('type_de_vender')?.text ?? '',
            FormControllers.getController('trasaction_type')?.text ?? '',
          ),
      () => validateStep2(_selectedType),
      () => validateStep3(selectedMarque, selectedModele),
      () => true,
      () => validateStep5(),
      () => validateStep6(),
      () => true,
      () => true,
    ];

    // Récupération de la clé de formulaire pour l'étape actuelle
    final currentFormKey =
        _currentStep < formKeys.length ? formKeys[_currentStep] : null;

    // Validation du formulaire pour l'étape actuelle
    if (currentFormKey != null && !currentFormKey.currentState!.validate()) {
      return;
    }

    // Validation de l'étape actuelle
    final isValid = _currentStep < validationFunctions.length
        ? validationFunctions[_currentStep]()
        : false;

    // Si la validation échoue, retourner sans continuer
    if (!isValid) {
      return;
    }

    // Passage à l'étape suivante ou soumission du formulaire
    if (_currentStep < _generateSteps().length - 1) {
      setState(() {
        _currentStep++;
      });
    } else {
      _submitForm(); // Soumettre à la dernière étape
    }
  }

  void _handleStepCancel() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  Step _buildStep(
      {required Widget title,
      required Widget content,
      required bool isActive}) {
    return Step(
      title: title,
      content: AnimatedStepContent(
        child: content,
        isVisible:
            isActive, // L'animation est déclenchée lorsque l'étape devient active
      ),
      isActive: isActive,
      state: isActive ? StepState.editing : StepState.indexed,
    );
  }

  Widget _buildStepTitle(IconData icon, String text, int index) {
    final isActive = _currentStep == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? Colors.green.withOpacity(0.1) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isActive ? Colors.green : Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: isActive ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              color: isActive ? Colors.green : Colors.grey,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  bool _validateForm() {
    return true;
  }

  Widget _buildVehicleDetails() {
    return Form(
      key: _formKeyStep3,
      child: Column(
        children: [
          CustomeFieldVehiculeAnnonce(
            controller: FormControllers.getController('immatriculation'),
            label: 'Numéro d’immatriculation',
            required: true,
            validator: (String? value) {
              if (value == null || value.trim().isEmpty) {
                return 'Veuillez entrer l\'immatriculation';
              }
              if (!RegExp(r'^[A-Z]{2}-\d{3}-[A-Z]{2}$')
                  .hasMatch(value.toUpperCase())) {
                return 'Format invalide. Exemple : AB-123-CD';
              }
              return null;
            },
          ),
          SizedBox(height: 5),
          SelectBrandModel(
            onBrandSelected: (marque) =>
                setState(() => selectedMarque = marque),
            onModelSelected: (modele) =>
                setState(() => selectedModele = modele),
            onBrandIdSelected: (id) => setState(() => selectedBrandId = id),
          ),
          const SizedBox(height: 15),
          Infogeneralvehicul(
            yearController: FormControllers.getController('year'),
            boiteVitessController:
                FormControllers.getController('boiteVitesse'),
            typedecarburantController:
                FormControllers.getController('type_de_carburant'),
            dateEncirculationController:
                FormControllers.getController('date_en_circulation'),
            controllerTechniqueController:
                FormControllers.getController('date_control_technique'),
          ),
        ],
      ),
    );
  }

  Future<void> _submitForm() async {
    final nouvelleAnnonce = {
      'indicateur_price':
          FormControllers.getController('indicateur_price')?.text ?? '',
      'description': FormControllers.getController('description')?.text ?? '',
      'trasaction_type':
          FormControllers.getController('trasaction_type')?.text ?? '',
      'type_de_vender':
          FormControllers.getController('type_de_vender')?.text ?? '',
      'title': FormControllers.getController('title')?.text ?? "",
      'price': FormControllers.getController('price')?.text ?? "",
      'garage_id': FormControllers.getController('price')?.text ?? "",
    };

    // Ajoutez la nouvelle annonce dans le tableau
    annonces.add(nouvelleAnnonce);

    final formData = {
      'immatriculation':
          FormControllers.getController('immatriculation')?.text ?? "",
      'vin': FormControllers.getController('vin')?.text ?? "",
      'kilometrage': FormControllers.getController('kilometrage')?.text ?? "",
      'nombre_de_place': FormControllers.getController('nbrPlace')?.text ?? "",
      'boite_de_vitesse':
          FormControllers.getController('boiteVitesse')?.text ?? "",
      'nombre_de_porte': FormControllers.getController('nbrePort')?.text ?? "",
      'annee': FormControllers.getController('year')?.text ?? "",
      'puissance': FormControllers.getController('puissance_dni')?.text ?? "",
      'puissance_fiscale':
          FormControllers.getController('puissance_fiscal')?.text ?? "",
      'type_carburant':
          FormControllers.getController('type_de_carburant')?.text ?? "",
      'consommation': FormControllers.getController('cosommation')?.text ?? "",
      'couleur_interieur':
          FormControllers.getController('couleur_interieur')?.text ?? "",
      'couleur_exterieur':
          FormControllers.getController('couleur_exterieur')?.text ?? "",
      'type_vehicule':
          FormControllers.getController('type_vehicule')?.text ?? "",
      'niveau_equipement':
          FormControllers.getController('niveu_equipement')?.text ?? "",
      'marque': selectedMarque,
      'modele': selectedModele,
      'model_id': selectedBrandId,
      'crit_airs': FormControllers.getController('crit_airs')?.text ?? "",
      'annonces': annonces,
      'valeur_neuve': FormControllers.getController('valeur_neuve')?.text ?? "",
      'etat_vehicule':
          FormControllers.getController('etat_vehicule')?.text ?? "",
    };

    try {
      // final response =
      await _apiAnnonce.sendAnnonce(formData, imagesNotifier.value);
      _clearFormControllers();
    } catch (e) {
      print("Erreur lors de l'envoi de l'annonce : $e");
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Résumé des informations"),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: formData.entries.map((entry) {
                return Text("${entry.key}: ${entry.value}");
              }).toList(),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  /// Méthode pour vider tous les contrôleurs
  void _clearFormControllers() {
    final controllerKeys = [
      'indicateur_price',
      'description',
      'trasaction_type',
      'type_de_vender',
      'title',
      'price',
      'garage_id',
      'immatriculation',
      'vin',
      'kilometrage',
      'nbrPlace',
      'boiteVitesse',
      'nbrePort',
      'year',
      'puissance_dni',
      'puissance_fiscal',
      'type_de_carburant',
      'cosommation',
      'couleur_interieur',
      'couleur_exterieur',
      'type_vehicule',
      'niveu_equipement',
      'crit_airs',
      'valeur_neuve'
    ];

    for (final key in controllerKeys) {
      FormControllers.getController(key)?.clear();
    }

    // Réinitialisation des valeurs sélectionnées
    selectedMarque = '';
    selectedModele = '';
    selectedBrandId = null;
    annonces.clear();
  }
}
