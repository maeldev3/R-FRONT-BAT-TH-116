import 'package:automoto/models/user_model.dart';
import 'package:automoto/repositories/user_repository.dart';
import 'package:flutter/material.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  _ContactScreenState createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final UserRepository userRepository = UserRepository();
  final TextEditingController searchController = TextEditingController();

  List<User> users = [];
  List<User> filteredUsers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUsers();
    searchController.addListener(_filterUsers);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void fetchUsers() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<User> fetchedUsers = await userRepository.fetchUsers();
      setState(() {
        users = fetchedUsers;
        filteredUsers =
            fetchedUsers; // Initialement, tous les utilisateurs sont affichés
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

  void _filterUsers() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredUsers = users.where((user) {
        return user.username!.toLowerCase().contains(query) ||
            user.email.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contacts"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          // TextButton(
          //   onPressed: () {},
          //   child: const Text("All", style: TextStyle(color: Colors.blue)),
          // ),
          // TextButton(
          //   onPressed: () {},
          //   child: const Text("Starred", style: TextStyle(color: Colors.blue)),
          // ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              controller: searchController, // Attacher le contrôleur
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Recherche",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          const SizedBox(height: 8),
          _buildActionTile(
            context,
            icon: Icons.add_circle_outline,
            text: "Ajouter",
            color: Colors.green,
          ),
          _buildActionTile(
            context,
            icon: Icons.person_add_alt_1,
            text: "Invité amis",
            color: Colors.green,
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: filteredUsers.length,
                    itemBuilder: (context, index) {
                      final item = filteredUsers[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.grey[300],
                          child: Text(item.username![0].toUpperCase()),
                        ),
                        title: Text(item.username!),
                        subtitle: Text(item.email),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.chat, color: Colors.blue),
                              onPressed: () {
                                // Action pour l'icône Chat
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          'Ouvrir le chat avec ${item.username}')),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.call, color: Colors.green),
                              onPressed: () {
                                // Action pour l'icône Appel
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content:
                                          Text('Appeler ${item.username}')),
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildActionTile(BuildContext context,
      {required IconData icon, required String text, required Color color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(
          text,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
        onTap: () {},
      ),
    );
  }
}
