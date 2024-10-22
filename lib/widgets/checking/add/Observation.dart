// import 'package:flutter/material.dart';
// import '../../../models/observation.dart';
// import '../../../repositories/observation_repository.dart';

// class ObservationList extends StatefulWidget {
//   final int categoryId;

//   ObservationList({required this.categoryId});

//   @override
//   _ObservationListState createState() => _ObservationListState();
// }

// class _ObservationListState extends State<ObservationList> {
//   late Future<List<Observation>> futureObservations;

//   @override
//   void initState() {
//     super.initState();
//     futureObservations =
//         ObservationRepository().fetchObservationsCategory(widget.categoryId);
//   }

//   Future<void> _refreshObservations() async {
//     setState(() {
//       futureObservations =
//           ObservationRepository().fetchObservationsCategory(widget.categoryId);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<List<Observation>>(
//       future: futureObservations,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         } else if (snapshot.hasError) {
//           return Center(child: Text('Erreur: ${snapshot.error}'));
//         } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return Center(child: Text('Aucune observation trouvée.'));
//         }

//         // Afficher la liste des observations
//         return RefreshIndicator(
//           onRefresh: _refreshObservations,
//           child: ListView.builder(
//             itemCount: snapshot.data!.length,
//             itemBuilder: (context, index) {
//               return ObservationItem(observation: snapshot.data![index]);
//             },
//           ),
//         );
//       },
//     );
//   }
// }

// class ObservationItem extends StatelessWidget {
//   final Observation observation;

//   ObservationItem({required this.observation});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: EdgeInsets.symmetric(vertical: 8.0),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Text(
//           observation.description,
//           style: TextStyle(fontSize: 14, color: Colors.black54),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../../../models/observation.dart';
// import '../../../repositories/observation_repository.dart';

// class ObservationList extends StatefulWidget {
//   final int categoryId;

//   ObservationList({required this.categoryId});

//   @override
//   _ObservationListState createState() => _ObservationListState();
// }

// class _ObservationListState extends State<ObservationList> {
//   late Future<List<Observation>> futureObservations;

//   @override
//   void initState() {
//     super.initState();
//     futureObservations =
//         ObservationRepository().fetchObservationsCategory(widget.categoryId);
//   }

//   Future<void> _refreshObservations() async {
//     setState(() {
//       futureObservations =
//           ObservationRepository().fetchObservationsCategory(widget.categoryId);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<List<Observation>>(
//       future: futureObservations,
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         } else if (snapshot.hasError) {
//           return Center(child: Text('Erreur: ${snapshot.error}'));
//         } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return Center(child: Text('Aucune observation trouvée.'));
//         }

//         // Afficher la liste des observations
//         return RefreshIndicator(
//           onRefresh: _refreshObservations,
//           child: ListView.builder(
//             shrinkWrap: true, // Permet à ListView de s'adapter dans une colonne
//             physics: AlwaysScrollableScrollPhysics(),
//             itemCount: snapshot.data!.length,
//             itemBuilder: (context, index) {
//               return ObservationItem(observation: snapshot.data![index]);
//             },
//           ),
//         );
//       },
//     );
//   }
// }

// class ObservationItem extends StatelessWidget {
//   final Observation observation;

//   ObservationItem({required this.observation});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: EdgeInsets.symmetric(vertical: 8.0),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Text(
//           observation.description,
//           style: TextStyle(fontSize: 14, color: Colors.black54),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../../models/observation.dart';
import '../../../repositories/observation_repository.dart';

class ObservationList extends StatefulWidget {
  final int categoryId;

  ObservationList({required this.categoryId});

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

class ObservationItem extends StatelessWidget {
  final Observation observation;

  ObservationItem({required this.observation});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          observation.description,
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ),
    );
  }
}
