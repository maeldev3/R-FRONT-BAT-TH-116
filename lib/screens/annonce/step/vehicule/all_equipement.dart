import 'package:automoto/models/Equipement.dart';
import 'package:automoto/repositories/equipement_reporitory.dart';
import 'package:automoto/widgets/vehucle/add/multiselectequipement.dart';
import 'package:flutter/material.dart';

class AllEquipement extends StatefulWidget {
  final Function(List<Equipement>) onSelectionChanged;

  const AllEquipement({
    required this.onSelectionChanged,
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
        : Column(
            children: [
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
            ],
          );
  }
}
