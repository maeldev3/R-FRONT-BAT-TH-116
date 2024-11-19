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

  /// Méthode pour afficher le modal
  void _showAddInspectionModal(BuildContext context) {
    // showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true, // Permet d'étendre le modal sur tout l'écran
    //   shape: const RoundedRectangleBorder(
    //     borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    //   ),
    //   builder: (BuildContext context) {
    //     return Padding(
    //       padding: EdgeInsets.only(
    //         left: 16,
    //         right: 16,
    //         top: 16,
    //         bottom: MediaQuery.of(context).viewInsets.bottom,
    //       ),
    //       child: SomeOtherScreen(), // Formulaire à afficher dans le modal
    //     );
    //   },
    // );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddInspectionScreen()),
    );
  }
}

/// Exemple de widget pour le formulaire
class AddInspectionsForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Ajouter une annonce",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              labelText: "Titre de l'annonce",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              labelText: "Description",
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 16),
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Prix",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Annuler"),
              ),
              ElevatedButton(
                onPressed: () {
                  // Logique pour sauvegarder l'annonce
                  Navigator.pop(context);
                },
                child: const Text("Ajouter"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SomeOtherScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Some Other Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return Dialog(
                  child: AddInspectionScreen(), // AddInspectionScreen in modal
                );
              },
            );
          },
          child: Text('Add Inspection'),
        ),
      ),
    );
  }
}
