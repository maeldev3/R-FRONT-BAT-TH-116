import 'package:flutter/material.dart';

Widget buildFilterBrand({
  required String title,
  required IconData icon,
  required BuildContext context,
}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
    elevation: 2,
    margin: EdgeInsets.symmetric(vertical: 8.0),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: Colors.black,
              ),
              SizedBox(
                width: 8.0,
              ),
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.0),
              )
            ],
          ),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(
            onPressed: () {
              // Affiche un texte simple dans la boîte de dialogue
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Info"),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context)
                                .pop(); // Ferme la boîte de dialogue
                          },
                          child: Icon(Icons.close, color: Colors.red),
                        ),
                      ],
                    ),
                    content: Text(
                      "Voici une simple boîte de dialogue avec un texte.",
                      style: TextStyle(fontSize: 16.0),
                    ),
                  );
                },
              );
            },
            child: Text("Seléctionnez marque et modeles"),
          ),
        ],
      ),
    ),
  );
}
