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
