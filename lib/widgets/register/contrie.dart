import 'package:automoto/models/pays/pays_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CountryDropdown extends StatelessWidget {
  final Pays? selectedCountry;
  final List<Pays> countries;
  final Function(Pays?) onChanged;

  const CountryDropdown({
    Key? key,
    required this.selectedCountry,
    required this.countries,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Pays>(
      decoration: const InputDecoration(
        labelText: 'Pays',
        border: OutlineInputBorder(),
      ),
      value: selectedCountry,
      items: countries.map((Pays country) {
        return DropdownMenuItem<Pays>(
          value: country,
          child: Row(
            children: [
              if (country.flag != null && country.flag!.isNotEmpty)
                SizedBox(
                  width: 20,
                  height: 15,
                  child: SvgPicture.network(
                    country.flag!,
                    fit: BoxFit.cover,
                  ),
                ),
              const SizedBox(width: 10),
              Text(country.name ?? '', style: const TextStyle(fontSize: 14)),
            ],
          ),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (value) =>
          value == null ? 'Veuillez sélectionner un pays' : null,
    );
  }
}
