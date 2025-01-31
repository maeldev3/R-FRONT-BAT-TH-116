import 'package:flutter/material.dart';

class MessageDialog extends StatelessWidget {
  final String immatriculation;

  const MessageDialog({required this.immatriculation});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _messageController = TextEditingController();

    return AlertDialog(
      title: const Text('Envoyer un Message'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Message concernant: $immatriculation'),
          const SizedBox(height: 10),
          TextField(
            controller: _messageController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Message',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () {
            // Handle message sending
            Navigator.pop(context);
          },
          child: const Text('Envoyer'),
        ),
      ],
    );
  }
}
