import 'package:flutter/material.dart';
import '../../../models/observation.dart';
import '../../../repositories/observation_repository.dart';

class ObservationList extends StatefulWidget {
  final int categoryId;
  final Function(Observation) onObservationSelected;

  ObservationList({
    required this.categoryId,
    required this.onObservationSelected,
  });

  @override
  _ObservationListState createState() => _ObservationListState();
}

class _ObservationListState extends State<ObservationList> {
  late Future<List<Observation>> futureObservations;
  Observation? selectedObservation;

  @override
  void initState() {
    super.initState();
    _loadObservations();
  }

  @override
  void didUpdateWidget(ObservationList oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Si le categoryId a changé, recharger les observations
    if (oldWidget.categoryId != widget.categoryId) {
      _loadObservations();
      // Réinitialiser l'observation sélectionnée si la catégorie change
      setState(() {
        selectedObservation = null;
      });
    }
  }

  void _loadObservations() {
    setState(() {
      futureObservations =
          ObservationRepository().fetchObservationsCategory(widget.categoryId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Observation>>(
      future: futureObservations,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Erreur: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('Aucune observation trouvée.'));
        }

        final observations = snapshot.data!;

        // return Container(
        //   constraints: BoxConstraints(
        //     maxWidth: 300,
        //   ),
        //   child: DropdownButtonHideUnderline(
        //     child: DropdownButton<Observation>(
        //       value: selectedObservation,
        //       hint: Text('Sélectionnez une observation'),
        //       isExpanded:
        //           true, // Permet au DropdownButton d'occuper tout l'espace disponible
        //       items: observations.map((observation) {
        //         return DropdownMenuItem<Observation>(
        //           value: observation,
        //           child: Text(
        //             observation.description,
        //             // overflow: TextOverflow.ellipsis,
        //             // softWrap: true,
        //           ),
        //         );
        //       }).toList(),
        //       onChanged: (Observation? newValue) {
        //         setState(() {
        //           selectedObservation = newValue;
        //         });
        //         if (newValue != null) {
        //           widget.onObservationSelected(newValue);
        //         }
        //       },
        //     ),
        //   ),
        // );

        return Container(
          constraints: BoxConstraints(
            maxWidth: 350, // Augmente légèrement la largeur maximale
          ),
          padding: EdgeInsets.all(16), // Ajoute un espacement interne
          decoration: BoxDecoration(
            color: Colors.grey[200], // Arrière-plan clair et professionnel
            borderRadius: BorderRadius.circular(12), // Coins arrondis
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2), // Ombre douce
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3), // Décalage de l'ombre
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<Observation>(
              value: selectedObservation,
              hint: Text(
                'Sélectionnez une observation',
                style: TextStyle(
                  color: Colors.blueGrey, // Couleur de l'indication
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              isExpanded:
                  true, // Permet au DropdownButton d'occuper tout l'espace disponible
              icon: Icon(Icons.arrow_drop_down,
                  color: Colors.blueGrey), // Icône personnalisée
              dropdownColor: Colors.white, // Couleur du menu déroulant
              borderRadius:
                  BorderRadius.circular(12), // Coins arrondis pour le menu
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87, // Couleur des éléments de la liste
                fontWeight: FontWeight.normal,
              ),
              items: observations.map((observation) {
                return DropdownMenuItem<Observation>(
                  value: observation,
                  child: Text(
                    observation.description,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                );
              }).toList(),
              onChanged: (Observation? newValue) {
                setState(() {
                  selectedObservation = newValue;
                });
                if (newValue != null) {
                  widget.onObservationSelected(newValue);
                }
              },
            ),
          ),
        );
      },
    );
  }
}
