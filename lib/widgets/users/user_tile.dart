import 'package:flutter/material.dart';
import '../../models/user_model.dart';
import '../../screens/chat/chat_screen.dart';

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
    // return ListTile(
    //   title: Text(user.username),
    //   subtitle: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       Text('Email: ${user.email}'),
    //       Text('Active: ${user.isActive ? 'Yes' : 'No'}'),
    //       Text('Super Admin: ${user.isSuperAdmin ? 'Yes' : 'No'}'),
    //       if (user.emailVerifiedAt != null)
    //         Text('Email Verified At: ${user.emailVerifiedAt!.toLocal()}'),
    //     ],
    //   ),
    //   trailing: Row(
    //     mainAxisSize: MainAxisSize.min,
    //     children: [
    //       IconButton(
    //         icon: const Icon(Icons.edit),
    //         onPressed: () => onEdit(),
    //       ),
    //       IconButton(
    //         icon: const Icon(Icons.delete),
    //         onPressed: () => onDelete(),
    //       ),
    //     ],
    //   ),
    // );
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      leading: CircleAvatar(
        radius: 30,
        // backgroundImage:
        //     NetworkImage(user.profileImage), // User's profile image
      ),
      title: Text(
        user!.username!,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      subtitle: Text(
        user.email, // The job title or role
        style: TextStyle(color: Colors.grey[600]),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(Icons.call, color: Colors.blue),
            onPressed: () {
              // Handle phone call action
            },
          ),
          IconButton(
            icon: Icon(Icons.message, color: Colors.blue),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ChatScreen(
                          conversationId: 1,
                          receiverId: 2,
                          fullName: 'testat',
                        )),
                // builder: (context) => ChatScreen()),
              );
            },
          ),
        ],
      ),
      // onPressed: () => onDelete(), // Implement the action for editing the user
    );
  }
}
