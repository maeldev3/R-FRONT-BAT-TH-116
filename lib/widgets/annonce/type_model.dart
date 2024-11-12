import 'package:flutter/material.dart';

class TypemodelModal extends StatelessWidget {
  final String TypeModel;
  final ValueChanged<String> onTypeSelected;

  const TypemodelModal({
    Key? key,
    required this.TypeModel,
    required this.onTypeSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text('Motos'),
            trailing: TypeModel == 'motos' ? Icon(Icons.check) : null,
            onTap: () {
              onTypeSelected('Motos');
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: Text('Voiture'),
            trailing: TypeModel == 'voiture' ? Icon(Icons.check) : null,
            onTap: () {
              onTypeSelected('Voiture');
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
