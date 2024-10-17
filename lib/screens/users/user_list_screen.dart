import 'package:flutter/material.dart';
import '../../repositories/user_repository.dart';
import '../../models/user_model.dart';
import '../../widgets/users/user_tile.dart';
import 'add_user_screen.dart'; // Importer l'écran d'ajout

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  _UserListScreenState createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final UserRepository userRepository = UserRepository();
  List<User> users = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  void fetchUsers() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<User> fetchedUsers = await userRepository.fetchUsers();
      setState(() {
        users = fetchedUsers;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des utilisateurs : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des utilisateurs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              // Ouvre l'écran d'ajout d'utilisateur
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddUserScreen()),
              );
              // Rafraîchit la liste des utilisateurs après ajout
              fetchUsers();
            },
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                return UserTile(
                  user: users[index],
                  onEdit: () {
                    // Implémenter la modification
                  },
                  onDelete: () async {
                    await userRepository.deleteUser(users[index].id);
                    fetchUsers();
                  },
                );
              },
            ),
    );
  }
}
