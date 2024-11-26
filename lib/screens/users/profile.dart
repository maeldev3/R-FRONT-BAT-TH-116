import 'package:automoto/screens/users/map.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Détails du Profil"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage('assets/images/logo.png'),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Jenny Wilson",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "Conceptrice Sr. UI/UX",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            // Icônes de contact
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildIconWithText(Icons.email, "Email"),
                _buildIconWithText(Icons.phone, "Appel"),
                _buildIconWithText(Icons.chat, "Chat"),
                _buildIconWithText(Icons.star, "Favoris"),
              ],
            ),
            const SizedBox(height: 20),

            // Section Email
            _buildInfoRow(
              Icons.email,
              "Email",
              const [
                "Professionnel : michael.mitc@example.com",
                "Personnel : michael@example.com"
              ],
            ),
            const SizedBox(height: 20),

            // // Section Téléphone
            // _buildInfoRow(
            //   Icons.phone,
            //   "Numéro de Téléphone",
            //   const ["Mobile : (209) 555-0104"],
            // ),
            // const SizedBox(height: 20),

            // // Section Équipe
            // _buildInfoRow(
            //   Icons.group,
            //   "Équipe",
            //   const ["Équipe des opérations de projet"],
            // ),
            // const SizedBox(height: 20),

            // // Section Responsable
            // _buildInfoRow(
            //   Icons.map,
            //   "Ma",
            //   const ["Information mp"],
            // ),

            // Section Email
            GestureDetector(
              onTap: () {
                // Ajoutez ici l'action de navigation
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) =>
                //           YourNextPage()), // Remplacez 'YourNextPage()' par la page vers laquelle vous souhaitez naviguer
                // );
              },
              child: _buildInfoRow(
                Icons.email,
                "Email",
                const [
                  "Professionnel : michael.mitc@example.com",
                  "Personnel : michael@example.com"
                ],
              ),
            ),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: () {
                // Ajoutez ici l'action de navigation
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) =>
                //           YourNextPage()), // Remplacez 'YourNextPage()' par la page vers laquelle vous souhaitez naviguer
                // );
              },
              child: _buildInfoRow(
                Icons.phone,
                "Numéro de Téléphone",
                const ["Mobile : (209) 555-0104"],
              ),
            ),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: () {
                // Ajoutez ici l'action de navigation
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) =>
                //           YourNextPage()), // Remplacez 'YourNextPage()' par la page vers laquelle vous souhaitez naviguer
                // );
              },
              child: _buildInfoRow(
                Icons.group,
                "Équipe",
                const ["Équipe des opérations de projet"],
              ),
            ),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => MapWithUserList()),
                // );
              },
              child: _buildInfoRow(
                Icons.map,
                "Ma",
                const ["Information mp"],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildIconWithText(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            border: Border.all(
                color: Colors.blueGrey[700] ?? Colors.blueGrey, width: 2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.blueGrey[700], size: 30),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String title, List<String> details) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueGrey[700]),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ...details.map((detail) => Text(detail)).toList(),
            ],
          ),
        ),
        Icon(Icons.arrow_forward_ios, color: Colors.grey),
      ],
    );
  }
}
