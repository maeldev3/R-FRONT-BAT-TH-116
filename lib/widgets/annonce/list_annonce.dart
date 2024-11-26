import 'package:automoto/api/api_vehicle.dart';
import 'package:automoto/config.dart';
import 'package:automoto/models/annonce.dart';
import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/vehicle.dart';
import 'package:automoto/services/Customers/customers_service.dart';
import 'package:automoto/services/Garages/garages_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import './detail_annonce.dart';
import 'package:timeago/timeago.dart' as timeago;

class AnnonceCard extends StatefulWidget {
  final Annonce annonce;
  final Function(Annonce) onEdit;
  final Function(Annonce) onDelete;

  const AnnonceCard({
    Key? key,
    required this.annonce,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  _AnnonceCardState createState() => _AnnonceCardState();
}

class _AnnonceCardState extends State<AnnonceCard> with WidgetsBindingObserver {
  List<Garage> allGarages = [];
  Client? _client;
  Vehicle? _vehicle;
  Garage? _garage;

  String type =
      "automobile"; // Type du véhicule (peut être "automobile" ou "moto")
  String status = "En panne"; // État du véhicule

  final GaragesService _garagesService = GaragesService();
  final CustomersService _customersService = CustomersService();
  final ApiVehicle _vehicleService = ApiVehicle();

  @override
  void initState() {
    super.initState();
    timeago.setLocaleMessages('fr', timeago.FrMessages());
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                AnnonceDetailPage(
              annonce: widget.annonce,
              client: widget.annonce.client,
              vehicle: widget.annonce.automoto,
              garage: widget.annonce.garage,
            ),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(0.0, 1.0);
              const end = Offset.zero;
              const curve = Curves.easeInOut;

              var tween =
                  Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
              var offsetAnimation = animation.drive(tween);

              return SlideTransition(position: offsetAnimation, child: child);
            },
          ),
        );
      },
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildImage(),
              const SizedBox(height: 12),
              _buildTitleAndIcon(),
              const SizedBox(height: 8),
              _buildDescription(),
              const SizedBox(height: 8),
              _buildPublicationDate(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor:
              widget.annonce.client?.user?.images.isNotEmpty == true &&
                      widget.annonce.client!.user!.images[0].url!.isNotEmpty
                  ? Colors.transparent
                  : Colors.grey[300],
          backgroundImage:
              widget.annonce.client?.user?.images.isNotEmpty == true &&
                      widget.annonce.client!.user!.images[0].url!.isNotEmpty
                  ? NetworkImage(widget.annonce.client!.user!.images[0].url!)
                  : null,
          child: widget.annonce.client?.user?.images.isNotEmpty != true
              ? Icon(Icons.person, color: Colors.grey[600])
              : null,
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.annonce.client?.name ??
                  widget.annonce!.garage!.user!.name!,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            Text(
              widget.annonce.createdAt != null
                  ? timeago.format(widget.annonce.createdAt!, locale: 'fr')
                  : 'Date inconnue',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const Spacer(),
        _buildPopupMenu(),
      ],
    );
  }

  Widget _buildPopupMenu() {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        if (value == 'edit') {
          widget.onEdit(widget.annonce);
        } else if (value == 'delete') {
          widget.onDelete(widget.annonce);
        }
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem<String>(
          value: 'edit',
          child: Row(
            children: const [
              Icon(Icons.edit, color: Colors.blue),
              SizedBox(width: 8),
              Text('Edit'),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'delete',
          child: Row(
            children: const [
              Icon(Icons.delete, color: Colors.red),
              SizedBox(width: 8),
              Text('Delete'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: widget.annonce.automoto != null &&
              widget.annonce.automoto!.images.isNotEmpty &&
              widget.annonce.automoto!.images[0].url != null
          ? FadeInImage.assetNetwork(
              placeholder: 'assets/loading_placeholder.png',
              image: widget.annonce.automoto!.images[0].url!,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              imageErrorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                width: double.infinity,
                color: Colors.grey[300],
                child: const Center(
                  child: Icon(Icons.image_not_supported,
                      size: 50, color: Colors.grey),
                ),
              ),
            )
          : Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[300],
              child: Center(
                child: Icon(Icons.image, size: 50, color: Colors.grey[500]),
              ),
            ),
    );
  }

  Widget _buildTitleAndIcon() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            widget.annonce.title ?? 'Titre non spécifié',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
        // Container(
        //   padding: const EdgeInsets.all(6),
        //   decoration: BoxDecoration(
        //     color: Colors.blueAccent,
        //     shape: BoxShape.circle,
        //   ),
        //   child: const Icon(
        //     Icons.build,
        //     color: Colors.white,
        //     size: 16,
        //   ),
        // ),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color:
                widget.annonce.status == "controle" ? Colors.green : Colors.red,
            shape: BoxShape.circle,
          ),
          child: Icon(
            widget.annonce.status == "controle" ? Icons.check : Icons.person,
            color: Colors.white,
            size: 16,
          ),
        ),

        // Container(
        //   padding: const EdgeInsets.all(6),
        //   decoration: BoxDecoration(
        //     color: widget.annonce.status == "En panne"
        //         ? Colors.red
        //         : Colors.green, // Couleur selon l'état
        //     shape: BoxShape.circle,
        //   ),
        //   child: Icon(
        //     type == "automobile"
        //         ? (status == "En panne"
        //             ? Icons.directions_car
        //             : Icons.car_rental) // Icône automobile
        //         : (status == "En panne"
        //             ? Icons.motorcycle
        //             : Icons.two_wheeler), // Icône moto
        //     color: Colors.white,
        //     size: 16,
        //   ),
        // ),
      ],
    );
  }

  Widget _buildDescription() {
    return Text(
      widget.annonce.description ?? 'Aucune description fournie',
      style: const TextStyle(
        fontSize: 14,
        color: Colors.black54,
        height: 1.5,
      ),
      overflow: TextOverflow.ellipsis,
      maxLines: 3,
    );
  }

  Widget _buildPublicationDate() {
    return Row(
      children: [
        const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          "Expire le : ${widget.annonce.dateExpiration != null ? DateFormat.yMMMd().format(widget.annonce.dateExpiration!) : 'Non spécifiée'}",
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}
