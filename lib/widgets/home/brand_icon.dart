import 'package:automoto/screens/brand/model_vehicule.dart';
import 'package:flutter/material.dart';

class BrandIcon extends StatelessWidget {
  final String imageUrl;
  final String brandName;
  final String brandId;

  const BrandIcon(
      {Key? key,
      required this.imageUrl,
      required this.brandName,
      required this.brandId})
      : super(key: key);

  // @override
  // Widget build(BuildContext context) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(
  //         horizontal: 8.0), // Ajoute de l'espace à gauche et à droite
  //     child: Column(
  //       children: [
  //         CircleAvatar(
  //           backgroundColor: Colors.grey[200],
  //           radius: 30,
  //           child: Image.network(imageUrl, height: 35, width: 35),
  //         ),
  //         SizedBox(height: 8),
  //         Text(brandName),
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                BrandModelVehiculScreen(brandId: int.parse(brandId!)),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = 0.0;
              const end = 1.0;
              const curve = Curves.ease;

              var tween =
                  Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
              var scaleAnimation = animation.drive(tween);

              return ScaleTransition(
                scale: scaleAnimation,
                child: child,
              );
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey[200],
              radius: 30,
              child: Image.network(imageUrl, height: 35, width: 35),
            ),
            SizedBox(height: 8),
            Text(brandName),
          ],
        ),
      ),
    );
  }
}
