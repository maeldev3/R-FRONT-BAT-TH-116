import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InfoAnnoncesection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String modalTitle;
  final List<Map<String, String>> modalContent;

  const InfoAnnoncesection({
    Key? key,
    required this.icon,
    required this.title,
    required this.modalTitle,
    required this.modalContent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
          ),
          builder: (BuildContext context) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        modalTitle,
                        style: GoogleFonts.nunito(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.close, color: Colors.black),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Divider(height: 10, thickness: 1),
                  ...List.generate(modalContent.length, (index) {
                    final item = modalContent[index];
                    return Column(
                      children: [
                        _additionalInformationVehicle(
                          item['title'] ?? '',
                          item['value'] ?? '',
                        ),
                        // Ajouter le Divider seulement si ce n'est pas le dernier élément
                        if (index != modalContent.length - 1)
                          Divider(height: 20, thickness: 1),
                      ],
                    );
                  }),
                  SizedBox(
                    height: 20,
                  ),
                ],
              ),
            );
          },
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(height: 30, thickness: 1),
          Row(
            children: [
              Icon(icon, color: Colors.black),
              SizedBox(width: 5),
              Text(
                title,
                style: GoogleFonts.nunito(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacer(),
              Icon(Icons.keyboard_arrow_right, color: Colors.black),
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

Widget _additionalInformationVehicle(String title, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: GoogleFonts.nunito(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700)),
        Text(value,
            style: GoogleFonts.nunito(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.black87)),
      ],
    ),
  );
}

// Widget _additionalDescriptionVehicle(String value) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 8.0),
//     child: Text(
//       value,
//       style: GoogleFonts.nunito(
//         fontSize: 14,
//         fontWeight: FontWeight.w500,
//         color: Colors.grey.shade700,
//         height: 1.5, 
//       ),
//       textAlign:
//           TextAlign.justify,
//       overflow: TextOverflow.visible,
//     ),
//   );
// }
