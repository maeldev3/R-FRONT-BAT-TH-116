import 'package:flutter/material.dart';
import '../../../models/brand.dart';
import './brand_button.dart';

class BrandFilter extends StatelessWidget {
  final List<Brand> listbrands;

  const BrandFilter({Key? key, required this.listbrands}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildAllButton(),
          SizedBox(width: 16),
          ...listbrands.map((brand) {
            return Padding(
              padding: const EdgeInsets.only(right: 16),
              child: BrandButton(
                  imageUrl: brand.url ?? '', name: brand.name ?? ''),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildAllButton() {
    return ElevatedButton(
      onPressed: () {
        // Action sur "Tous"
      },
      child: Text('Tous', style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
