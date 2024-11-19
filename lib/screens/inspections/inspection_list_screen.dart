// import 'package:automoto/widgets/Inspections/all_inspections.dart';
// import 'package:flutter/material.dart';

// class InspectionListScreen extends StatefulWidget {
//   const InspectionListScreen({super.key});

//   @override
//   State<InspectionListScreen> createState() => _InspectionListScreenState();
// }

// class _InspectionListScreenState extends State<InspectionListScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Listes des inspéctions"),
//       ),
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             child: Column(
//               children: [AllInspections()],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

import 'package:automoto/screens/inspections/add_inspection_screen.dart';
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
        title: const Text("Listes des inspections"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [AllInspections()],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddInspectionModal(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddInspectionModal(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            AddInspectionScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0); // Commence à droite
          const end = Offset.zero; // Se termine à la position d'origine
          final tween = Tween(begin: begin, end: end);
          final offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: child, // La nouvelle page
          );
        },
      ),
    );
  }
}
