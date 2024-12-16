import 'package:automoto/widgets/annonce/custome_field_vehicule_annonce.dart';
import 'package:automoto/widgets/annonce/cutome_field_annonce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ImatriculationVehicule extends StatelessWidget {
  final TextEditingController immatriculationController;
  final TextEditingController vinController;

  const ImatriculationVehicule({
    required this.immatriculationController,
    required this.vinController,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: immatriculationController,
          label: 'Immatriculation',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer l\'immatriculation';
            }
            return null;
          },
        ),
        SizedBox(height: 5),
        CustomeFieldVehiculeAnnonce(
          controller: vinController,
          label: '3 derniers caractères du VIN',
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[A-Z0-9]')),
            LengthLimitingTextInputFormatter(3),
          ],
          validator: (value) {
            if (value == null || value.isEmpty || value.length != 3) {
              return 'Veuillez entrer exactement 3 caractères';
            }
            return null;
          },
        ),
        SizedBox(height: 5),
      ],
    );
  }
}
