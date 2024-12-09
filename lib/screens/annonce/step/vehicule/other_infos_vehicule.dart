import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:flutter/material.dart';

class OtherInfosVehicule extends StatelessWidget {
  final TextEditingController kilometrageController;
  final TextEditingController numberPlaceController;
  final TextEditingController numberPrtController;
  final TextEditingController puissanceController;
  final TextEditingController puissanceFiscalController;
  const OtherInfosVehicule({
    required this.kilometrageController,
    required this.numberPlaceController,
    required this.numberPrtController,
    required this.puissanceController,
    required this.puissanceFiscalController,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: kilometrageController,
          label: 'Kilometrage',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entre Kilometrage';
            }
            return null;
          },
        ),
        SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: numberPlaceController,
          label: 'Nombre de place',
        ),
        SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: numberPrtController,
          label: 'Nombre de Porte',
        ),
        SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: puissanceController,
          label: 'Puissance Dni',
        ),
        SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: puissanceFiscalController,
          label: 'Puissance Fiscal',
        ),
        SizedBox(height: 5),
      ],
    );
  }
}
