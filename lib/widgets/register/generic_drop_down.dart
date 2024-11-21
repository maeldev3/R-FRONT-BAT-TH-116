import 'package:flutter/material.dart';

class GenericDropdown<T> extends StatelessWidget {
  final T? selectedItem;
  final List<T> items;
  final Function(T?) onChanged;
  final String labelText;
  final String hintText;
  final String? Function(T?)? validator;
  final String Function(T) itemLabel;

  const GenericDropdown({
    Key? key,
    required this.selectedItem,
    required this.items,
    required this.onChanged,
    required this.labelText,
    required this.hintText,
    required this.itemLabel,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(),
      ),
      value: selectedItem,
      items: items.map((T item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(itemLabel(item), style: const TextStyle(fontSize: 14)),
        );
      }).toList(),
      onChanged: onChanged,
      validator: validator,
      hint: Text(hintText),
    );
  }
}
