import 'package:automoto/models/annonce.dart';
import 'package:flutter/material.dart';
import '../../repositories/annonce_repository.dart';
import '../../api/api_annonce.dart';
import '../../widgets/annonce/add_annonce.dart';
import '../../widgets/annonce/list_annonce.dart';

class AnnonceListScreen extends StatefulWidget {
  @override
  _AnnonceListScreenState createState() => _AnnonceListScreenState();
}

class _AnnonceListScreenState extends State<AnnonceListScreen> {
  bool _isLoading = true;
  List<Annonce> _annonces = [];
  late AnnonceRepository _annonceRepository;

  @override
  void initState() {
    super.initState();
    _annonceRepository = AnnonceRepository(apiService: AnnonceApiService());
    _fetchAnnonces();
  }

  Future<void> _fetchAnnonces() async {
    try {
      final annonces = await _annonceRepository.getAllAnnonces();
      setState(() {
        _annonces = annonces;
        _isLoading = false;
      });
    } catch (error) {
      setState(() {
        _isLoading = false;
      });
      print(error); // Debug: print error message
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Annonces')),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _annonces.isEmpty
              ? Center(child: Text('No Annonces available.'))
              : AnnonceList(
                  annonces: _annonces,
                  onEdit: _editAnnonce,
                  onDelete: _deleteAnnonce),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddAnnonceModal(context),
        child: Icon(Icons.add),
      ),
    );
  }

  void _showAddAnnonceModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return AddAnnonceForm(onAdd: (annonce) {
          // Logic to add annonce
          Navigator.pop(context); // Close modal after adding
        });
      },
    );
  }

  void _editAnnonce(Annonce annonce) {
    // Navigate to edit screen or open an edit dialog
    print("Editing ${annonce.title}");
  }

  void _deleteAnnonce(Annonce annonce) {
    // Show a confirmation dialog before deleting
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete Confirmation'),
          content: Text('Are you sure you want to delete this annonce?'),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text('Delete'),
              onPressed: () {
                // Perform delete operation here
                Navigator.of(context).pop();
                print("Deleted ${annonce.title}");
              },
            ),
          ],
        );
      },
    );
  }
}

class AnnonceList extends StatelessWidget {
  final List<Annonce> annonces;
  final Function(Annonce) onEdit;
  final Function(Annonce) onDelete;

  AnnonceList({
    required this.annonces,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: annonces.length,
      itemBuilder: (context, index) {
        final annonce = annonces[index];
        return AnnonceCard(
          annonce: annonce,
          onEdit: onEdit,
          onDelete: onDelete,
        );
      },
    );
  }
}
