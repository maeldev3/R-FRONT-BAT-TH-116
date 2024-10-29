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

        // return DropdownButton<Observation>(
        //   value: selectedObservation,
        //   hint: Text(
        //     'Sélectionnez une observation',

        //   ),
        //   items: observations.map((observation) {
        //     return DropdownMenuItem<Observation>(
        //       value: observation,
        //       child: Text(
        //         observation.description,
        //         overflow: TextOverflow.ellipsis,
        //         softWrap: true,
        //       ),
        //     );
        //   }).toList(),
        //   onChanged: (Observation? newValue) {
        //     setState(() {
        //       selectedObservation = newValue;
        //     });
        //     if (newValue != null) {
        //       widget.onObservationSelected(newValue);
        //     }
        //   },
        // );

        // return Container(
        //   // width: 20,
        //   // height: 20, // Définissez la largeur que vous souhaitez
        //   child: DropdownButton<Observation>(
        //     value: selectedObservation,
        //     hint: Text('Sélectionnez une observation'),
        //     items: observations.map((observation) {
        //       return DropdownMenuItem<Observation>(
        //         value: observation,
        //         child: Text(
        //           observation.description,
        //           // overflow: TextOverflow.ellipsis,
        //           // softWrap: true,
        //         ),
        //       );
        //     }).toList(),
        //     onChanged: (Observation? newValue) {
        //       setState(() {
        //         selectedObservation = newValue;
        //       });
        //       if (newValue != null) {
        //         widget.onObservationSelected(newValue);
        //       }
        //     },
        //   ),
        // );

        return Container(
          constraints: BoxConstraints(
            maxWidth: 300,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<Observation>(
              value: selectedObservation,
              hint: Text('Sélectionnez une observation'),
              isExpanded:
                  true, // Permet au DropdownButton d'occuper tout l'espace disponible
              items: observations.map((observation) {
                return DropdownMenuItem<Observation>(
                  value: observation,
                  child: Text(
                    observation.description,
                    // overflow: TextOverflow.ellipsis,
                    // softWrap: true,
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
