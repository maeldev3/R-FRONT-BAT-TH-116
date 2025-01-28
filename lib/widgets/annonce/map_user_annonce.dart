import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:latlong2/latlong.dart';

class MapUserAnnonce extends StatelessWidget {
  final double latitude;
  final double longitude;

  const MapUserAnnonce({
    Key? key,
    required this.latitude,
    required this.longitude,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(latitude, longitude),
        initialZoom: 15,
      ),
      children: [
        // Utilisation de tuiles avec un style coloré
        TileLayer(
          urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
          subdomains: ['a', 'b', 'c'],
        ),

        MarkerLayer(
          markers: [
            Marker(
              width: 30,
              height: 30,
              point: LatLng(latitude, longitude),
              child: Container(
                // decoration: const BoxDecoration(
                //   color: Colors.white,
                //   shape: BoxShape.circle,
                // ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(8),
                child: SvgPicture.network(
                  'https://fonts.gstatic.com/s/i/materialiconsoutlined/location_on/v10/24px.svg',
                  fit: BoxFit.cover,
                  width: 34,
                  height: 34,
                  color: Colors.redAccent,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
