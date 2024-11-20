import 'package:automoto/widgets/Appoitment/all_appoitment.dart';
import 'package:automoto/widgets/Garages/AllGarages/all_garages.dart';
import 'package:flutter/material.dart';
import '../../models/appointement.dart';
import '../../services/api_appointement.dart';
import '../../repositories/appointement_repository.dart';

class ApppointementFormScreen extends StatefulWidget {
  @override
  _AppointementFormScreenState createState() => _AppointementFormScreenState();
}

class _AppointementFormScreenState extends State<ApppointementFormScreen> {
  final _formKey = GlobalKey<FormState>();
  Appointement newApointment = Appointement();
  final _rdvRepository = ApointementRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Listes des Rendez-vous"),
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [AllAppoitment()],
              ),
            )
          ],
        ));
    // SearchSection(),
  }
}

class SearchSection extends StatelessWidget {
  const SearchSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],
      padding: EdgeInsets.fromLTRB(10, 25, 10, 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Recherche',
                    prefixIcon: Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[300], // Couleur de fond grise pour l'icône
                  borderRadius: BorderRadius.circular(12), // Arrondir les coins
                ),
                child: IconButton(
                  icon: Icon(Icons.tune,
                      color: Colors.blue), // Couleur de l'icône
                  onPressed: () {},
                ),
              ),
              SizedBox(
                width: 10,
              ),
            ],
          ),
          SizedBox(
            height: 15,
          ),
        ],
      ),
    );
  }
}
