import 'package:automoto/models/annonce.dart';
import 'package:automoto/repositories/recentview_repository.dart';
import 'package:automoto/screens/annonce/search_annonce.dart';
import 'package:automoto/themes/code_couleur.dart';
import 'package:automoto/widgets/MotifServices/allMotifWidget.dart';
import 'package:automoto/widgets/SpecialOffertCar/special_offert_car.dart';
import 'package:automoto/widgets/home/info_description_slogan.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/brand.dart';
import '../repositories/brand_repository.dart';
import '../widgets/home/brand_icon.dart';
import '../widgets/home/car_card.dart';
import '../widgets/home/garage_action_card.dart';
import '../widgets/home/brand_skeleton.dart';
import '../screens/brand/list_brand.dart';
// import 'package:automoto/services/websocketService.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _brandRepository = BrandRepository();
  final _recentVeiwRepository = RecentviewRepository();
  List<Brand> listbrands = [];
  List<Annonce> annonces = [];
  bool isLoading = true;
  List<String> _selectedFilters = [];

  String? dropdownValue1;
  String? dropdownValue2;
  String? dropdownValue3;
  String? dropdownValue4;

  final List<String> options1 = ['Option 1.1', 'Option 1.2', 'Option 1.3'];
  final List<String> options2 = ['Option 2.1', 'Option 2.2', 'Option 2.3'];
  final List<String> options3 = ['Option 3.1', 'Option 3.2', 'Option 3.3'];
  final List<String> options4 = ['Option 4.1', 'Option 4.2', 'Option 4.3'];

  int _selectedIndex = 0; // Index du bouton sélectionné

  final List<String> _options = ["Géoloca", "Motifs", "Services", "Types"];

  void _showModalFilter(int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
      ),
      builder: (context) {
        return Container(
          width: MediaQuery.of(context).size.width, // Largeur 100% de l'écran
          padding: EdgeInsets.all(20),
          child: _modalContent(index),
        );
      },
    );
  }

  Widget _modalContent(int index) {
    if (index == 0) {
      return _dateModalContent();
    } else if (index == 1) {
      return _motifModalContent();
    } else if (index == 2) {
      return _popularityModalContent();
    } else {
      return _distanceModalContent();
    }
  }

  // Widget _dateModalContent() {
  //   double _sliderValue = 10;

  //   return StatefulBuilder(
  //     builder: (context, setState) {
  //       return Container(
  //         width:
  //             double.infinity, // Assure que le contenu prend toute la largeur
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Text("Code Postal",
  //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
  //             TextField(
  //               decoration: InputDecoration(
  //                 hintText: "Entrez votre code postal",
  //                 border: OutlineInputBorder(),
  //               ),
  //               keyboardType: TextInputType.number,
  //             ),
  //             SizedBox(height: 20),
  //             Text("Périmètre (km): ${_sliderValue.toInt()} km",
  //                 style: TextStyle(fontSize: 18)),
  //             Slider(
  //               value: _sliderValue,
  //               min: 1,
  //               max: 100,
  //               divisions: 99,
  //               label: "${_sliderValue.toInt()} km",
  //               onChanged: (value) {
  //                 setState(() {
  //                   _sliderValue = value;
  //                 });
  //               },
  //             ),
  //             SizedBox(height: 20),
  //             ElevatedButton(
  //               onPressed: () => Navigator.pop(context),
  //               child: Text("Valider"),
  //               style: ElevatedButton.styleFrom(
  //                 backgroundColor: Colors.red,
  //                 foregroundColor: Colors.white,
  //                 shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(10),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }
  // Widget _dateModalContent() {
  //   RangeValues _rangeValues = RangeValues(10, 50);

  //   return StatefulBuilder(
  //     builder: (context, setState) {
  //       return Container(
  //         width: double.infinity, // Largeur max
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Text("Code Postal",
  //                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
  //             TextField(
  //               decoration: InputDecoration(
  //                 hintText: "Entrez votre code postal",
  //                 border: OutlineInputBorder(),
  //               ),
  //               keyboardType: TextInputType.number,
  //             ),
  //             SizedBox(height: 20),
  //             Text(
  //                 "Périmètre : ${_rangeValues.start.toInt()} km - ${_rangeValues.end.toInt()} km",
  //                 style: TextStyle(fontSize: 18)),
  //             RangeSlider(
  //               values: _rangeValues,
  //               min: 1,
  //               max: 500,
  //               divisions: 99,
  //               labels: RangeLabels(
  //                 "${_rangeValues.start.toInt()} km",
  //                 "${_rangeValues.end.toInt()} km",
  //               ),
  //               onChanged: (RangeValues values) {
  //                 setState(() {
  //                   _rangeValues = values;
  //                 });
  //               },
  //             ),
  //             SizedBox(height: 20),
  //             ElevatedButton(
  //               onPressed: () => Navigator.pop(context),
  //               child: Text("Valider"),
  //               style: ElevatedButton.styleFrom(
  //                 backgroundColor: Colors.red,
  //                 foregroundColor: Colors.white,
  //                 shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(10),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }
  Widget _dateModalContent() {
    RangeValues _rangeValues = RangeValues(10, 50); // Valeurs min et max
    String? _selectedFilter; // Stocke l'option sélectionnée dans le dropdown

    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          width: double.infinity, // Largeur max
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // ✅ Champ Code Postal
              Text("Code Postal",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextField(
                decoration: InputDecoration(
                  hintText: "Entrez votre code postal",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),

              // ✅ Range Slider pour le périmètre
              Text(
                  "Périmètre : ${_rangeValues.start.toInt()} km - ${_rangeValues.end.toInt()} km",
                  style: TextStyle(fontSize: 18)),

              RangeSlider(
                values: _rangeValues,
                min: 1,
                max: 100,
                divisions: 99,
                labels: RangeLabels(
                  "${_rangeValues.start.toInt()} km",
                  "${_rangeValues.end.toInt()} km",
                ),
                onChanged: (RangeValues values) {
                  setState(() {
                    _rangeValues = values;
                  });
                },
              ),

              SizedBox(height: 20),

              // ✅ Dropdown à la place du bouton
              Text("Type de filtre",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: _selectedFilter,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                ),
                hint: Text("Sélectionnez un filtre"),
                items: [
                  DropdownMenuItem(
                      value: "Récent", child: Text("Les plus récents")),
                  DropdownMenuItem(
                      value: "Populaire", child: Text("Les plus populaires")),
                  DropdownMenuItem(
                      value: "Proche", child: Text("Les plus proches")),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedFilter = value;
                  });
                },
              ),

              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _motifModalContent() {
    return Container(
      width: double.infinity, // Largeur maximale
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Motifs",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("Ajoute un filtre basé sur la distance ici."),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Fermer"),
          ),
        ],
      ),
    );
  }

  final List<Map<String, dynamic>> prestations = [
    {"title": "Service A", "selected": false},
    {"title": "Service B", "selected": false},
    {"title": "Service C", "selected": false},
  ];

  Widget _popularityModalContent() {
    return Container(
      width: double.infinity, // Assure la largeur complète
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Popularité",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("Ici, tu peux ajouter un filtre basé sur la popularité."),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: prestations.length,
              itemBuilder: (context, index) {
                final prestation = prestations[index];
                return CheckboxListTile(
                  title: Text(prestation["title"]),
                  value: prestation["selected"],
                  onChanged: (value) {
                    setState(() {
                      prestation["selected"] = value!;
                    });
                  },
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Fermer"),
          ),
        ],
      ),
    );
  }

  Widget _distanceModalContent() {
    return Container(
      width: double.infinity, // Largeur maximale
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Distance",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("Ajoute un filtre basé sur la distance ici."),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Fermer"),
          ),
        ],
      ),
    );
  }

  // late WebSocketService webSocketService;
  bool isLoadingViewRecent = true;

  @override
  void initState() {
    super.initState();
    _selectedFilters =
        List<String>.filled(_options.length, "", growable: false);
    fetchBrands();
    fetchRecentView();
    // webSocketService = WebSocketService();
  }

  void fetchBrands() async {
    setState(() {
      isLoading = true;
    });

    try {
      List<Brand> fetchedBrand = await _brandRepository.fetchBrands();

      // Check if the widget is still mounted before calling setState
      if (mounted) {
        setState(() {
          listbrands = fetchedBrand;
          isLoading = false;
        });
      }
    } catch (error) {
      // Check if the widget is still mounted before calling setState
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des marques : $error'),
        ),
      );
    }
  }

  void fetchRecentView() async {
    setState(() {
      isLoadingViewRecent = true;
    });

    try {
      List<Annonce> fetchedRecent =
          await _recentVeiwRepository.fetchRecentView();

      // Check if the widget is still mounted before calling setState
      if (mounted) {
        setState(() {
          annonces = fetchedRecent;
          isLoadingViewRecent = false;
        });
      }
    } catch (error) {
      // Check if the widget is still mounted before calling setState
      if (mounted) {
        setState(() {
          isLoadingViewRecent = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du chargement des marques : $error'),
        ),
      );
    }
  }

  final List<List<String>> data = [
    ["Titre 1.1", "Titre 1.2", "Titre 1.3"],
    ["Titre 2.1", "Titre 2.2", "Titre 2.3"],
    ["Titre 3.1", "Titre 3.2", "Titre 3.3"],
    ["Titre 4.1", "Titre 4.2", "Titre 4.3"],
  ];

  List<DropdownMenuItem<String>> _getDropdownItems(int index) {
    List<String> items;

    switch (index) {
      case 0:
        items = ["Aujourd'hui", "Cette semaine", "Ce mois"];
        break;
      case 1:
        items = ["Les plus populaires", "Les mieux notés", "Les plus likés"];
        break;
      case 2:
        items = ["Moins de 5km", "Moins de 10km", "Moins de 20km"];
        break;
      default:
        items = ["Option 1", "Option 2", "Option 3"];
    }

    return items.map((item) {
      return DropdownMenuItem<String>(
        value: item,
        child: Text(item),
      );
    }).toList();
  }

  @override
  void dispose() {
    // Cleanup resources if needed (e.g., canceling timers, stream subscriptions)
    super.dispose();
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
              // RichText(
              //     text: TextSpan(
              //         text: "Presentation: ",
              //         style: const TextStyle(fontSize: 15, color: Colors.black),
              //         children: [
              //       TextSpan(
              //         text: 'daddymotors.com',
              //         style: const TextStyle(
              //           color: Colors.blue,
              //           fontSize: 14,
              //           decoration: TextDecoration.underline,
              //         ),
              //         recognizer: TapGestureRecognizer()
              //           ..onTap = () {
              //             _showModal(context, "DaddyMotors.com",
              //                 "DaddyMotors.com révolutionne le monde des véhicules terrestres à moteur en regroupant sur une seule plateforme : des services innovants comme le système de contact par immatriculation (cliquez pour en savoir plus), le contrôle technique avec rapport détaillé (photo/vidéo), et le système de clients mystères pour valoriser l'intégrité des prestataires. Découvrez également notre moteur de recherche intelligent pour des transactions et prestations simplifiées, où transparence, efficacité et sécurité sont nos priorités.");
              //           },
              //       ),
              //       const TextSpan(
              //         text: " et ",
              //         style: TextStyle(color: Colors.black),
              //       ),
              //       TextSpan(
              //         text: "Motors",
              //         style: const TextStyle(
              //           color: Colors.blue,
              //           fontSize: 14,
              //           decoration: TextDecoration.underline,
              //         ),
              //         recognizer: TapGestureRecognizer()
              //           ..onTap = () {
              //             _showModal(context, "Daddy Motors",
              //                 "DaddyMotors.com révolutionne le monde des véhicules terrestres à moteur en regroupant sur une seule plateforme : des services innovants comme le système de contact par immatriculation (cliquez pour en savoir plus), le contrôle technique avec rapport détaillé (photo/vidéo), et le système de clients mystères pour valoriser l'intégrité des prestataires. Découvrez également notre moteur de recherche intelligent pour des transactions et prestations simplifiées, où transparence, efficacité et sécurité sont nos priorités.");
              //           },
              //       ),
              //     ])),
              // Text("Présentation: DaddyMotors.com"),
              // InfoDescriptionSlogan(
              //     presentation: "Présentation: ",
              //     title: 'Daddy Motors',
              //     modalTitle: "NANANA",
              //     modalContent: "modalContent"),
              // Text("Explication"),

              // Padding(
              //   padding: const EdgeInsets.all(5.0),
              //   child: Column(
              //     children: [
              //       _buildRow([
              //         "Entrez vos critères",
              //         "Filtrez les services",
              //         "Précisez vos besoins",
              //         "Accédez aux résultats"
              //       ]),
              //       const SizedBox(height: 16), // Espacement entre les sections
              //       // _buildRow(["Titre 5", "Titre 6", "Titre 7", "Titre 8"]),
              //       // const SizedBox(height: 16),
              //       // _buildRow(["Titre 9", "Titre 10", "Titre 11", "Titre 12"]),
              //     ],
              //   ),
              // ),

              // Text("Filtre"),
              // SizedBox(
              //   height: 10,
              // ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     // Menu déroulant 1
              //     Expanded(
              //       child: _buildDropdown(
              //         label: "Secteur géographique",
              //         value: dropdownValue1,
              //         options: options1,
              //         onChanged: (value) {
              //           setState(() {
              //             dropdownValue1 = value;
              //           });
              //         },
              //       ),
              //     ),
              //     const SizedBox(width: 8),
              //     // Menu déroulant 2
              //     Expanded(
              //       child: _buildDropdown(
              //         label: "Services",
              //         value: dropdownValue2,
              //         options: options2,
              //         onChanged: (value) {
              //           setState(() {
              //             dropdownValue2 = value;
              //           });
              //         },
              //       ),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 16),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     // Menu déroulant 1
              //     Expanded(
              //       child: _buildDropdown(
              //         label: "Secteur géographique",
              //         value: dropdownValue1,
              //         options: options1,
              //         onChanged: (value) {
              //           setState(() {
              //             dropdownValue1 = value;
              //           });
              //         },
              //       ),
              //     ),
              //     const SizedBox(width: 8),
              //     // Menu déroulant 2
              //     Expanded(
              //       child: _buildDropdown(
              //         label: "Services",
              //         value: dropdownValue2,
              //         options: options2,
              //         onChanged: (value) {
              //           setState(() {
              //             dropdownValue2 = value;
              //           });
              //         },
              //       ),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 16),

              // Container(
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(10),
              //     border: Border.all(color: Colors.red),
              //   ),
              //   child: Row(
              //     mainAxisSize: MainAxisSize.min,
              //     children: List.generate(_options.length, (index) {
              //       return Expanded(
              //         child: Row(
              //           mainAxisSize: MainAxisSize.min,
              //           children: [
              //             GestureDetector(
              //               onTap: () {
              //                 setState(() {
              //                   _selectedIndex = index;
              //                 });
              //                 _showModalFilter(index);
              //               },
              //               child: Container(
              //                 padding: EdgeInsets.symmetric(
              //                     vertical: 10, horizontal: 17),
              //                 decoration: BoxDecoration(
              //                   color: _selectedIndex == index
              //                       ? Colors.red
              //                       : Colors.white,
              //                   borderRadius: BorderRadius.horizontal(
              //                     left: index == 0
              //                         ? Radius.circular(10)
              //                         : Radius.zero,
              //                     right: index == _options.length - 1
              //                         ? Radius.circular(10)
              //                         : Radius.zero,
              //                   ),
              //                 ),
              //                 alignment: Alignment.center,
              //                 child: Text(
              //                   _options[index],
              //                   style: TextStyle(
              //                     color: _selectedIndex == index
              //                         ? Colors.white
              //                         : Colors.black,
              //                     fontWeight: FontWeight.bold,
              //                   ),
              //                 ),
              //               ),
              //             ),
              //             if (index < _options.length - 1)
              //               Container(
              //                 width: 1.5, // Bordure rouge bien visible
              //                 height: 40, // Ajuster si besoin
              //                 color: Colors.red,
              //               ),
              //           ],
              //         ),
              //       );
              //     }),
              //   ),
              // ),

              // Container(
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(10),
              //     border: Border.all(color: Colors.red),
              //   ),
              //   child: Row(
              //     mainAxisSize: MainAxisSize.min,
              //     children: List.generate(_options.length, (index) {
              //       return Expanded(
              //         child: Row(
              //           mainAxisSize: MainAxisSize.min,
              //           children: [
              //             Container(
              //               padding: EdgeInsets.symmetric(vertical: 5),
              //               decoration: BoxDecoration(
              //                 color: _selectedIndex == index
              //                     ? Colors.red
              //                     : Colors.white,
              //                 borderRadius: BorderRadius.horizontal(
              //                   left: index == 0
              //                       ? Radius.circular(10)
              //                       : Radius.zero,
              //                   right: index == _options.length - 1
              //                       ? Radius.circular(10)
              //                       : Radius.zero,
              //                 ),
              //               ),
              //               alignment: Alignment.center,
              //               child: DropdownButtonHideUnderline(
              //                 child: DropdownButton<String>(
              //                   value: _selectedFilters[index].isNotEmpty
              //                       ? _selectedFilters[index]
              //                       : null,
              //                   hint: Text(
              //                     _options[index],
              //                     style: TextStyle(
              //                       color: _selectedIndex == index
              //                           ? Colors.white
              //                           : Colors.black,
              //                       fontWeight: FontWeight.bold,
              //                     ),
              //                   ),
              //                   dropdownColor: Colors.white,
              //                   style: TextStyle(
              //                     color: Colors.black,
              //                     fontWeight: FontWeight.bold,
              //                   ),
              //                   onChanged: (String? newValue) {
              //                     setState(() {
              //                       _selectedIndex = index;
              //                       _selectedFilters[index] = newValue!;
              //                     });
              //                   },
              //                   items: _getDropdownItems(index),
              //                 ),
              //               ),
              //             ),
              //             if (index < _options.length - 1)
              //               Container(
              //                 width: 1.5,
              //                 height: 40,
              //                 color: Colors.red,
              //               ),
              //           ],
              //         ),
              //       );
              //     }),
              //   ),
              // ),

              // SizedBox(
              //   height: 10,
              // ),
              Center(
                child: Container(
                  width: double.infinity, // Prend toute la largeur de l'écran
                  margin: const EdgeInsets.symmetric(
                      horizontal: 5.0), // Marges latérales
                  decoration: BoxDecoration(
                    color: CodeCouleur
                        .lightTheme.primaryColor, // Couleur d'arrière-plan
                    borderRadius: BorderRadius.circular(5.0), // Coins arrondis
                  ),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CodeCouleur.lightTheme
                          .primaryColor, // Correspond à la couleur du container
                      elevation: 0, // Retirer l'ombre
                      padding: const EdgeInsets.symmetric(
                          vertical: 10.0), // Ajustement de la hauteur
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(8.0), // Coins arrondis
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  SearchAnnonce(),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            var fadeAnimation =
                                Tween(begin: 0.0, end: 1.0).animate(animation);
                            var slideAnimation =
                                Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
                                    .chain(CurveTween(curve: Curves.easeInOut))
                                    .animate(animation);

                            return FadeTransition(
                              opacity: fadeAnimation,
                              child: SlideTransition(
                                  position: slideAnimation, child: child),
                            );
                          },
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.search,
                      color: Colors.white, // Couleur de l'icône
                    ),
                    label: const Text(
                      'Lancer la recherche',
                      style: TextStyle(
                        color: Colors.white, // Couleur du texte
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 24),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       'Les services du garages',
              //       style: TextStyle(
              //         fontSize: 16,
              //         fontWeight: FontWeight.bold,
              //         color: Colors.blueGrey[800],
              //       ),
              //     ),
              //   ],
              // ),
              // SizedBox(height: 10),

              const AllMotifWidget(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Consultés récemment',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey[800],
                    ),
                  ),
                  // TextButton(
                  //     onPressed: () {},
                  //     child: Text('Voir Tout',
                  //         style: TextStyle(color: Colors.blue))),
                ],
              ),
              SizedBox(height: 10),
              // Section Voiture Populaire
              // SizedBox(
              //   height: 250,
              //   child: ListView(
              //     scrollDirection: Axis.horizontal,
              //     children: [
              //       SpecialOfferCard(),
              //     ],
              //   ),
              // ),

              SizedBox(
                height: 250,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: annonces.map((annonce) {
                    // Sécuriser l'accès aux propriétés en utilisant des opérateurs null-aware (?. et ??)
                    return SpecialOfferCard(
                      title: annonce.title ??
                          'Titre indisponible', // Titre par défaut si null
                      description:
                          annonce.description ?? 'Description non fournie',
                      indicateurDePrix: annonce.indicateur_de_prix ??
                          'Offre équitable', // Offre équitable par défaut si null
                      imageUrl:
                          _getImageUrl(annonce), // Gestion de l'URL d'image
                    );
                  }).toList(),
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
                  GestureDetector(
                    onTap: () {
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

  // Fonction pour gérer l'URL d'image de façon sûre
  String _getImageUrl(Annonce annonce) {
    // Vérifier si l'annonce a un véhicule et si le véhicule a une image URL
    if (annonce.vehicule?.imageUrl?.isNotEmpty ?? false) {
      return annonce
          .vehicule!.imageUrl!; // Retourne l'URL de l'image du véhicule
    } else {
      return 'http://192.168.88.23:8000/storage/images/vehicles/default/default.jpg'; // URL d'image par défaut
    }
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

  Widget _buildRow(List<String> titles) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: titles.map((title) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 1),
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey[200],
            ),
            padding: const EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                title,
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  void _showModal(BuildContext context, String title, String content) {
    // showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true,
    //   shape: RoundedRectangleBorder(
    //     borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
    //   ),
    //   builder: (BuildContext context) {
    //     return Container(
    //       padding: EdgeInsets.all(20),
    //       child: SingleChildScrollView(
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           mainAxisSize: MainAxisSize.min, // Ajuste la hauteur au contenu
    //           children: [
    //             // Header
    //             Row(
    //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //               children: [
    //                 Text(
    //                   "TYYY",
    //                   style: GoogleFonts.nunito(
    //                     fontSize: 18,
    //                     fontWeight: FontWeight.w600,
    //                   ),
    //                 ),
    //                 GestureDetector(
    //                   onTap: () {
    //                     Navigator.pop(context);
    //                   },
    //                   child: Icon(Icons.close, color: Colors.black),
    //                 ),
    //               ],
    //             ),
    //             Divider(height: 20, thickness: 1),

    //             // _additionalDescriptionVehicle(modalContent),
    //           ],
    //         ),
    //       ),
    //     );
    //   },
    // );
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Fermer"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDropdown({
    required String label,
    String? value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          hint: const Text("Sélectionnez"),
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          items: options.map((option) {
            return DropdownMenuItem(
              value: option,
              child: Text(option),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
