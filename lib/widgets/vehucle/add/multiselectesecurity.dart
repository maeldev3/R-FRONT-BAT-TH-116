import 'package:flutter/material.dart';

class MultiSelectSecurity extends StatefulWidget {
  final List<Map<String, dynamic>> allSecurity; // Updated type
  final Function(List<Map<String, dynamic>>)
      onSelectionChanged; // Updated callback type

  MultiSelectSecurity({
    required this.allSecurity,
    required this.onSelectionChanged,
  });

  @override
  _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
}

class _MultiSelectEquipmentsState extends State<MultiSelectSecurity> {
  List<Map<String, dynamic>> _selectedSecurity = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // const Text('Sécurité'),
        GestureDetector(
          onTap: _showMultiSelectDialog,
          child: AbsorbPointer(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Sélectionner des Sécurité',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
              controller: TextEditingController(
                text: _selectedSecurity
                    .map((e) => e['name'])
                    .join(', '), // Display names
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showMultiSelectDialog() async {
    List<Map<String, dynamic>> selected = await showDialog(
          context: context,
          builder: (BuildContext context) {
            return MultiSelectDialog(
              allEquipments: widget.allSecurity,
              initiallySelected: _selectedSecurity,
            );
          },
        ) ??
        []; // Ensure a list is returned

    if (selected.isNotEmpty) {
      setState(() {
        _selectedSecurity = selected;
      });
      widget
          .onSelectionChanged(_selectedSecurity); // Pass the selected maps back
    }
  }
}

class MultiSelectDialog extends StatefulWidget {
  final List<Map<String, dynamic>> allEquipments; // Updated type
  final List<Map<String, dynamic>> initiallySelected;

  MultiSelectDialog({
    required this.allEquipments,
    required this.initiallySelected,
  });

  @override
  _MultiSelectDialogState createState() => _MultiSelectDialogState();
}

class _MultiSelectDialogState extends State<MultiSelectDialog> {
  List<Map<String, dynamic>> _tempSelectedSecurity = [];

  @override
  void initState() {
    super.initState();
    _tempSelectedSecurity = List.from(widget.initiallySelected);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // title: const Text('Sélectionner des Sécurités'),
      title: const Text(
        'Sélectionner des Sécurités',
        style: TextStyle(
          fontSize: 15, // Définissez la taille de police souhaitée ici
        ),
      ),
      content: SingleChildScrollView(
        child: ListBody(
          children: widget.allEquipments.map((equipment) {
            return CheckboxListTile(
              title: Text(
                equipment['name'],
                style: TextStyle(
                  fontSize: 14, // Définissez la taille de police souhaitée ici
                ),
              ),
              value: _tempSelectedSecurity.contains(equipment),
              onChanged: (bool? value) {
                setState(() {
                  if (value == true) {
                    _tempSelectedSecurity.add(equipment);
                  } else {
                    _tempSelectedSecurity.remove(equipment);
                  }
                });
              },
            );
          }).toList(),
        ),
      ),
      actions: [
        TextButton(
          child: const Text('Annuler'),
          onPressed: () {
            Navigator.of(context).pop(widget.initiallySelected);
          },
        ),
        ElevatedButton(
          child: const Text('Valider'),
          onPressed: () {
            Navigator.of(context).pop(_tempSelectedSecurity);
          },
        ),
      ],
    );
  }
}
