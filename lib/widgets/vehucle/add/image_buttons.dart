// import 'package:flutter/material.dart';

// class ImageButtons extends StatelessWidget {
//   final VoidCallback onPickImage;
//   final VoidCallback onCaptureImage;

//   const ImageButtons({
//     Key? key,
//     required this.onPickImage,
//     required this.onCaptureImage,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: const Color.fromARGB(255, 1, 10, 27),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//             padding:
//                 EdgeInsets.all(5), // Ajout de padding pour une meilleure taille
//           ),
//           onPressed: onPickImage,
//           child: Icon(Icons.photo_library,
//               color: Colors.white, size: 18), // Taille de l'icône ajustée
//         ),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: const Color.fromARGB(255, 1, 10, 27),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//             padding:
//                 EdgeInsets.all(5), // Ajout de padding pour une meilleure taille
//           ),
//           onPressed: onCaptureImage,
//           child: Icon(Icons.camera_alt,
//               color: Colors.white, size: 18), // Taille de l'icône ajustée
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class ImageButtons extends StatelessWidget {
//   final VoidCallback onPickImage;
//   final VoidCallback onCaptureImage;

//   const ImageButtons({
//     Key? key,
//     required this.onPickImage,
//     required this.onCaptureImage,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: [
//         _buildButton(
//           icon: Icons.photo_library,
//           label: "Photos",
//           color: Colors.blue,
//           onPressed: onPickImage,
//         ),
//         _buildButton(
//           icon: Icons.camera_alt,
//           label: "Camera",
//           color: Colors.green,
//           onPressed: onCaptureImage,
//         ),
//       ],
//     );
//   }

//   Widget _buildButton({
//     required IconData icon,
//     required String label,
//     required Color color,
//     required VoidCallback onPressed,
//   }) {
//     return GestureDetector(
//       onTap: onPressed,
//       child: Container(
//         width: 120,
//         height: 120,
//         decoration: BoxDecoration(
//           color: color
//               .withOpacity(0.1), // Light background with the button's color
//           border: Border.all(color: color, width: 2),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               icon,
//               size: 40,
//               color: color,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: color,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class ImageButtons extends StatelessWidget {
  final VoidCallback onPickImage;
  final VoidCallback onCaptureImage;

  const ImageButtons({
    Key? key,
    required this.onPickImage,
    required this.onCaptureImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButton(
          icon: Icons.photo_library,
          label: "Photos",
          color: Colors.blue,
          onPressed: onPickImage,
        ),
        _buildButton(
          icon: Icons.camera_alt,
          label: "Camera",
          color: Colors.green,
          onPressed: onCaptureImage,
        ),
      ],
    );
  }

  Widget _buildButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 80, // Reduced width
        height: 80, // Reduced height
        decoration: BoxDecoration(
          color: color
              .withOpacity(0.1), // Light background with the button's color
          border:
              Border.all(color: color, width: 1.5), // Adjusted border thickness
          borderRadius:
              BorderRadius.circular(8), // Slightly reduced corner radius
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 24, // Reduced icon size
              color: color,
            ),
            const SizedBox(height: 4), // Reduced spacing
            Text(
              label,
              style: TextStyle(
                fontSize: 12, // Reduced font size
                fontWeight: FontWeight.w500, // Slightly less bold
                color: color,
              ),
              textAlign: TextAlign.center, // Center-align text
            ),
          ],
        ),
      ),
    );
  }
}
