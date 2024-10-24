// import 'package:flutter/material.dart';
// import 'add_inspection_screen.dart';
// import '../../models/inspections/inspection.dart';

// class InspectionListScreen extends StatelessWidget {
//   // Liste statique d'inspections
//   final List<Inspections> inspections = [
//     Inspections(
//         id: 1,
//         garageId: 101,
//         clientId: 201,
//         type: 'Type A',
//         rapport: 'Rapport A',
//         prix: 100.0),
//     Inspections(
//         id: 2,
//         garageId: 102,
//         clientId: 202,
//         type: 'Type B',
//         rapport: 'Rapport B',
//         prix: 200.0),
//     Inspections(
//         id: 3,
//         garageId: 103,
//         clientId: 203,
//         type: 'Type C',
//         rapport: 'Rapport C',
//         prix: 300.0),
//     // Ajoutez d'autres inspections si nécessaire
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Liste des Inspections'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView.builder(
//                 itemCount: inspections.length,
//                 itemBuilder: (context, index) {
//                   final inspection = inspections[index];
//                   return Card(
//                     elevation: 4,
//                     margin: EdgeInsets.symmetric(vertical: 8),
//                     child: ListTile(
//                       title: Text('Type: ${inspection.type}'),
//                       subtitle: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text('Garage ID: ${inspection.garageId}'),
//                           Text('Client ID: ${inspection.clientId}'),
//                           Text('Rapport: ${inspection.rapport}'),
//                           Text('Prix: \$${inspection.prix}'),
//                         ],
//                       ),
//                       trailing: Icon(Icons.arrow_forward),
//                       onTap: () {
//                         // Action lorsque l'inspection est cliquée
//                       },
//                     ),
//                   );
//                 },
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => AddInspectionScreen()),
//                 );
//               },
//               child: Text('Ajouter Inspection'),
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(vertical: 15),
//                 minimumSize: Size(double.infinity, 50),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:automoto/widgets/Inspections/all_inspections.dart';
import 'package:flutter/material.dart';

class InspectionListScreen extends StatefulWidget {
  const InspectionListScreen({super.key});

  @override
  State<InspectionListScreen> createState() => _InspectionListScreenState();
}

class _InspectionListScreenState extends State<InspectionListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Listes des inspéctions"),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [AllInspections()],
            ),
          )
        ],
      ),
    );
  }
}
