import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/models/services/services_model.dart';
import 'package:automoto/services/Motifs/motifs_service.dart';
import 'package:automoto/widgets/MotifServices/AllMotifServiceDetail.dart';
import 'package:automoto/widgets/home/brand_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AllMotifWidget extends StatefulWidget {
  const AllMotifWidget({super.key});

  @override
  State<AllMotifWidget> createState() => _AllMotifWidgetState();
}

class _AllMotifWidgetState extends State<AllMotifWidget> {
  late Future<List<Motifs>> futureMotifs;
  final MotifsService _motifsService = MotifsService();

  List<Motifs> _motifsList = [];

  @override
  void initState() {
    super.initState();
    futureMotifs = _motifsService.fetchAllMotifs();
    _loadMotifs();
  }

  //Load listes des motifs
  // Future<void> _loadMotifs() async {
  //   try {
  //     List<Motifs> motifs = await _motifsService.fetchAllMotifs();
  //     setState(() {
  //       _motifsList = motifs;
  //     });
  //   } catch (e) {
  //     Fluttertoast.showToast(
  //         msg: 'Erreur lors de la récupération des Motifs: $e',
  //         toastLength: Toast.LENGTH_LONG,
  //         gravity: ToastGravity.BOTTOM);
  //   }
  // }

  @override
  void dispose() {
    // Cleanup resources if needed (e.g., canceling timers, stream subscriptions)
    super.dispose();
  }

//Load list of motifs
  Future<void> _loadMotifs() async {
    try {
      List<Motifs> motifs = await _motifsService.fetchAllMotifs();
      // Check if the widget is still mounted before calling setState
      if (mounted) {
        setState(() {
          _motifsList = motifs;
        });
      }
    } catch (e) {
      // Handle error (optional)
      Fluttertoast.showToast(
        msg: 'Erreur lors de la récupération des Motifs: $e',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }

  Future<List<Services>> _loadServicesByMotif(int motifId) async {
    try {
      return await _motifsService.fetchAllServicesByMotifId(motifId);
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Erreur lors de la récupération des Services d\'un Motif: $e',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
      );
      return [];
    }
  }

  String truncateMotifName(String name, int maxLength) {
    return name.length > maxLength
        ? '${name.substring(0, maxLength)}...'
        : name;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Motifs>>(
      future: futureMotifs,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 0.0),
              child: SingleChildScrollView(
                scrollDirection:
                    Axis.horizontal, // Permet le défilement vertical
                child: Row(
                  // Remplacez Row par Column pour l'empilement vertical
                  children: List.generate(5, (index) => const BrandSkeleton()),
                ),
              ),
            ),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Text("Erreur de chargement: ${snapshot.error}"),
          );
        } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
          return SizedBox(
            height: 100, // Ajuster selon les besoins
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final motif = snapshot.data![index];
                IconData icon =
                    _getMotifIcon(motif.name ?? ""); // Obtention de l'icône
                Color color = _getMotifColor(motif.name ?? "");
                final truncatedMotifName =
                    truncateMotifName(motif.name ?? "Aucun nom", 9);

                return GestureDetector(
                  onTap: () async {
                    List<Services> services =
                        await _loadServicesByMotif(motif.id!);
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => AllMotifServiceDetail(
                                motif: motif, services: services)));
                  },
                  child: Row(
                    children: [
                      _buildOrderIcon(
                        icon, // Icône dynamique
                        truncatedMotifName, // Nom du motif
                        color,
                      ),
                      SizedBox(
                        width: 20,
                      )
                    ],
                  ),
                );
              },
            ),
          );
        } else {
          return const Center(
            child: Text("Aucun Motif disponible"),
          );
        }
      },
    );
  }

  Widget _buildMyServicesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Mes Services',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: [
            _buildOrderIcon(Icons.build, 'Entretien', Colors.orange),
            _buildOrderIcon(
                Icons.fact_check, 'Contrôle technique', Colors.green),
            _buildOrderIcon(Icons.engineering, 'Diagnostique', Colors.blue),
            _buildOrderIcon(Icons.car_repair, 'Réparation', Colors.red),
            _buildOrderIcon(
                Icons.miscellaneous_services, 'Vidange', Colors.purple),
            _buildOrderIcon(
                Icons.check_circle, 'AutoMoto Entretien', Colors.teal),
          ],
        ),
      ],
    );
  }

  Widget _buildOrderIcon(IconData icon, String motifName, Color motifColor) {
    return Column(
      children: [
        Container(
          width: 60, // Largeur du cercle
          height: 60, // Hauteur du cercle
          decoration: BoxDecoration(
            color: Colors.grey[200], // Fond gris
            shape: BoxShape.circle, // Forme circulaire
          ),
          child: Icon(
            icon,
            color: Colors.blue, // Icône en noir
            size: 24, // Taille de l'icône
          ),
        ),
        const SizedBox(height: 8),
        Text(
          motifName,
          style: TextStyle(
            fontSize: 12,
            color: Colors.black, // Couleur du texte
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  IconData _getMotifIcon(String motifName) {
    switch (motifName) {
      case 'Entretien':
        return Icons.build;
      case 'Réparation':
        return Icons.car_repair;
      case 'Contrôle technique':
        return Icons.fact_check;
      case 'Diagnostic':
        return Icons.engineering;
      case 'Autres Services':
        return Icons.check_circle;
      default:
        return Icons.settings; // Icône par défaut
    }
  }

  Color _getMotifColor(String motifName) {
    switch (motifName) {
      case 'Entretien':
        return Colors.orange;
      case 'Réparation':
        return Colors.blueAccent;
      case 'Contrôle technique':
        return Colors.green;
      case 'Diagnostic':
        return Colors.red;
      case 'Autres Services':
        return Colors.blue;
      default:
        return Colors.grey; // Couleur par défaut
    }
  }
}
