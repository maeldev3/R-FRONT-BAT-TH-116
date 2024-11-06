import 'package:flutter/material.dart';

class MultiSelectEquipments extends StatefulWidget {
  final List<Map<String, dynamic>> allEquipments; // Updated type
  final Function(List<Map<String, dynamic>>)
      onSelectionChanged; // Updated callback type

  MultiSelectEquipments({
    required this.allEquipments,
    required this.onSelectionChanged,
  });

  @override
  _MultiSelectEquipmentsState createState() => _MultiSelectEquipmentsState();
}

class _MultiSelectEquipmentsState extends State<MultiSelectEquipments> {
  List<Map<String, dynamic>> _selectedEquipments = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // const Text('Équipements'),
        GestureDetector(
          onTap: _showMultiSelectDialog,
          child: AbsorbPointer(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Sélectionner des équipements',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
              controller: TextEditingController(
                text: _selectedEquipments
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
              allEquipments: widget.allEquipments,
              initiallySelected: _selectedEquipments,
            );
          },
        ) ??
        []; // Ensure a list is returned

    if (selected.isNotEmpty) {
      setState(() {
        _selectedEquipments = selected;
      });
      widget.onSelectionChanged(
          _selectedEquipments); // Pass the selected maps back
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
  List<Map<String, dynamic>> _tempSelectedEquipments = [];

  @override
  void initState() {
    super.initState();
    _tempSelectedEquipments = List.from(widget.initiallySelected);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Sélectionner des équipements',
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
              value: _tempSelectedEquipments.contains(equipment),
              onChanged: (bool? value) {
                setState(() {
                  if (value == true) {
                    _tempSelectedEquipments.add(equipment);
                  } else {
                    _tempSelectedEquipments.remove(equipment);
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
            Navigator.of(context).pop(_tempSelectedEquipments);
          },
        ),
      ],
    );
  }
}
