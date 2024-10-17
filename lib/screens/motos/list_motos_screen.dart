import 'package:flutter/material.dart';

class ListMotoScreen extends StatefulWidget {
  const ListMotoScreen({super.key});
  @override
  _ListMotoScreen createState() => _ListMotoScreen();
}

class _ListMotoScreen extends State<ListMotoScreen> {
  final List<Map<String, String>> mostSearchedBikes = [
    {
      'name': 'Honda SP 125',
      'price': '\$80,000',
      'image':
          'http://192.168.88.16:8000/storage/images/motos/default/motos.jpg'
    },
    {
      'name': 'Hero Splendor Plus',
      'price': '\$65,000',
      'image':
          'http://192.168.88.16:8000/storage/images/motos/default/motos.jpg'
    },
  ];

  final List<Map<String, String>> recommendedBikes = [
    {
      'name': 'Honda Shine',
      'price': '\$75,000',
      'image':
          'http://192.168.88.16:8000/storage/images/motos/default/motos.jpg'
    },
    {
      'name': 'Bajaj Platina',
      'price': '\$68,000',
      'image':
          'http://192.168.88.16:8000/storage/images/motos/default/motos.jpg'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Hi Scott G!", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.blueAccent, // Apply blueAccent color
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Row(
                  children: [
                    Image.network(
                      'http://192.168.88.16:8000/storage/images/motos/default/motos.jpg',
                      height: 100,
                      width: 100,
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Explore Latest",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Bikes with Prices",
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                          ),
                          child: Text(
                            "Explore",
                            style: TextStyle(color: Colors.blueAccent),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            buildBikeListSection("The most searched Bikes", mostSearchedBikes),
            buildBikeListSection("Recommended Bikes For You", recommendedBikes),
          ],
        ),
      ),
    );
  }

  Widget buildBikeListSection(String title, List<Map<String, String>> bikes) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                child: Text("View all"),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: bikes.length,
              itemBuilder: (context, index) {
                final bike = bikes[index];
                return buildBikeCard(
                    bike['name']!, bike['price']!, bike['image']!);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBikeCard(String name, String price, String image) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Container(
        width: 150,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              image,
              height: 100,
              width: 150,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 8),
            Text(
              name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              price,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            Icon(Icons.favorite_border, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
