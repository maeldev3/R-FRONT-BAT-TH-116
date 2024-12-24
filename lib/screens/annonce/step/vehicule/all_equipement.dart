import 'package:automoto/models/Equipement.dart';
import 'package:automoto/repositories/equipement_reporitory.dart';
import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/vehucle/add/caracteristique_widget.dart';
import 'package:automoto/widgets/vehucle/add/data/caracteristique_data.dart';
import 'package:automoto/widgets/vehucle/add/emissionc02.dart';
import 'package:automoto/widgets/vehucle/add/etatvehicule.dart';
import 'package:automoto/widgets/vehucle/add/multiselectequipement.dart';
import 'package:flutter/material.dart';

String? selectedCritaires;
String? selectedCarateristique;
String? selectedEtatVehicule;
String? selectedEmissionC02;
final List<String> data_critaires = [
  '0',
  '1',
  '2',
  '3',
  '4',
  '5',
  'Non classé'
];
final List<String> etat_vehicules = [
  'Non endommage',
  'Endommagé',
  'Excellent',
  'Mauvais'
];

final List<String> data_emission_co02 = [
  'Euro 1',
  'Euro 2',
  'Euro 3',
  'Euro 4',
  'Euro 5',
  'Euro 6'
];
final Map<String, Color> critAirColors = {
  '0': Colors.green,
  '1': Colors.blue,
  '2': Colors.orange,
  '3': Colors.yellow,
  '4': Colors.red,
  '5': Colors.purple,
  'Non classé': Colors.grey,
};

class AllEquipement extends StatefulWidget {
  final Function(List<Equipement>) onSelectionChanged;
  final TextEditingController critaireControllers;
  final TextEditingController caracteristiqueController;
  final TextEditingController etatVehiculeController;
  final TextEditingController emissionC02Controller;
  final TextEditingController valeurNeuveController;

  final GlobalKey<FormState> formKey;
  const AllEquipement({
    required this.onSelectionChanged,
    required this.critaireControllers,
    required this.caracteristiqueController,
    required this.etatVehiculeController,
    required this.emissionC02Controller,
    required this.valeurNeuveController,
    required this.formKey,
    Key? key,
  }) : super(key: key);

  @override
  _AllEquipementState createState() => _AllEquipementState();
}

class _AllEquipementState extends State<AllEquipement> {
  bool isLoading = false;
  List<Equipement> equipements = [];
  List<Equipement> _selectedEquipments = [];
  final EquipementReporitory _equipementRepository = EquipementReporitory();

  @override
  void initState() {
    super.initState();
    fetchEquipement();
  }

  void fetchEquipement() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Equipement> fetchedEquipement =
          await _equipementRepository.fetchEquipement();
      setState(() {
        equipements = fetchedEquipement;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des équipements : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(
            child:
                CircularProgressIndicator()) // Afficher un indicateur de chargement
        : Form(
            key: widget.formKey, // Utilisation correcte de la clé de formulaire
            child: Column(
              children: [
                SizedBox(height: 10),
                Text(
                  'Crit\'Air',
                  style: TextStyle(fontSize: 13),
                ),
                SizedBox(height: 10),
                Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  children: data_critaires.map((option) {
                    final isSelected = selectedCritaires == option;
                    return ChoiceChip(
                      label: Text(
                        option,
                        style: TextStyle(
                          fontSize: 14,
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: critAirColors[option],
                      backgroundColor: Colors.grey[200],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                        side: BorderSide(
                          color: isSelected
                              ? critAirColors[option]!
                              : Colors.grey[400]!,
                        ),
                      ),
                      onSelected: (bool isSelected) {
                        setState(() {
                          selectedCritaires = isSelected ? option : null;
                          widget.critaireControllers.text =
                              selectedCritaires ?? '';
                        });
                      },
                    );
                  }).toList(),
                ),
                SizedBox(height: 5),
                CaracteristiqueWidget(
                  selectedEnergy: selectedCarateristique,
                  energies: data_caracteristique,
                  onChanged: (value) {
                    setState(() {
                      selectedCarateristique = value;
                      widget.caracteristiqueController.text =
                          selectedCarateristique ?? '';
                    });
                  },
                ),
                SizedBox(height: 5),
                Etatvehicule(
                  selectedEnergy: selectedEtatVehicule,
                  energies: etat_vehicules,
                  onChanged: (value) {
                    setState(() {
                      selectedEtatVehicule = value;
                      widget.etatVehiculeController.text =
                          selectedEtatVehicule ?? '';
                    });
                  },
                ),
                Emissionc02(
                  selectedEnergy: selectedEmissionC02,
                  energies: data_emission_co02,
                  onChanged: (value) {
                    setState(() {
                      selectedEmissionC02 = value;
                      widget.emissionC02Controller.text =
                          selectedEmissionC02 ?? '';
                    });
                  },
                ),
                SizedBox(height: 10),
                MultiSelectEquipments(
                  allEquipments: equipements,
                  onSelectionChanged: (selected) {
                    setState(() {
                      // Si selected contient des int (IDs), trouvez les objets Equipement correspondants
                      _selectedEquipments = equipements
                          .where((equipement) => selected.contains(
                              equipement.id)) // ici, vous filtrez par ID
                          .toList();

                      // Passez la liste des objets Equipement à la fonction callback
                      widget.onSelectionChanged(_selectedEquipments);
                    });
                  },
                ),
                SizedBox(height: 10),
                CustomeFieldVehiculeAnnonce(
                  controller: widget.valeurNeuveController,
                  label: 'Valeur neuve',
                  required: true,
                  inputType: TextInputType.number,
                ),
                SizedBox(height: 10),
              ],
            ),
          );
  }
}
