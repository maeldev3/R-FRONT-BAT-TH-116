import 'package:automoto/widgets/MotifServices/allMotifWidget.dart';
import 'package:automoto/widgets/SpecialOffertCar/special_offert_car.dart';
import 'package:flutter/material.dart';
import '../models/brand.dart';
import '../repositories/brand_repository.dart';
import '../widgets/home/brand_icon.dart';
import '../widgets/home/car_card.dart';
import '../widgets/home/garage_action_card.dart';
import '../widgets/home/brand_skeleton.dart';
import '../screens/brand/list_brand.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _brandRepository = BrandRepository();
  List<Brand> listbrands = [];
  bool isLoading = true;

  final List<Map<String, dynamic>> garageActions = [
    {
      'action': 'Entretien',
      'services': [
        'Vidange',
        'Révision',
        'Contrôle des freins',
        'Contrôle des pneus'
      ]
    },
    {
      'action': 'Réparation',
      'services': [
        'Réparation moteur',
        'Changement de pare-brise',
        'Réparation des freins'
      ]
    },
    {
      'action': 'Contrôle technique',
      'services': [
        'Contrôle des émissions',
        'Vérification des éclairages',
        'Test des freins'
      ]
    },
    {
      'action': 'Diagnostic',
      'services': [
        'Diagnostic électronique',
        'Analyse des systèmes de sécurité',
        'Diagnostic moteur'
      ]
    },
  ];

  @override
  void initState() {
    super.initState();
    fetchBrands();
  }

  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Brand> fetchedBrand = await _brandRepository.fetchBrands();
      setState(() {
        listbrands = fetchedBrand;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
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
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          // padding: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.only(top: 20, left: 16, right: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Barre de recherche
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Recherche',
                        prefixIcon: Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[200],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                      ),
                      style: TextStyle(
                        fontSize:
                            14, // Diminuez cette valeur pour réduire la taille de la police
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  // IconButton(
                  //   icon: Icon(Icons.tune, color: Colors.blue),
                  //   onPressed: () {},
                  // ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors
                          .grey[300], // Couleur de fond grise pour l'icône
                      borderRadius:
                          BorderRadius.circular(12), // Arrondir les coins
                    ),
                    child: IconButton(
                      icon: Icon(Icons.tune,
                          color: Colors.blue), // Couleur de l'icône
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Les services du garages',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey[800],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),

              const AllMotifWidget(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Offres',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey[800],
                    ),
                  ),
                  TextButton(
                      onPressed: () {},
                      child: Text('Voir Tout',
                          style: TextStyle(color: Colors.blue))),
                ],
              ),
              SizedBox(height: 10),
              // Section Voiture Populaire
              SizedBox(
                height: 250,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    SpecialOfferCard(),
                  ],
                ),
              ),
              SizedBox(height: 15),

              // Section Marque
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Marques',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Text(
                  //   'Voir Tout',
                  //   style: TextStyle(
                  //     fontSize: 16,
                  //     color: Colors.blue,
                  //     // BrandIconAll
                  //   ),
                  // ),
                  GestureDetector(
                    onTap: () {
                      // Naviguer vers la page BrandIconAll
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //       builder: (context) => BrandListScreen()),
                      // );
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  BrandListScreen(),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            const begin = Offset(1.0, 0.0); // Commence à droite
                            const end = Offset
                                .zero; // Se termine à la position d'origine
                            final tween = Tween(begin: begin, end: end);
                            final offsetAnimation = animation.drive(tween);

                            return SlideTransition(
                              position: offsetAnimation,
                              child: child, // La nouvelle page
                            );
                          },
                        ),
                      );
                    },
                    child: Text(
                      'Voir Tout',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: 10),

              // SingleChildScrollView(
              //   scrollDirection: Axis.horizontal,
              //   child: Row(
              //     children: listbrands
              //         .map<Widget>((brand) => BrandIcon(
              //               imageUrl: brand.url ?? '',
              //               brandName: brand.name ?? '',
              //             ))
              //         .toList(),
              //   ),
              // ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: isLoading
                      ? List.generate(
                          5, (index) => BrandSkeleton()) // Affiche 5 skeletons
                      : listbrands
                          .map<Widget>((brand) => BrandIcon(
                                imageUrl: brand.url ?? '',
                                brandName: brand.name ?? '',
                                brandId: brand.id ?? '',
                              ))
                          .toList(),
                ),
              ),
              SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Annonces',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Voir Tout',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              CarCard(), // Utilisation du widget CarCard

              SizedBox(height: 10),

              GarageActionCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget serviceCard(String title, String mechanic, double price, double rating,
      String tag, String imageUrl) {
    return Container(
      width: 200,
      margin: EdgeInsets.symmetric(horizontal: 8),
      child: Card(
        elevation: 4, // Adding elevation for shadow effect
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Service Image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 8),

              // Service Information
              Text(
                title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4),
              Text(
                mechanic,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              SizedBox(height: 8),

              // Rating and Price
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 18),
                      SizedBox(width: 2),
                      Text('$rating', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '\$$price',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4),

              // Tag
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.yellow.shade700,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  tag,
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
