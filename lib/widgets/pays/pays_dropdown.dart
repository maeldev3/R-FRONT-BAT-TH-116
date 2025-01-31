// import 'package:automoto/models/pays/pays_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// class PaysDropdown extends StatelessWidget {
//   final List<Pays> paysList;
//   final Pays? selectedPays;
//   final Function(Pays?) onChanged;

//   const PaysDropdown({
//     Key? key,
//     required this.paysList,
//     this.selectedPays,
//     required this.onChanged,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return DropdownButtonFormField<Pays>(
//       decoration: const InputDecoration(
//         labelText: 'Pays',
//         border: OutlineInputBorder(),
//       ),
//       value: selectedPays,
//       items: paysList.map((Pays pays) {
//         return DropdownMenuItem<Pays>(
//           value: pays,
//           child: Row(
//             children: [
//               if (pays.flag != null && pays.flag!.isNotEmpty)
//                 SizedBox(
//                   width: 20,
//                   height: 15,
//                   child: SvgPicture.network(
//                     pays.flag!,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               const SizedBox(width: 10),
//               Text(
//                 pays.name!,
//                 style: const TextStyle(fontSize: 14),
//               ),
//             ],
//           ),
//         );
//       }).toList(),
//       onChanged: (Pays? value) => onChanged(value),
//     );
//   }
// }

import 'package:automoto/models/pays/pays_model.dart';
import 'package:automoto/widgets/pays/pays.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaysDropdown extends StatelessWidget {
  final Pays? selectedPays;
  final Function(Pays) onPaysSelected;

  const PaysDropdown({
    required this.selectedPays,
    required this.onPaysSelected,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<Pays>(
      value: selectedPays,
      decoration: const InputDecoration(labelText: 'Pays'),
      items: data_pays.map((pays) {
        return DropdownMenuItem<Pays>(
          value: pays,
          child: Row(
            children: [
              if (pays.flag != null && pays.flag!.isNotEmpty)
                SvgPicture.network(pays.flag!, width: 20, height: 15),
              const SizedBox(width: 10),
              Text(pays.name ?? ''),
            ],
          ),
        );
      }).toList(),
      onChanged: (Pays? value) => onPaysSelected(value!),
    );
  }
}
