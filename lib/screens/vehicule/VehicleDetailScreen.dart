import 'package:flutter/material.dart';
import '../../models/vehicle.dart';
import '../../config.dart';

class VehicleDetailScreen extends StatefulWidget {
  final Vehicule vehicle;

  const VehicleDetailScreen({Key? key, required this.vehicle})
      : super(key: key);

  @override
  _VehicleDetailScreenState createState() => _VehicleDetailScreenState();
}

class _VehicleDetailScreenState extends State<VehicleDetailScreen> {
  PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            '${widget.vehicle.marque ?? ''} ${widget.vehicle.modele ?? ''}'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                height: 250,
                child: widget.vehicle.images.isNotEmpty
                    ? PageView.builder(
                        controller: _pageController,
                        onPageChanged: (int index) {
                          setState(() {
                            _currentPage = index;
                          });
                        },
                        itemCount: widget.vehicle.images.length,
                        physics:
                            BouncingScrollPhysics(), // Ajout de la propriété physics
                        itemBuilder: (context, index) {
                          return Image.network(
                            widget.vehicle.images[index].url,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.network(
                                AppConfig.defaultmotos, // Image de secours
                                fit: BoxFit.cover,
                              );
                            },
                          );
                        },
                      )
                    : _buildGarageSkeleton(), // Skeleton si pas d'images
              ),
              SizedBox(height: 8),
              // Carousel indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.vehicle.images.isNotEmpty
                      ? widget.vehicle.images.length
                      : 1,
                  (index) => AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 4.0),
                    height: 8.0,
                    width: _currentPage == index ? 12.0 : 8.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentPage == index
                          ? Colors.blue
                          : Colors.grey, // Active or inactive color
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),

              // Vehicle Title and Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Text(
                        '${widget.vehicle.marque ?? ''} ${widget.vehicle.modele ?? ''}',
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 20),
                      SizedBox(width: 4),
                      Text(
                        widget.vehicle.moteur.toString(),
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 8),

              Row(
                children: [
                  _getStatusIcon(widget.vehicle.status),
                  SizedBox(width: 8),
                  Text(
                    widget.vehicle.status ?? 'Global',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              DefaultTabController(
                length: 4, // Correspond au nombre d'onglets
                child: Column(
                  children: [
                    TabBar(
                      labelColor: Colors.blue,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: Colors.blue,
                      tabs: [
                        Tab(text: 'INFORMATIONS GÉNÉRALES'),
                        Tab(text: 'Galerie'),
                        Tab(text: 'Équipement'),
                        Tab(text: 'Sécurité'),
                      ],
                    ),
                    Container(
                      height: 400, // Ajuster selon le contenu
                      child: TabBarView(
                        children: [
                          SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                'Energie : ${widget.vehicle.typeCarburant ?? ""}\n'
                                'Marque : ${widget.vehicle.marque ?? ''}\n'
                                'Modèle : ${widget.vehicle.modele ?? ''}\n'
                                'Boîte de vitesses : ${widget.vehicle.boite_de_vitesse ?? ''}\n'
                                'Puissance fiscale : ${widget.vehicle.puissanceFiscale ?? ''}\n'
                                'Puissance DIN : ${widget.vehicle.puissance ?? ''} ch\n'
                                'Type de moteur : ${widget.vehicle.moteur ?? ''}\n'
                                'Nombre de places : ${widget.vehicle.nombreDePlace ?? ''}\n'
                                'Consommation : ${widget.vehicle.consommation ?? ''}\n'
                                'Type de carburant : ${widget.vehicle.typeCarburant ?? ''}\n'
                                'Garantie : ${widget.vehicle.garantie ?? ''}\n'
                                'Date d\'achat : ${widget.vehicle.dateAchat ?? ''}\n'
                                'Immatriculation : ${widget.vehicle.immatriculation ?? ''}\n'
                                'Kilométrage : ${widget.vehicle.kilometrage ?? ''}\n'
                                'Capacité de la batterie : ${widget.vehicle.capacite_batterie ?? ''}\n'
                                'Assurance : ${widget.vehicle.assurance ?? ''}\n'
                                'Année : ${widget.vehicle.annee ?? ''}\n'
                                'Nombre de porte : ${widget.vehicle.nombre_de_porte ?? ''}\n'
                                'Couleur : ${widget.vehicle.couleur ?? ""}',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),

                          // // Onglet 2 : Galerie
                          // widget.vehicle.images.isNotEmpty
                          //     ? GridView.builder(
                          //         gridDelegate:
                          //             SliverGridDelegateWithFixedCrossAxisCount(
                          //           crossAxisCount: 2,
                          //           crossAxisSpacing: 4.0,
                          //           mainAxisSpacing: 4.0,
                          //         ),
                          //         itemCount: widget.vehicle.images.length,
                          //         itemBuilder: (context, index) {
                          //           return Image.network(
                          //             widget.vehicle.images[index].url,
                          //             fit: BoxFit.cover,
                          //           );
                          //         },
                          //       )
                          //     : Center(child: Text('Aucune image disponible')),

                          widget.vehicle.images.isNotEmpty
                              ? GridView.builder(
                                  shrinkWrap:
                                      true, // Permet au GridView de s'adapter à la taille de son contenu
                                  physics:
                                      NeverScrollableScrollPhysics(), // Désactive le défilement pour éviter les conflits
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2, // Deux images par ligne
                                    crossAxisSpacing: 4.0,
                                    mainAxisSpacing: 4.0,
                                  ),
                                  itemCount: widget.vehicle.images.length > 4
                                      ? 4
                                      : widget.vehicle.images
                                          .length, // Affiche un maximum de 4 éléments
                                  itemBuilder: (context, index) {
                                    return Image.network(
                                      widget.vehicle.images[index].url,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        // Squelette affiché si le chargement de l'image échoue
                                        return _buildSkeletonImage();
                                      },
                                    );
                                  },
                                )
                              : Center(
                                  child:
                                      _buildSkeletonImage(), // Squelette si aucune image n'est disponible
                                ), // Squelette si aucune image n'est disponible

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SingleChildScrollView(
                              // Ajout du défilement vertical
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Équipements :',
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(
                                    height:
                                        8, // Espacement entre le titre et la liste des équipements
                                  ),
                                  ...widget.vehicle.equipements
                                      .map((equipment) {
                                    return equipment.containsKey('name') &&
                                            equipment['name'] != null
                                        ? Text(
                                            '- ${equipment['name']}', // Afficher le nom de chaque équipement
                                            style: TextStyle(fontSize: 16),
                                          )
                                        : SizedBox
                                            .shrink(); // Ne rien afficher si le nom est absent
                                  }).toList(),
                                ],
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SingleChildScrollView(
                              // Ajout du défilement vertical
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Sécurité :',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(
                                      height:
                                          8), // Espacer le titre des équipements
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: widget.vehicle.security
                                        .map((equipment) {
                                      return equipment.containsKey('name') &&
                                              equipment['name'] != null
                                          ? Text(
                                              '- ${equipment['name']}', // Afficher le nom de chaque équipement
                                              style: TextStyle(fontSize: 16),
                                            )
                                          : SizedBox
                                              .shrink(); // Ne rien afficher si le nom est absent
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16),

              // Rent Partner Information
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(AppConfig.motos_1),
                ),
                title: Text(widget.vehicle.kilometrage ?? 'Non spécifié'),
                subtitle: Text('Propriétaire'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.message),
                      color: Colors.blueAccent,
                      onPressed: () {
                        // Action sur le message
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.call),
                      color: Colors.blueAccent,
                      onPressed: () {
                        // Action sur l'appel
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),

              // Price and Book Now Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${widget.vehicle.kilometrage} / km',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Gérer la réservation
                    },
                    child: Text('Réserver maintenant'),
                    style: ElevatedButton.styleFrom(
                        padding:
                            EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

// Fonction de Skeleton
  Widget _buildGarageSkeleton() {
    return Container(
      height: 250,
      width: double.infinity,
      color: Colors.grey[300], // Couleur grise pour simuler le skeleton
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image, // Icône représentant une image par défaut
              color: Colors.grey[600],
              size: 60,
            ),
            const SizedBox(height: 10),
            Text(
              'Aucune image disponible', // Texte par défaut
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkeletonImage() {
    return Container(
      height: 100, // Ajustez la taille selon vos besoins
      width: 100,
      color: Colors.grey[300], // Couleur de base pour le squelette
      child: Center(
        child:
            Icon(Icons.image, color: Colors.grey[500]), // Icône de remplacement
      ),
    );
  }

  Widget _getStatusIcon(String? status) {
    switch (status) {
      case 'vente':
        return Icon(Icons.shopping_cart, color: Colors.green); // Icône de vente
      case 'repare':
        return Icon(Icons.build, color: Colors.blue); // Icône de réparation
      case 'controle':
        return Icon(Icons.check_circle,
            color: Colors.orange); // Icône de contrôle
      // case 'null':
      //   return Icon(Icons.favorite_border,
      //       color: const Color.fromARGB(255, 9, 130, 92));
      default:
        return Icon(Icons.favorite_border,
            color: Colors.grey); // Icône par défaut
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
