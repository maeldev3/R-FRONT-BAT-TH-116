import 'package:flutter/material.dart';
import '../repositories/vehicle_repository.dart';
import '../models/vehicle.dart';
import './vehicule/VehicleDetailScreen.dart';
import '../repositories/brand_repository.dart';
import '../models/brand.dart';
import '../widgets/vehucle/list/menu_floating.dart';
import '../../config.dart';
import '../screens/vehicule/list_vehicule.dart';
import '../../widgets/vehucle/list/vehicle_item.dart';

class VehicleScreen extends StatefulWidget {
  const VehicleScreen({Key? key}) : super(key: key);

  @override
  _VehicleScreenState createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
  final VehicleRepository vehicleRepository = VehicleRepository();
  List<Vehicle> vehicles = [];
  bool isLoading = true;

  final _brandRepository = BrandRepository();
  List<Brand> listbrands = [];

  @override
  void initState() {
    super.initState();
    fetchVehicles();
    fetchBrands();
  }

  void fetchVehicles() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Vehicle> fetchedVehicles = await vehicleRepository.fetchVehicles();
      setState(() {
        vehicles = fetchedVehicles;
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des véhicules : $error'),
        ),
      );
    }
  }

  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });
    try {
      List<Brand> fetchedBrand = await _brandRepository.fetchBrands();
      setState(() {
        listbrands = fetchedBrand;
        print(
            'Liste des marques: ${listbrands.map((brand) => brand.name).toList()}');
        isLoading = false;
      });
    } catch (error) {
      setState(() {
        isLoading = false;
      });
      print('Erreur lors du chargement des marques : $error');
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
      body: Stack(
        // Utilisez Stack pour superposer le menu radial
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Brand Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Marques',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                _buildBrandFilter(),
                SizedBox(height: 20),

                // Top Rated Section
                _buildSectionTitle('Voiture', () {}),
                SizedBox(height: 10),

                // isLoading
                //     ? Center(child: CircularProgressIndicator())
                //     : vehicles.isEmpty
                //         ? Center(child: Text('Aucun véhicule trouvé.'))
                //         : _buildVehicleList(),

                if (isLoading)
                  Center(child: CircularProgressIndicator())
                else if (vehicles.isEmpty)
                  Center(child: Text('Aucun véhicule trouvé.'))
                else
                  ...vehicles
                      .map((vehicle) => VehicleItem(vehicle: vehicle))
                      .toList(),

                SizedBox(height: 20),

                // Luxury Cars Section
                _buildSectionTitle('Auto Moto', () {}),
                _buildLuxuryVehicleList(),
              ],
            ),
          ),
          Positioned(
            bottom: 10, // Position du bouton à partir du bas
            right: 10, // Position du bouton à partir de la droite
            child: MenuFloatingButton(), // Ajouter le menu flottant ici
          ),
        ],
      ),
    );
  }

  // Helper widget for section titles
  Widget _buildSectionTitle(String title, VoidCallback onSeeAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        GestureDetector(
          onTap: () {
            // Remplacez cette ligne par votre logique de navigation
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const ListVehicleScreen()),
            );
          },
          child: Text(
            'Voir Tout',
            style: TextStyle(color: Colors.blue),
          ),
        ),
      ],
    );
  }

  Widget _buildBrandFilter() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // Ajoutez le bouton "All" ici
          _buildAllButton(),
          SizedBox(width: 16), // Espacement entre "All" et les marques
          // Affichez chaque marque
          ...listbrands.map<Widget>((brand) {
            return Row(
              children: [
                // Appeler _buildBrandButton pour chaque marque
                _buildBrandButton(brand.url ?? '', brand.name ?? ''),
                SizedBox(width: 16), // Espacement entre les marques
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildAllButton() {
    return ElevatedButton(
      onPressed: () {
        // Action à réaliser lors du clic sur le bouton "All"
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue, // Couleur de fond bleu
        foregroundColor: Colors.white, // Couleur du texte
        elevation: 0, // Élévation
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // Arrondi des coins
        ),
      ),
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: 12), // Espacement horizontal
        child: Text(
          'Tous', // Texte du bouton
          style: TextStyle(
            fontSize: 16, // Taille du texte
            fontWeight: FontWeight.bold, // Gras
          ),
        ),
      ),
    );
  }

  Widget _buildBrandButton(String imageUrl, String name) {
    return ElevatedButton(
      onPressed: () {
        // Action à réaliser lors du clic sur le bouton de la marque
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[200], // Couleur de fond
        foregroundColor: Colors.black, // Couleur du texte
        elevation: 0, // Élévation
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // Arrondi des coins
        ),
      ),
      child: Row(
        mainAxisSize:
            MainAxisSize.min, // Pour que le bouton prenne la taille du contenu
        children: [
          // Afficher l'image de la marque
          CircleAvatar(
            backgroundColor: Colors.grey[200], // Couleur de fond de l'avatar
            radius: 20, // Taille du cercle
            child: ClipOval(
              child: Image.network(
                imageUrl,
                height: 30, // Hauteur de l'image
                width: 30, // Largeur de l'image
                fit: BoxFit.cover, // Ajustement de l'image
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.error,
                      size:
                          30); // Afficher une icône d'erreur si l'image ne se charge pas
                },
              ),
            ),
          ),
          SizedBox(width: 2), // Espacement entre l'image et le nom
          Text(
            name,
            style: TextStyle(
              fontSize: 16, // Taille du texte
              fontWeight: FontWeight.bold, // Gras
            ),
          ),
        ],
      ),
    );
  }

  // Top rated vehicles list from the fetched data
  // Widget _buildVehicleList() {
  //   return Column(
  //     children: vehicles.map((vehicle) {
  //       return _buildVehicleItem(
  //           vehicle.marque ?? 'Marque non spécifiée',
  //           vehicle.puissance,
  //           vehicle.kilometrage,
  //           vehicle.kilometrage != null
  //               ? '${vehicle.kilometrage} (${vehicle.puissance})'
  //               : 'Aucune évaluation disponible',
  //           vehicle.images.isNotEmpty
  //               ? vehicle.images[0].url
  //               : AppConfig.defaultvehicule,
  //           vehicle);
  //     }).toList(),
  //   );
  // }

  // Widget _buildVehicleItem(String marque, puissance, kilometrage, String rating,
  //     String imageUrl, vehicle) {
  //   return Container(
  //     margin: EdgeInsets.only(bottom: 16),
  //     padding: EdgeInsets.all(12),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(12),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.grey.withOpacity(0.2),
  //           spreadRadius: 2,
  //           blurRadius: 5,
  //           offset: Offset(0, 3),
  //         ),
  //       ],
  //     ),
  //     child: Row(
  //       children: [
  //         // Image de la voiture
  //         ClipRRect(
  //           borderRadius: BorderRadius.circular(12),
  //           child: Image.network(
  //             imageUrl,
  //             height: 120,
  //             width: 150,
  //             fit: BoxFit.cover,
  //             errorBuilder: (context, error, stackTrace) {
  //               return Image.network(
  //                 AppConfig.defaultvehicule,
  //                 height: 100,
  //                 width: 100,
  //                 fit: BoxFit.cover,
  //               );
  //             },
  //           ),
  //         ),
  //         SizedBox(width: 10),

  //         // Informations du véhicule
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 marque ?? "",
  //                 style: TextStyle(
  //                   fontWeight: FontWeight.bold,
  //                   fontSize: 16,
  //                 ),
  //                 overflow: TextOverflow.ellipsis,
  //                 maxLines: 1,
  //               ),

  //               SizedBox(height: 5),
  //               Row(
  //                 children: [
  //                   // Icône de puissance
  //                   Icon(
  //                     Icons.flash_on,
  //                     color: Colors.blue,
  //                     size: 20,
  //                   ),
  //                   SizedBox(width: 8),
  //                   Text(
  //                     puissance ?? "",
  //                     style: TextStyle(
  //                       fontSize: 14,
  //                       color: Colors.grey,
  //                     ),
  //                     overflow: TextOverflow.ellipsis,
  //                     maxLines: 1,
  //                   ),
  //                 ],
  //               ),

  //               SizedBox(height: 5),
  //               Row(
  //                 children: [
  //                   Icon(Icons.star, color: Colors.yellow, size: 16),
  //                   SizedBox(width: 5),
  //                   Text(
  //                     '$kilometrage km',
  //                     style: TextStyle(fontSize: 12),
  //                   ),
  //                 ],
  //               ),
  //               SizedBox(height: 10),
  //               // Bouton "Buy Now"
  //               ElevatedButton(
  //                 onPressed: () {
  //                   Navigator.push(
  //                     context,
  //                     MaterialPageRoute(
  //                       builder: (context) =>
  //                           VehicleDetailScreen(vehicle: vehicle),
  //                     ),
  //                   );
  //                 },
  //                 style: ElevatedButton.styleFrom(
  //                   backgroundColor: Colors.blueAccent,
  //                   foregroundColor: Colors.white,
  //                   minimumSize:
  //                       Size(90, 40), // Ajuste la largeur et la hauteur
  //                   padding: EdgeInsets.symmetric(
  //                       horizontal: 16), // Réduit les marges internes
  //                   shape: RoundedRectangleBorder(
  //                     borderRadius: BorderRadius.circular(8),
  //                   ),
  //                 ),
  //                 child: Row(
  //                   mainAxisSize:
  //                       MainAxisSize.min, // S'adapte à la taille du contenu
  //                   children: [
  //                     // Icône cœur
  //                     Container(
  //                       width: 40, // Largeur
  //                       height: 16, // Hauteur
  //                       alignment: Alignment
  //                           .center, // Centre le texte dans le container
  //                       child: Text(
  //                         'Détail',
  //                         style: TextStyle(
  //                           fontSize: 12, // Taille du texte
  //                         ),
  //                       ),
  //                     )

  //                     // Icon(Icons.favorite, size: 20, color: Colors.white),
  //                   ],
  //                 ),
  //               )
  //             ],
  //           ),
  //         ),
  //         SizedBox(width: 10),
  //         Icon(Icons.favorite_border),
  //         // Icon(Icons.favorite, size: 20, color: Colors.red),
  //       ],
  //     ),
  //   );
  // }

// Liste des véhicules de luxe
  Widget _buildLuxuryVehicleList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildVehicleItemLuxeCard(AppConfig.defaultvehicule, 'x'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.defaultmotos, 'q'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.defaultvehicule, 'q'),
          SizedBox(width: 10),
          _buildVehicleItemLuxeCard(AppConfig.defaultvehicule, 'q'),
          SizedBox(width: 10),
        ],
      ),
    );
  }

// Fonction pour construire l'élément de carte de véhicule de luxe
  Widget _buildVehicleItemLuxeCard(String imageUrl, vehicle) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image de la voiture
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              height: 120,
              width: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  'assets/images/car.jpg',
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          SizedBox(width: 10),
          // Icône de favoris
          Icon(Icons.favorite_border),
        ],
      ),
    );
  }
}
