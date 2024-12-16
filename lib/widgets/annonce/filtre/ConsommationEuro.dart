import 'package:flutter/material.dart';

class ConsommationEuro extends StatefulWidget {
  final int selectedEuroValue;
  final ValueChanged<int> onEuroSelected;

  ConsommationEuro(
      {required this.selectedEuroValue, required this.onEuroSelected});

  @override
  _ConsommationEuroState createState() => _ConsommationEuroState();
}

class _ConsommationEuroState extends State<ConsommationEuro> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(6, (index) {
        int euroValue = index + 1; // Euro 1 à Euro 6
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // Aligner à droite
          children: [
            Text('Euro $euroValue'),
            Radio<int>(
              value: euroValue,
              groupValue: widget.selectedEuroValue,
              onChanged: (int? value) {
                widget.onEuroSelected(value!);
              },
            ),
          ],
        );
      }),
    );
  }
}
