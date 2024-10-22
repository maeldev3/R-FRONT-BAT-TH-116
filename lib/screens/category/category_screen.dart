import 'package:flutter/material.dart';
import '../../repositories/category_repository.dart';
import '../../models/category/category.dart';

class CategoryListScreen extends StatefulWidget {
  @override
  _CategoryListScreenState createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  late Future<List<Category>> _categories;

  @override
  void initState() {
    super.initState();
    // Initialiser _categories en appelant fetchCategories()
    final categoryRepository = CategoryRepository();
    _categories =
        categoryRepository.fetchCategories(); // Appeler le repository ici
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Catégories'),
      ),
      body: FutureBuilder<List<Category>>(
        future: _categories,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Aucune catégorie trouvée.'));
          }

          final categories = snapshot.data!;
          return ListView.builder(
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return ListTile(
                title: Text(category.name ?? 'Sans nom'),
                subtitle: Text(category.description ?? 'Pas de description'),
              );
            },
          );
        },
      ),
    );
  }
}
