import 'package:automoto/api/api_annonce.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/vehicle.dart';
import 'package:automoto/repositories/annonce_repository.dart';
import 'package:automoto/repositories/garages_repository.dart';
import 'package:automoto/repositories/vehicle_repository.dart';
import 'package:automoto/screens/annonce/list_annonce_screen.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:automoto/widgets/annonce/mygarage.dart';
import 'package:automoto/widgets/annonce/type_model.dart';
import 'package:flutter/material.dart';
import 'package:automoto/models/annonce.dart';
import 'package:automoto/widgets/annonce/type_trasaction_modal.dart';
import 'package:automoto/widgets/annonce/vehicle_type_modal.dart';
import 'package:automoto/widgets/annonce/text_form_field.dart'; // Assuming you have a custom widget for text form fields
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart'; // For formatting dates

class AddAnnonceForme extends StatefulWidget {
  @override
  _AddAnnonceFormState createState() => _AddAnnonceFormState();
}

class _AddAnnonceFormState extends State<AddAnnonceForme> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _exchangeItemController = TextEditingController();
  final TextEditingController _automotoIdController = TextEditingController();
  final TextEditingController _garageIdController = TextEditingController();
  final VehicleRepository vehicleRepository = VehicleRepository();
  final GaragesRepository garageRepository = GaragesRepository();
  // final AnnonceRepository annonceRepository = AnnonceRepository();
  final AnnonceRepository annonceRepository =
      AnnonceRepository(apiService: AnnonceApiService());

  bool _isSold = false; // Sold status
  bool _isExchanged = false; // Exchange status
  bool _isDeposited = false; // Deposit status
  DateTime? _datePublication; // Publication date
  DateTime? _dateExpiration; // Expiration date

  String? _transactionType = 'Vente';
  String? _TypeModel = 'Vehicule';
  String? _vehicleType; // Vehicle type (e.g., Voiture, Moto)
  String? _GarageType;
  List<Vehicule> vehicles = [];
  List<Garage> mygarages = [];

  Map<String, dynamic>? currentUser;
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    fetchVehicles();
    fetchMyGarages();
    _loadUserInfo();
  }

  void fetchVehicles() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Vehicule> fetchedVehicles =
          await vehicleRepository.fetchVehiclesunchecked();
      setState(() {
        vehicles = fetchedVehicles;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Erreur lors du chargement des véhicules uncheched : $error'),
        ),
      );
    }
  }

  void fetchMyGarages() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Garage> fetchedMyGarages = await garageRepository.myGarages();
      setState(() {
        mygarages = fetchedMyGarages;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        // isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('Erreur lors du chargement des garages uncheched : $error'),
        ),
      );
    }
  }

  Future<void> _loadUserInfo() async {
    try {
      final authService =
          AuthService(); // Assurez-vous que cette classe est bien définie
      final user = await authService.getUser();
      setState(() {
        currentUser = user; // Met à jour l'état avec l'utilisateur chargé
        print('currentUser ${currentUser!['type_compte']}');
      });
    } catch (error) {
      debugPrint(
          "Erreur lors du chargement des informations utilisateur : $error");
    }
  }

  void _showTransactionTypeModal() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return TransactionTypeModal(
          transactionType: _transactionType!,
          onTransactionTypeSelected: (String selectedType) {
            setState(() {
              _transactionType = selectedType;
            });
          },
        );
      },
    );
  }

  void _showTypeautomotoModal() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return TypemodelModal(
          TypeModel: _TypeModel!,
          onTypeSelected: (String selectedType) {
            setState(() {
              _TypeModel = selectedType;
            });
          },
        );
      },
    );
  }

  void _showVehicleTypeModal() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return VehicleTypeModal(
          vehicles: vehicles,
          isLoading: isLoading,
          onSelectVehicle: (vehicle) {
            setState(() {
              // Concatenate marque, modele, and annee and update the input
              _vehicleType =
                  '${vehicle.marque ?? 'Marque inconnue'} ${vehicle.modele ?? 'Véhicule sans nom'} (${vehicle.annee ?? 'Année inconnue'})';
              _automotoIdController.text =
                  vehicle.id.toString(); // Store the automoto_id
            });
            Navigator.pop(context); // Close modal
          },
        );
      },
    );
  }

  void _showGarageTypeModal() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return GarageTypeModal(
          garages: mygarages,
          isLoading: isLoading,
          onSelectGarage: (garage) {
            setState(() {
              // Concatenate marque, modele, and annee and update the input
              _GarageType =
                  '${garage!.name ?? ''} ${garage!.siret ?? ''} (${garage.siren ?? ''})';
              _garageIdController.text = garage.id.toString();
            });
            Navigator.pop(context);
          },
        );
      },
    );
  }

  void _submitForm() async {
    if (_automotoIdController.text.isEmpty) {
      Fluttertoast.showToast(
        msg: "Veuillez sélectionner un véhicule",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      return;
    }

    // Valider si la date de publication est sélectionnée
    if (_datePublication == null) {
      Fluttertoast.showToast(
        msg: "Veuillez sélectionner une date de publication",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      return;
    }

    // Valider si la date d'expiration est sélectionnée
    if (_dateExpiration == null) {
      Fluttertoast.showToast(
        msg: "Veuillez sélectionner une date d'expiration",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
      return;
    }

    // Vérifier que la date de publication est antérieure à la date d'expiration
    if (_datePublication!.isAfter(_dateExpiration!)) {
      Fluttertoast.showToast(
        msg:
            "La date de publication ne peut pas être après la date d'expiration",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3, // Durée pour iOS et Web
      );
      return;
    }

    // Si tous les champs sont valides, valider les autres champs
    if (_formKey.currentState!.validate()) {
      try {
        // Récupérer les données du formulaire
        final automotoId = _automotoIdController.text.isNotEmpty
            ? int.parse(_automotoIdController.text)
            : null;
        // final garageId = int.parse(_garageIdController.text);
        final garageId = _garageIdController.text.isNotEmpty
            ? int.tryParse(_garageIdController.text)
            : null;

        final title = _titleController.text;
        final description = _descriptionController.text;
        final price = _priceController.text.isNotEmpty
            ? double.parse(_priceController.text)
            : null;
        final exchangeItem = _exchangeItemController.text;
        final transactionType = _transactionType!;
        final type = _TypeModel!;
        final datePublication =
            _datePublication != null ? _datePublication!.toIso8601String() : '';
        final dateExpiration =
            _dateExpiration != null ? _dateExpiration!.toIso8601String() : '';

        // Créer une instance de l'objet Annonce
        final annonce = Annonce(
            id: 0, // Création d'une nouvelle annonce
            title: title,
            description: description,
            price: price,
            transactionType: transactionType,
            type: type,
            exchangeItem: exchangeItem,
            isSold: _isSold,
            isExchanged: _isExchanged,
            isDeposited: _isDeposited,
            automoto_id: automotoId,
            datePublication: datePublication.isNotEmpty
                ? DateTime.parse(datePublication)
                : null,
            dateExpiration: dateExpiration.isNotEmpty
                ? DateTime.parse(dateExpiration)
                : null,
            isActive: true, // Annonce activée par défaut
            garage_id: garageId);

        // Envoyer l'annonce au dépôt pour création
        await annonceRepository.createAnnonce(annonce);

        // Afficher un message de succès
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Annonce soumise avec succès!')),
        );

        // Réinitialiser le formulaire après la soumission
        _formKey.currentState!.reset();
        // Navigator.of(context).pushReplacement(
        //   MaterialPageRoute(builder: (context) => AnnonceListScreen()),
        // );
      } catch (error) {
        // Gérer les erreurs pendant la soumission
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur lors de la soumission: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Formulaire d'Annonce")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              CustomTextFormField(
                controller: _titleController,
                labelText: 'Titre',
                prefixIcon: Icons.title,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un titre';
                  }
                  return null;
                },
              ),

              SizedBox(height: 10),

              // Description
              CustomTextFormField(
                controller: _descriptionController,
                labelText: 'Description',
                isMultiline: true,
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer une description';
                  }
                  return null;
                },
              ),

              SizedBox(height: 10),

              CustomTextFormField(
                controller: _priceController,
                labelText: 'Prix',
                keyboardType: TextInputType.number, // Use only this parameter

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un prix';
                  }
                  // Optional: You can also validate for a minimum or maximum value
                  if (double.tryParse(value) == null) {
                    return 'Veuillez entrer un prix valide';
                  }
                  return null;
                },
              ),

              SizedBox(height: 10),

              // Transaction Type
              ListTile(
                title: Text('Type de transaction'),
                subtitle:
                    Text(_transactionType ?? 'Choisir le type de transaction'),
                trailing: Icon(Icons.swap_horiz),
                onTap: _showTransactionTypeModal,
              ),

              // Transaction Type
              ListTile(
                title: Text('Choisir type vehicule'),
                subtitle: Text(_TypeModel ?? 'Choisir le type de vehicul'),
                trailing: Icon(Icons.swap_horiz),
                onTap: _showTypeautomotoModal,
              ),

              SizedBox(height: 20),

              // Vehicle Type
              ListTile(
                title: Text('Choisir véhicule'),
                subtitle: Text(_vehicleType ?? 'Choisir un véhicule'),
                trailing: Icon(Icons.directions_car),
                onTap: _showVehicleTypeModal,
              ),

              // Vehicle Type
              if (currentUser!['type_compte'] == "Garage")
                ListTile(
                  title: Text('Choisir Garage'),
                  subtitle: Text(_GarageType ?? 'Choisir un Garage'),
                  trailing: Icon(Icons.garage),
                  onTap: _showGarageTypeModal,
                ),

              SizedBox(height: 20),

              // Sold Status (Checkbox)
              Row(
                children: [
                  Checkbox(
                    value: _isSold,
                    onChanged: (value) {
                      setState(() {
                        _isSold = value!;
                      });
                    },
                  ),
                  Text('Vendu'),
                ],
              ),

              SizedBox(height: 20),

              // Exchange Item (Text Field)
              CustomTextFormField(
                controller: _exchangeItemController,
                labelText: 'Valeur proposé en échange',
              ),

              SizedBox(height: 20),

              // Exchange Status (Checkbox)
              Row(
                children: [
                  Checkbox(
                    value: _isExchanged,
                    onChanged: (value) {
                      setState(() {
                        _isExchanged = value!;
                      });
                    },
                  ),
                  Text('Échange effectué'),
                ],
              ),

              SizedBox(height: 20),

              // Deposit Status (Checkbox)
              Row(
                children: [
                  Checkbox(
                    value: _isDeposited,
                    onChanged: (value) {
                      setState(() {
                        _isDeposited = value!;
                      });
                    },
                  ),
                  Text('Dépôt effectué'),
                ],
              ),

              SizedBox(height: 20),

              // Publication Date
              GestureDetector(
                onTap: () async {
                  final DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: _datePublication ?? DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2101),
                  );
                  if (pickedDate != null && pickedDate != _datePublication)
                    setState(() {
                      _datePublication = pickedDate;
                    });
                },
                child: AbsorbPointer(
                  child: CustomTextFormField(
                    controller: TextEditingController(
                      text: _datePublication == null
                          ? 'Choisir une date de publication'
                          : DateFormat('dd/MM/yyyy').format(_datePublication!),
                    ),
                    labelText: 'Date de publication',
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Expiration Date
              GestureDetector(
                onTap: () async {
                  final DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: _dateExpiration ?? DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2101),
                  );
                  if (pickedDate != null && pickedDate != _dateExpiration)
                    setState(() {
                      _dateExpiration = pickedDate;
                    });
                },
                child: AbsorbPointer(
                  child: CustomTextFormField(
                    controller: TextEditingController(
                      text: _dateExpiration == null
                          ? 'Choisir une date d\'expiration'
                          : DateFormat('dd/MM/yyyy').format(_dateExpiration!),
                    ),
                    labelText: 'Date d\'expiration',
                  ),
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue, // Text color
                  padding: EdgeInsets.symmetric(
                      vertical: 16.0, horizontal: 32.0), // Button padding
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(12.0), // Rounded corners
                  ),
                  elevation: 5, // Button shadow effect
                ),
                child: Text(
                  'Enregistrer',
                  style: TextStyle(
                    fontSize: 16, // Text size
                    fontWeight: FontWeight.bold, // Bold text
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
