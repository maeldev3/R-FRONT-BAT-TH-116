// import 'package:flutter/material.dart';

// class GarageActionCard extends StatelessWidget {
//   final Map<String, dynamic> action;

//   const GarageActionCard({Key? key, required this.action}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       color: Colors.white,
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ExpansionTile(
//           title: Row(
//             children: [
//               Icon(Icons.build, color: Colors.blue, size: 32),
//               SizedBox(width: 16),
//               Expanded(
//                 child: Text(
//                   action['action'],
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black, // Ajout de la couleur du texte
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//             ],
//           ),
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: action['services'].map<Widget>((service) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 4),
//                   child: Row(
//                     children: [
//                       Icon(Icons.check_circle, color: Colors.green, size: 16),
//                       SizedBox(width: 8),
//                       Expanded(
//                         child: Text(
//                           service,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: Colors.black, // Ajout de la couleur du texte
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               }).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class GarageActionCard extends StatelessWidget {
//   final Map<String, dynamic> action;

//   const GarageActionCard({Key? key, required this.action}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(12.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Categories Section
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Categories',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               TextButton(onPressed: () {}, child: Text('See all'))
//             ],
//           ),
//           SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               categoryIcon(Icons.code, 'Coding'),
//               categoryIcon(Icons.campaign, 'Marketing'),
//               categoryIcon(Icons.business, 'Business'),
//             ],
//           ),
//           SizedBox(height: 20),

//           // Popular Course Section
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Popular Course',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               TextButton(onPressed: () {}, child: Text('See all'))
//             ],
//           ),
//           SizedBox(height: 10),

//           // Course Cards
//           SizedBox(
//             height: 250, // Adjust as per your design
//             child: ListView(
//               scrollDirection: Axis.horizontal,
//               children: [
//                 courseCard('Design Thinking Fundamental', 'Robert Green', 180,
//                     4.8, 'Best Seller'),
//                 courseCard('3D Illustration - Basics', 'John Doe', 250, 4.9,
//                     'Recommended'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget categoryIcon(IconData icon, String label) {
//     return Column(
//       children: [
//         CircleAvatar(
//           radius: 30,
//           backgroundColor: Colors.blue.shade100,
//           child: Icon(icon, size: 30, color: Colors.blue),
//         ),
//         SizedBox(height: 8),
//         Text(label),
//       ],
//     );
//   }

//   Widget courseCard(String title, String instructor, double price,
//       double rating, String tag) {
//     return Container(
//       width: 200,
//       margin: EdgeInsets.symmetric(horizontal: 8),
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Course Image Placeholder
//               Container(
//                 height: 100,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.grey.shade300, // Placeholder for image
//                 ),
//               ),
//               SizedBox(height: 8),

//               // Course Information
//               Text(
//                 title,
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 overflow: TextOverflow.ellipsis,
//               ),
//               SizedBox(height: 4),
//               Text(
//                 instructor,
//                 style: TextStyle(color: Colors.grey, fontSize: 14),
//               ),
//               SizedBox(height: 8),

//               // Rating and Price
//               Row(
//                 children: [
//                   Icon(Icons.star, color: Colors.orange, size: 18),
//                   Text('$rating', style: TextStyle(fontSize: 16)),
//                   Spacer(),
//                   Text(
//                     '\$$price',
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 4),
//               // Tag
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: Colors.yellow.shade700,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Text(
//                   tag,
//                   style: TextStyle(color: Colors.white, fontSize: 12),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class GarageActionCard extends StatelessWidget {
//   final Map<String, dynamic> action;

//   const GarageActionCard({Key? key, required this.action}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(12.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Categories Section
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Categories',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey.shade900, // Darker for garage feel
//                 ),
//               ),
//               TextButton(
//                 onPressed: () {},
//                 child: Text('See all', style: TextStyle(color: Colors.orange)),
//               )
//             ],
//           ),
//           SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               categoryIcon(Icons.build, 'Tools'),
//               categoryIcon(Icons.car_repair, 'Repair'),
//               categoryIcon(Icons.oil_barrel, 'Maintenance'),
//             ],
//           ),
//           SizedBox(height: 20),

//           // Popular Course Section
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Garage Courses',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey.shade900,
//                 ),
//               ),
//               TextButton(
//                 onPressed: () {},
//                 child: Text('See all', style: TextStyle(color: Colors.orange)),
//               )
//             ],
//           ),
//           SizedBox(height: 10),

//           // Course Cards
//           SizedBox(
//             height: 250, // Adjust as per your design
//             child: ListView(
//               scrollDirection: Axis.horizontal,
//               children: [
//                 courseCard('Engine Repair Basics', 'Robert Green', 180, 4.8,
//                     'Best Seller'),
//                 courseCard(
//                     'Car Maintenance 101', 'John Doe', 250, 4.9, 'Recommended'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget categoryIcon(IconData icon, String label) {
//     return Column(
//       children: [
//         CircleAvatar(
//           radius: 30,
//           backgroundColor: Colors.grey.shade700, // Industrial color
//           child: Icon(icon, size: 30, color: Colors.orange), // Bright accents
//         ),
//         SizedBox(height: 8),
//         Text(label, style: TextStyle(color: Colors.grey.shade800)),
//       ],
//     );
//   }

//   Widget courseCard(String title, String instructor, double price,
//       double rating, String tag) {
//     return Container(
//       width: 200,
//       margin: EdgeInsets.symmetric(horizontal: 8),
//       child: Card(
//         color: Colors.grey.shade900, // Darker card background
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Course Image Placeholder
//               Container(
//                 height: 100,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.grey.shade800, // Placeholder for image
//                 ),
//               ),
//               SizedBox(height: 8),

//               // Course Information
//               Text(
//                 title,
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.orange.shade200, // Highlighted text
//                 ),
//                 overflow: TextOverflow.ellipsis,
//               ),
//               SizedBox(height: 4),
//               Text(
//                 instructor,
//                 style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
//               ),
//               SizedBox(height: 8),

//               // Rating and Price
//               Row(
//                 children: [
//                   Icon(Icons.star, color: Colors.orange, size: 18),
//                   Text('$rating',
//                       style: TextStyle(
//                           fontSize: 16, color: Colors.orange.shade200)),
//                   Spacer(),
//                   Text(
//                     '\$$price',
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.orange.shade200,
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 4),
//               // Tag
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: Colors.orange.shade700,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Text(
//                   tag,
//                   style: TextStyle(color: Colors.white, fontSize: 12),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class GarageActionCard extends StatelessWidget {
//   const GarageActionCard({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(12.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Categories Section
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Spécialité garages',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               // TextButton(onPressed: () {}, child: Text('See all'))
//             ],
//           ),
//           SizedBox(height: 10),

//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 SizedBox(width: 20),
//                 categoryIcon(Icons.directions_car, 'Réparation Auto',
//                     Colors.red.shade100, Colors.red), // Car Repair
//                 SizedBox(width: 20),
//                 categoryIcon(Icons.motorcycle, 'Réparation Moto',
//                     Colors.green.shade100, Colors.green), // Motorcycle Repair
//                 SizedBox(width: 20),
//                 categoryIcon(Icons.electric_car, 'Systèmes Électriques',
//                     Colors.orange.shade100, Colors.orange), // Electric Systems
//                 SizedBox(width: 20),
//                 categoryIcon(Icons.tune, 'Performance', Colors.purple.shade100,
//                     Colors.purple), // Performance Upgrades
//                 SizedBox(width: 20),
//                 categoryIcon(Icons.directions_car, 'Services de Pneus',
//                     Colors.yellow.shade100, Colors.yellow), // Tire Services
//               ],
//             ),
//           ),

//           SizedBox(height: 20),

//           // Popular Services Section
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 'Garages',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               TextButton(onPressed: () {}, child: Text('Voir Tout'))
//             ],
//           ),
//           SizedBox(height: 10),

//           SizedBox(
//             height: 250, // Adjust as per your design
//             child: ListView(
//               scrollDirection: Axis.horizontal,
//               children: [
//                 serviceCard(
//                   'Changement d\'huile',
//                   'Mécanicien John',
//                   50,
//                   4.8,
//                   'Meilleure Vente',
//                   'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
//                 ),
//                 serviceCard(
//                   'Remplacement de Freins',
//                   'Mécanicien Mike',
//                   120,
//                   4.9,
//                   'Recommandé',
//                   'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }

//   Widget categoryIcon(
//       IconData icon, String label, Color bgColor, Color iconColor) {
//     return Column(
//       children: [
//         CircleAvatar(
//           radius: 30,
//           backgroundColor: bgColor, // Couleur de fond personnalisée
//           child: Icon(icon,
//               size: 30, color: iconColor), // Couleur de l'icône personnalisée
//         ),
//         SizedBox(height: 8),
//         Text(label,
//             style: TextStyle(fontWeight: FontWeight.bold)), // Style du texte
//       ],
//     );
//   }

//   Widget serviceCard(String title, String mechanic, double price, double rating,
//       String tag, String imageUrl) {
//     return Container(
//       width: 200,
//       margin: EdgeInsets.symmetric(horizontal: 8),
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Service Image
//               Container(
//                 height: 100,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   image: DecorationImage(
//                     image: NetworkImage(imageUrl),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 8),

//               // Service Information
//               Text(
//                 title,
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 overflow: TextOverflow.ellipsis,
//               ),
//               SizedBox(height: 4),
//               Text(
//                 mechanic,
//                 style: TextStyle(color: Colors.grey, fontSize: 14),
//               ),
//               SizedBox(height: 8),

//               // Rating and Price
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Icon(Icons.star, color: Colors.orange, size: 18),
//                       Text('$rating', style: TextStyle(fontSize: 16)),
//                     ],
//                   ),
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                     decoration: BoxDecoration(
//                       color: Colors.green.shade300,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       '\$$price',
//                       style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 4),

//               // Tag
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: Colors.yellow.shade700,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Text(
//                   tag,
//                   style: TextStyle(color: Colors.white, fontSize: 12),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class GarageActionCard extends StatelessWidget {
  const GarageActionCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categories Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Spécialité garages',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[800],
                ),
              ),
              // Uncomment if you want a button to see all
              // TextButton(onPressed: () {}, child: Text('Voir Tout', style: TextStyle(color: Colors.blue))),
            ],
          ),
          SizedBox(height: 10),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                SizedBox(width: 20),
                categoryIcon(Icons.directions_car, 'Réparation Auto',
                    Colors.red.shade100, Colors.red),
                SizedBox(width: 20),
                categoryIcon(Icons.motorcycle, 'Réparation Moto',
                    Colors.green.shade100, Colors.green),
                SizedBox(width: 20),
                categoryIcon(Icons.electric_car, 'Systèmes Électriques',
                    Colors.orange.shade100, Colors.orange),
                SizedBox(width: 20),
                categoryIcon(Icons.tune, 'Performance', Colors.purple.shade100,
                    Colors.purple),
                SizedBox(width: 20),
                categoryIcon(Icons.directions_car, 'Services de Pneus',
                    Colors.yellow.shade100, Colors.yellow),
              ],
            ),
          ),

          SizedBox(height: 20),

          // Popular Services Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Garages',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey[800],
                ),
              ),
              TextButton(
                  onPressed: () {},
                  child:
                      Text('Voir Tout', style: TextStyle(color: Colors.blue))),
            ],
          ),
          SizedBox(height: 10),

          SizedBox(
            height: 250,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                serviceCard(
                  'Changement d\'huile',
                  'Mécanicien John',
                  50,
                  4.8,
                  'Meilleure Vente',
                  'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
                ),
                serviceCard(
                  'Remplacement de Freins',
                  'Mécanicien Mike',
                  120,
                  4.9,
                  'Recommandé',
                  'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0',
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget categoryIcon(
      IconData icon, String label, Color bgColor, Color iconColor) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: bgColor,
          child: Icon(icon, size: 30, color: iconColor),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          textAlign: TextAlign.center,
        ),
      ],
    );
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
}
