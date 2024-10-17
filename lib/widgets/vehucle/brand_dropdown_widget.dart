import 'package:flutter/material.dart';
import '../../models/brand.dart';

class BrandDropdownWidget extends StatelessWidget {
  final Brand? selectedBrand;
  final List<Brand> brands;
  final ValueChanged<Brand?> onChanged;

  const BrandDropdownWidget({
    Key? key,
    required this.selectedBrand,
    required this.brands,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<Brand>(
        value: selectedBrand,
        items: brands.map((brand) {
          return DropdownMenuItem<Brand>(
            value: brand,
            child: Text(brand.name ?? 'Unknown'),
          );
        }).toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: 'Marque',
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 18.0, horizontal: 20.0),
        ),
        validator: (value) {
          if (value == null) {
            return 'Veuillez sélectionner une marque';
          }
          return null;
        },
      ),
    );
  }
}
