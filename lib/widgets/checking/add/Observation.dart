import 'package:flutter/material.dart';
import '../../../models/observation.dart';
import '../../../repositories/observation_repository.dart';

class ObservationList extends StatefulWidget {
  final int categoryId;
  final Function(Observation) onObservationSelected; // Ajout de la fonction

  ObservationList({
    required this.categoryId,
    required this.onObservationSelected, // Passer la fonction ici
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
    futureObservations =
        ObservationRepository().fetchObservationsCategory(widget.categoryId);
  }

  Future<void> _refreshObservations() async {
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

        // DropdownButton pour sélectionner une observation
        return RefreshIndicator(
          onRefresh: _refreshObservations,
          child: DropdownButton<Observation>(
            hint: Text('Sélectionnez une observation'),
            value: selectedObservation,
            onChanged: (Observation? newValue) {
              setState(() {
                selectedObservation = newValue;

                // Appeler onObservationSelected lorsque l'observation change
                if (newValue != null) {
                  widget.onObservationSelected(newValue);
                }
              });
            },
            items: snapshot.data!
                .map<DropdownMenuItem<Observation>>((observation) {
              return DropdownMenuItem<Observation>(
                value: observation,
                child: Text(observation.description),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
