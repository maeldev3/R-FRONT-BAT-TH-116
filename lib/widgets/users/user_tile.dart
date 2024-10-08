import 'package:flutter/material.dart';
import '../../models/user_model.dart';

class UserTile extends StatelessWidget {
  final User user;
  final Function onEdit;
  final Function onDelete;

  const UserTile({
    Key? key,
    required this.user,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(user.username),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Email: ${user.email}'),
          Text('Active: ${user.isActive ? 'Yes' : 'No'}'),
          Text('Super Admin: ${user.isSuperAdmin ? 'Yes' : 'No'}'),
          if (user.emailVerifiedAt != null)
            Text('Email Verified At: ${user.emailVerifiedAt!.toLocal()}'),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => onEdit(),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => onDelete(),
          ),
        ],
      ),
    );
  }
}
