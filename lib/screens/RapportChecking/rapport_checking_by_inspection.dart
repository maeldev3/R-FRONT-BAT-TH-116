import 'package:automoto/models/category/checkingCategory.dart';
import 'package:automoto/models/checking/checking.dart';
import 'package:automoto/models/inspections/inspection.dart';
import 'package:automoto/services/Checking/checking_service.dart';
import 'package:flutter/material.dart';

class RapportCheckingByInspection extends StatefulWidget {
  final Inspections inspections;

  const RapportCheckingByInspection({Key? key, required this.inspections})
      : super(key: key);

  @override
  _RapportCheckingByInspectionState createState() =>
      _RapportCheckingByInspectionState();
}

class _RapportCheckingByInspectionState
    extends State<RapportCheckingByInspection> {
  late Future<List<CheckingCategory>> _checkingCategoriesFuture;

  @override
  void initState() {
    super.initState();
    _checkingCategoriesFuture = CheckingService()
        .fetchAllCheckingByInspectionId(widget.inspections.id ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rapport des Checkings"),
      ),
      body: Column(
        children: [
          buildTitleSection(),
          Expanded(
            child: FutureBuilder<List<CheckingCategory>>(
              future: _checkingCategoriesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Erreur : ${snapshot.error}"));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text("Aucune catégorie parent trouvée"));
                }

                final categories = snapshot.data!;
                return ListView.builder(
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index].parentCategory;
                    final checkings = categories[index].checkings ?? [];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(8.0),
                            color: Colors.black,
                            child: Text(
                              category?.name ?? "Aucune Catégorie parent",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        ...checkings.map((checking) {
                          return buildCheckingRow(checking);
                        }).toList(),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          buildBatterySection(),
        ],
      ),
    );
  }

  Widget buildTitleSection() {
    return Column(
      children: [
        buildTitleItem("VÉRIFIÉ ET APPROUVÉ", Colors.green, Colors.white),
        buildTitleItem("PEUT NÉCESSITER UNE ATTENTION FUTURE", Colors.yellow,
            Colors.black),
        buildTitleItem(
            "NÉCESSITE UNE ATTENTION IMMÉDIATE", Colors.red, Colors.white),
      ],
    );
  }

  Widget buildTitleItem(String title, Color color, Color colorText) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(5.0),
        color: color,
        child: Text(
          title,
          style: TextStyle(
            color: colorText,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget buildCheckingRow(Checking checking) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          // Case à cocher pour la couleur verte (Pass)
          buildColorCheckbox(Colors.green, checking.color == 'green'),
          const SizedBox(width: 4),
          // Case à cocher pour la couleur jaune (Recharge Retest)
          buildColorCheckbox(Colors.yellow, checking.color == 'yellow'),
          const SizedBox(width: 4),
          // Case à cocher pour la couleur rouge (Fail)
          buildColorCheckbox(Colors.red, checking.color == 'red'),
          const SizedBox(width: 8),
          // Affichage du nom de la catégorie
          Expanded(
            child: Text(
              checking.category?.name ?? "Aucune Nom pour cette catégorie",
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildColorCheckbox(Color color, bool isChecked) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(
            color: isChecked ? Colors.black : Colors.transparent, width: 1.5),
      ),
      child: Checkbox(
        value: isChecked,
        onChanged: (value) {
          // Logique pour mettre à jour l'état si nécessaire
          setState(() {
            // Ici, vous pouvez ajouter la logique pour mettre à jour les états
          });
        },
        checkColor: Colors.black,
        activeColor: Colors.transparent,
      ),
    );
  }

  Widget buildBatterySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            buildBatteryCheckBoxRow("Pass", Colors.green),
            buildBatteryCheckBoxRow("Recharge Retest", Colors.yellow),
            buildBatteryCheckBoxRow("Fail", Colors.red),
          ],
        ),
        const SizedBox(height: 20),
        buildBatteryInfo("Factory Spec Cold Cranking Amps", "350"),
        buildBatteryInfo("Actual Cold Cranking Amps", "385"),
      ],
    );
  }

  Widget buildBatteryCheckBoxRow(String label, Color color) {
    return Row(
      children: [
        buildCheckBox(color),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }

  Widget buildCheckBox(Color color) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: color,
      ),
    );
  }

  Widget buildBatteryInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
