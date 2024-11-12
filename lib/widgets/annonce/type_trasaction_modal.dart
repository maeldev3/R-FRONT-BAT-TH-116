import 'package:flutter/material.dart';

class TransactionTypeModal extends StatelessWidget {
  final String transactionType;
  final ValueChanged<String> onTransactionTypeSelected;

  const TransactionTypeModal({
    Key? key,
    required this.transactionType,
    required this.onTransactionTypeSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text('Achat'),
            trailing: transactionType == 'achat' ? Icon(Icons.check) : null,
            onTap: () {
              onTransactionTypeSelected('achat');
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: Text('Échange'),
            trailing: transactionType == 'echange' ? Icon(Icons.check) : null,
            onTap: () {
              onTransactionTypeSelected('echange');
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: Text('Dépot'),
            trailing: transactionType == 'depot' ? Icon(Icons.check) : null,
            onTap: () {
              onTransactionTypeSelected('depot');
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
