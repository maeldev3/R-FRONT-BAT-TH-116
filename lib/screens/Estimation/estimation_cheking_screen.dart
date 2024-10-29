import 'package:automoto/models/estimation/estimation.dart';
import 'package:automoto/models/inspections/inspection.dart';
import 'package:automoto/services/Estimation/estimation_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EstimationChekingScreen extends StatefulWidget {
  final Inspections inspections;
  const EstimationChekingScreen({Key? key, required this.inspections})
      : super(key: key);

  @override
  State<EstimationChekingScreen> createState() =>
      _EstimationChekingScreenState();
}

class _EstimationChekingScreenState extends State<EstimationChekingScreen> {
  late Future<List<Estimation>> _estimationCheckingFuture;
  final double tvaRate = 0.2;

  @override
  void initState() {
    super.initState();
    _estimationCheckingFuture = EstimationService()
        .fetchEstimationByInspectionId(widget.inspections.id ?? 0);
  }

  double calculateTotalPrice(List<Estimation> estimations) {
    return estimations.fold(
        0.0, (sum, estimation) => sum + (estimation.prix ?? 0.0));
  }

  double calculateTVA(double total) {
    return (total * tvaRate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Estimation"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(5.0),
                color: Colors.black,
                child: Center(
                  child: Text(
                    "COMMENTAIRES / ESTIMATIONS",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                )),
          ),
          Expanded(
            child: FutureBuilder<List<Estimation>>(
              future: _estimationCheckingFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text("Erreur de chargement : ${snapshot.error}"),
                  );
                } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                  final totalPrice = calculateTotalPrice(snapshot.data!);
                  final tva = calculateTVA(totalPrice);
                  final grandTotal = tva + totalPrice;
                  return Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index) {
                            final estimation = snapshot.data![index];

                            return GestureDetector(
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      spreadRadius: 2,
                                      blurRadius: 6,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            estimation.comments ??
                                                "Aucun Commentaire",
                                            style: GoogleFonts.nunito(
                                                fontSize: 15,
                                                color: Colors.black87),
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          '${estimation.prix?.toStringAsFixed(2) ?? "0.00"} €',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Divider(
                                      thickness: 1,
                                      color: Colors.grey[500],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "TVA (20%):",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${tva.toStringAsFixed(2)} €',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "GRAND TOTAL:",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${grandTotal.toStringAsFixed(2)} €',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                } else {
                  return const Center(
                      child: Text("Aucun éstimation disponible."));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
