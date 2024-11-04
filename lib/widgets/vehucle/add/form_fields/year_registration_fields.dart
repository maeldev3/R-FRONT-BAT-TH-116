import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../text_field_widget.dart';
import 'validators.dart';

class YearAndRegistrationFields extends StatelessWidget {
  final TextEditingController _anneeController = TextEditingController();
  final TextEditingController _immatriculationController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomTextField(
            controller: _anneeController,
            label: 'Année',
            inputType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(4),
            ],
            validator: validateYear,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: CustomTextField(
            controller: _immatriculationController,
            label: 'Immatriculation',
            validator: (value) => value == null || value.isEmpty
                ? 'Veuillez entrer une immatriculation'
                : null,
          ),
        ),
      ],
    );
  }
}
