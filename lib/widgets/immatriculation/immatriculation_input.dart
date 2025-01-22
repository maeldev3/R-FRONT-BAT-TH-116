import 'package:flutter/material.dart';

class ImmatriculationInput extends StatelessWidget {
  final TextEditingController controller;

  const ImmatriculationInput({Key? key, required this.controller})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Immatriculation',
        hintText: 'Enter vehicle immatriculation',
      ),
    );
  }
}
