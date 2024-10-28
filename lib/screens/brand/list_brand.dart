import 'package:flutter/material.dart';
import '../../models/brand.dart';
import '../../repositories/brand_repository.dart';

class BrandIconAll extends StatelessWidget {
  final String imageUrl;
  final String brandName;

  const BrandIconAll(
      {Key? key, required this.imageUrl, required this.brandName})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: 8.0), // Ajoute de l'espace à gauche et à droite
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[200],
            radius: 30,
            child: Image.network(imageUrl, height: 35, width: 35),
          ),
          SizedBox(height: 8),
          Text(brandName),
        ],
      ),
    );
  }
}

class BrandListScreen extends StatefulWidget {
  @override
  _BrandListScreenState createState() => _BrandListScreenState();
}

class _BrandListScreenState extends State<BrandListScreen> {
  List<Brand> listbrands = []; // Liste des marques
  bool isLoading = true; // État de chargement
  final _brandRepository = BrandRepository();
  @override
  void initState() {
    super.initState();
    fetchBrands(); // Charge les marques lors de l'initialisation
  }

  void fetchBrands() async {
    try {
      List<Brand> fetchedBrand = await _brandRepository.fetchBrands();
      setState(() {
        listbrands = fetchedBrand; // Met à jour la liste des marques
        isLoading = false; // Met à jour l'état de chargement
      });
    } catch (error) {
      setState(() {
        isLoading = false; // Met à jour l'état de chargement en cas d'erreur
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des marques : $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Liste des Marques'),
      ),
      body: isLoading
          ? Center(
              child: CircularProgressIndicator()) // Indicateur de chargement
          : SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: listbrands
                    .map<Widget>((brand) => BrandIconAll(
                          imageUrl: brand.url ?? '', // Gérer les URL null
                          brandName: brand.name ?? '', // Gérer les noms null
                        ))
                    .toList(),
              ),
            ),
    );
  }
}
