import 'package:flutter/material.dart';

class CustomDropdown extends StatelessWidget {
  final String label;
  final String? selectedValue;
  final List<DropdownMenuItem<String>> items;
  final Function(String?) onChanged;

  const CustomDropdown({
    Key? key,
    required this.label,
    this.selectedValue,
    required this.items,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      value: selectedValue,
      onChanged: onChanged,
      items: items,
    );
  }
}
