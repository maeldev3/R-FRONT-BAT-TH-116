import 'package:automoto/widgets/vehucle/add/couleur_exterieur.dart';
import 'package:automoto/widgets/vehucle/add/couleur_interieur.dart';
import 'package:automoto/widgets/vehucle/add/niveau_equipement.dart';
import 'package:automoto/widgets/vehucle/add/typevehicule.dart';
import 'package:automoto/widgets/vehucle/color/ext.dart';
import 'package:automoto/widgets/vehucle/color/int.dart';
import 'package:automoto/widgets/vehucle/niveauquipement/niveau.dart';
import 'package:automoto/widgets/vehucle/typevehicule/type.dart';
import 'package:flutter/material.dart';
import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/vehucle/add/consommation.dart';
import 'package:automoto/widgets/vehucle/consommation/consommation.dart';

String? selectedConsommation;
String? selectedColorExt;
String? selectedColorInt;
String? selectedTypevehicule;
String? selectedniveauEquipement;

class ConsomationVehicule extends StatefulWidget {
  final TextEditingController consommationcontroller;
  final TextEditingController couleurExterieurController;
  final TextEditingController couleurInterieurController;
  final TextEditingController typeVehiculeController;
  final TextEditingController niveauEquipementController;

  const ConsomationVehicule({
    required this.consommationcontroller,
    required this.couleurExterieurController,
    required this.couleurInterieurController,
    required this.typeVehiculeController,
    required this.niveauEquipementController,
    Key? key,
  }) : super(key: key);

  @override
  _ConsomationVehiculeState createState() => _ConsomationVehiculeState();
}

class _ConsomationVehiculeState extends State<ConsomationVehicule> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 5),
        Consommation(
          selectedEnergy: selectedConsommation,
          energies: data_consommation,
          onChanged: (value) {
            setState(() {
              selectedConsommation = value;
              widget.consommationcontroller.text = selectedConsommation ?? '';
            });
          },
        ),
        SizedBox(height: 10),
        ColorExt(
          selectedEnergy: selectedColorExt,
          energies: color_ext,
          onChanged: (value) {
            setState(() {
              selectedColorExt = value;
              widget.couleurExterieurController.text = selectedColorExt ?? '';
            });
          },
        ),
        SizedBox(height: 10),
        ColorInt(
          selectedEnergy: selectedColorInt,
          energies: color_int,
          onChanged: (value) {
            setState(() {
              selectedColorInt = value;
              // Set the text controller or handle the selection accordingly
              widget.couleurInterieurController.text = selectedColorInt ?? '';
            });
          },
        ),
        SizedBox(height: 10),
        Typevehicule(
          selectedEnergy: selectedTypevehicule,
          energies: data_type_vehicle,
          onChanged: (value) {
            setState(() {
              selectedTypevehicule = value;
              widget.typeVehiculeController.text = selectedTypevehicule ?? '';
            });
          },
        ),
        SizedBox(height: 10),
        NiveauEquipement(
          selectedEnergy: selectedniveauEquipement,
          energies: data_niveau_equipement,
          onChanged: (value) {
            setState(() {
              selectedniveauEquipement = value;
              widget.niveauEquipementController.text =
                  selectedniveauEquipement ?? '';
            });
          },
        ),
        SizedBox(height: 10),
      ],
    );
  }
}
