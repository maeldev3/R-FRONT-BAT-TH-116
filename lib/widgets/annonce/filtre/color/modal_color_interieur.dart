import 'package:flutter/material.dart';

class ModalColorInterieur extends StatefulWidget {
  @override
  _ColorSelectionPageState createState() => _ColorSelectionPageState();
}

class _ColorSelectionPageState extends State<ModalColorInterieur> {
  String? searchQuery;

  // Liste des couleurs
  final List<Map<String, dynamic>> colors = [
    // {'name': 'Argent', 'color': Colors.grey.shade300},
    {'name': 'Beige', 'color': Colors.brown.shade100},
    {'name': 'Blanc', 'color': Colors.white},
    {'name': 'Bleu', 'color': Colors.blue},
    // {'name': 'Bronze', 'color': Colors.brown},
    // {'name': 'Brun', 'color': Colors.brown.shade800},
    {'name': 'Gris', 'color': Colors.grey},
    // {'name': 'Jaune', 'color': Colors.yellow},
    // {'name': 'Mauve', 'color': Colors.purple},
    {'name': 'Noir', 'color': Colors.black},
    // {'name': 'Or', 'color': Colors.amber},
    // {'name': 'Orange', 'color': Colors.orange},
    {'name': 'Rouge', 'color': Colors.red},
    {'name': 'Vert', 'color': Colors.green},
    {'name': 'Marron', 'color': Colors.brown}, // Correction ici
    {'name': 'Fauve', 'color': Colors.brown.shade300}, // Correction ici
  ];

  // Liste des couleurs sélectionnées
  List<String> selectedColors = [];

  // Gestion de la pagination
  int currentPage = 0; // Page actuelle
  static const int itemsPerPage = 10; // Nombre d'éléments par page

  // Filtrer les couleurs
  List<Map<String, dynamic>> get filteredColors {
    List<Map<String, dynamic>> filtered = colors;
    if (searchQuery != null && searchQuery!.isNotEmpty) {
      filtered = colors
          .where((color) =>
              color['name'].toLowerCase().contains(searchQuery!.toLowerCase()))
          .toList();
    }
    return filtered;
  }

  // Sous-liste pour la pagination
  List<Map<String, dynamic>> get paginatedColors {
    int start = currentPage * itemsPerPage;
    int end = start + itemsPerPage;
    return filteredColors.sublist(
        start, end > filteredColors.length ? filteredColors.length : end);
  }

  int get totalPages => (filteredColors.length / itemsPerPage).ceil();

  void resetSelection() {
    setState(() {
      selectedColors.clear();
      searchQuery = null;
      currentPage = 0;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Text(
              'Additif de Couleur interieur',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: "Chercher",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                  currentPage = 0; // Retourner à la première page
                });
              },
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: paginatedColors.map((color) {
                  return CheckboxListTile(
                    title: Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          margin: EdgeInsets.only(right: 16),
                          decoration: BoxDecoration(
                            color: color['color'],
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                        ),
                        Text(
                          color['name'],
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    value: selectedColors.contains(color['name']),
                    onChanged: (bool? isChecked) {
                      setState(() {
                        if (isChecked == true) {
                          selectedColors.add(color['name']);
                        } else {
                          selectedColors.remove(color['name']);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: currentPage > 0
                      ? () {
                          setState(() {
                            currentPage--;
                          });
                        }
                      : null,
                ),
                Text(
                  "Page ${currentPage + 1} / $totalPages",
                  style: TextStyle(fontSize: 16),
                ),
                IconButton(
                  icon: Icon(Icons.arrow_forward),
                  onPressed: currentPage < totalPages - 1
                      ? () {
                          setState(() {
                            currentPage++;
                          });
                        }
                      : null,
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: resetSelection,
                  icon: Icon(Icons.cancel, color: Colors.white),
                  label: Text(
                    "Annuler",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Couleurs sélectionnées : ${selectedColors.join(', ')}",
                        ),
                      ),
                    );
                    Navigator.pop(context, selectedColors);
                  },
                  icon: Icon(Icons.check, color: Colors.white),
                  label: Text(
                    "OK",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
