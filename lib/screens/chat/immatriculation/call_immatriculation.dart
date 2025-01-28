import 'package:automoto/api/api_conversations.dart';
import 'package:automoto/api/api_vehicle.dart';
import 'package:automoto/models/pays/pays_model.dart';
import 'package:automoto/pusher_config.dart';
import 'package:automoto/screens/chat/call/incomingcall.dart';
import 'package:automoto/screens/vehicule/add_vehicule_screen.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:automoto/utils/constants.dart';
import 'package:automoto/utils/immatriculation_patterns.dart';
import 'package:automoto/widgets/data/predefinedMessages.dart';
import 'package:automoto/widgets/pays/pays.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

class CallImmatriculationPage extends StatefulWidget {
  @override
  _CallImmatriculationPageState createState() =>
      _CallImmatriculationPageState();
}

class _CallImmatriculationPageState extends State<CallImmatriculationPage> {
  late final PusherChannelsFlutter pusher;
  final TextEditingController _immatriculationController =
      TextEditingController();
  final AuthService authService = AuthService();

  int? _currentUser;

  String? _errorMessage;
  Pays? _selectedPays;
  String _infoMessage =
      "Sélectionnez un pays et saisissez le numéro d'immatriculation.";
  bool checked = false;
  bool validatedImat = false;
  final ApiConversations _apiConversations = ApiConversations();

  @override
  void initState() {
    super.initState();
    // initPusher();
    // _initializeCurrentUser();
  }

  // // Récupérer l'ID de l'utilisateur connecté
  // Future<void> _initializeCurrentUser() async {
  //   _currentUser = await authService.getUserId();
  //   setState(() {});
  // }

  // Future<void> initPusher() async {
  //   try {
  //     pusher = PusherChannelsFlutter.getInstance();

  //     await pusher.init(
  //       apiKey: PusherConfig.apiKey,
  //       cluster: PusherConfig.cluster,
  //       useTLS: PusherConfig.useTLS,
  //       proxy: PusherConfig.proxyUrl,
  //       onEvent: _onEvent,
  //     );

  //     await pusher.subscribe(channelName: "channel-call-refused");
  //     await pusher.connect();
  //     debugPrint('Connected to Pusher on channel-call-refuse');
  //   } catch (e) {
  //     debugPrint("Erreur d'initialisation Pusher : $e");
  //   }
  // }

  // void _onEvent(PusherEvent event) {
  //   debugPrint('Event reçu : ${event.eventName}');
  //   debugPrint('Données de l\'événement : ${event.data}');

  //   // Vérifiez si l'événement est `call.refused`
  //   if (event.eventName == 'call.refused') {
  //     try {
  //       final Map<String, dynamic> eventData =
  //           Map<String, dynamic>.from(event.data);
  //       debugPrint('Appel refusé : $eventData');
  //     } catch (e) {
  //       debugPrint("Erreur lors du traitement de l'événement : $e");
  //     }
  //   }
  // }

  Future<void> _checkedImmatriculation(String immatriculation) async {
    try {
      setState(() {
        checked = false; // Réinitialiser l'état de vérification
      });

      // Appeler l'API pour vérifier l'immatriculation
      bool exists =
          await ApiVehicle().checkImmatriculationExist(immatriculation);

      // Mettre à jour l'état avec la réponse de l'API
      print('exists $exists');
      setState(() {
        checked = exists;
        if (exists) {
          print('Plaque existante : $immatriculation');
        } else {
          // Plaque n'existe pas
          _errorMessage = "Veuillez créer un véhicule.";

          // Plaque n'existe pas, afficher un Snackbar avec un lien
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: GestureDetector(
                onTap: () {
                  // Navigator.pushNamed(context, '/create-vehicle');
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          AddVehicleScreen(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        var fadeAnimation =
                            Tween(begin: 0.0, end: 1.0).animate(animation);
                        var slideAnimation =
                            Tween(begin: Offset(1.0, 0.0), end: Offset.zero)
                                .chain(CurveTween(curve: Curves.easeInOut))
                                .animate(animation);

                        return FadeTransition(
                          opacity: fadeAnimation,
                          child: SlideTransition(
                              position: slideAnimation, child: child),
                        );
                      },
                    ),
                  );
                },
                child: Text(
                  'Veuiller créer le véhicule. Cliquez ici.',
                  style: TextStyle(
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              backgroundColor: Colors.orangeAccent,
            ),
          );
        }
      });
    } catch (e) {
      // Gestion des erreurs de connexion ou autres exceptions
      setState(() {
        _errorMessage = "Erreur de connexion à l'API. Veuillez réessayer.";
        print('Erreur : $e');
      });
    }
  }

  Future<void> _validateImmatriculation() async {
    setState(() {
      _errorMessage = null;

      // Vérifier que le pays est sélectionné
      if (_selectedPays == null) {
        _errorMessage = "Veuillez sélectionner un pays.";
        return;
      }

      // Vérifier que le champ d'immatriculation est rempli
      if (_immatriculationController.text.isEmpty) {
        _errorMessage = "Veuillez saisir un numéro d'immatriculation.";
        return;
      }

      final String immatriculation = _immatriculationController.text.trim();
      final String? countryName = _selectedPays?.name;

      // Vérification dynamique en fonction du pays sélectionné
      if (_selectedPays != null) {
        final pattern = immatriculationPatterns[_selectedPays!.name];
        if (pattern != null && !immatriculation.contains(RegExp(pattern))) {
          validatedImat = true;
          _errorMessage =
              "Format d'immatriculation invalide pour le pays sélectionné.";
          return;
        }
      } else {
        _errorMessage = "Veuillez sélectionner un pays.";
        return;
      }

      print('Immatriculation validée : $immatriculation (Pays : $countryName)');
    });
  }

  Future<void> _sendMessage() async {
    _validateImmatriculation();

    print('validatedImat $validatedImat');
    if (_immatriculationController.text.trim() != "") {
      await _checkedImmatriculation(_immatriculationController.text.trim());
    }

    if (_errorMessage != null || !checked) {
      return;
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        final TextEditingController _messageController =
            TextEditingController();

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text(
            'Envoyer un Message',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Envoyer un message concernant le numéro d\'immatriculation : ${_immatriculationController.text.trim()}',
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _messageController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Message',
                  hintText: 'Rédigez votre message ici...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                style: TextStyle(color: Colors.black87),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text(
                'Annuler',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                final String message = _messageController.text.trim();

                if (message.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text('Veuillez rédiger un message avant d\'envoyer.'),
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                  return;
                }

                print(
                    'Message envoyé pour immatriculation: ${_immatriculationController.text}, Message: $message');

                Navigator.of(context).pop(); // Close the dialog

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Message envoyé avec succès!'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text(
                'Envoyer',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _makeCall() async {
    await _validateImmatriculation();

    if (_immatriculationController.text.trim() != "") {
      await _checkedImmatriculation(_immatriculationController.text.trim());
    }

    if (_errorMessage != null) {
      return;
    }

    final data = {
      'immat': _immatriculationController.text.trim(),
      'receiver': 'Target Receiver',
      'sender_id': _currentUser.toString(),
    };

    try {
      // Appelez le service pour valider l'immatriculation
      final response = await _apiConversations.validateImmatriculation(data);

      if (response != null && response['success'] == true) {
        // print('Immatriculation validée: ${response['data']}');

        // Naviguez vers l'écran d'appel
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => IncomingCallScreen(
                imatReceiver: _immatriculationController.text.trim()),
          ),
        );
      } else {
        setState(() {
          _errorMessage = response['message'] ?? "Erreur inconnue.";
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrer Plaque Immatriculation')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ajout du texte explicatif
            Text(
              'Veuillez sélectionner votre pays et entrer votre numéro de plaque d\'immatriculation. '
              'Une fois validé, vous pouvez effectuer un appel ou envoyer un message.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 20), // Espacement après le texte explicatif

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: DropdownButtonFormField<Pays>(
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: 'Pays',
                      labelStyle: TextStyle(
                        color: Colors.black, // Customize label color
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      hintStyle: TextStyle(
                        color: Colors.grey[500], // Customize hint text color
                        fontSize: 14,
                      ),
                      prefixIcon:
                          _selectedPays == null // Condition for the icon
                              ? Icon(
                                  Icons.place_sharp, // Default icon
                                  color: Colors.blueAccent,
                                )
                              : null, // Remove icon if a country is selected
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(12), // Rounded corners
                        borderSide: BorderSide(
                          color: Colors.blueAccent, // Border color when active
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(12), // Rounded corners
                        borderSide: BorderSide(
                          color: Colors.blueAccent, // Focused border color
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(12), // Rounded corners
                        borderSide: BorderSide(
                          color: Colors.grey, // Border color when not focused
                          width: 1.5,
                        ),
                      ),
                    ),
                    value: _selectedPays,
                    items: data_pays.map((Pays pays) {
                      return DropdownMenuItem<Pays>(
                        value: pays,
                        child: Row(
                          children: [
                            if (pays.flag != null && pays.flag!.isNotEmpty)
                              SizedBox(
                                width: 20,
                                height: 15,
                                child: SvgPicture.network(
                                  pays.flag!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                pays.name ?? '',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors
                                      .black, // Text color for the dropdown item
                                ),
                                overflow: TextOverflow
                                    .ellipsis, // Truncate with ellipsis
                                maxLines: 1, // Ensure single-line display
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (Pays? value) {
                      setState(() {
                        _infoMessage = countryInfo[value?.name] ??
                            "Sélectionnez un pays et saisissez le numéro d'immatriculation.";
                        _selectedPays = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 4,
                  child: TextField(
                    controller: _immatriculationController,
                    keyboardType: TextInputType.text, // Adjust the input type
                    decoration: InputDecoration(
                      labelText: 'Immatriculation',
                      hintText: 'Saisissez le numéro d\'immatriculation',
                      labelStyle: TextStyle(
                        color: Colors.black, // Customize label color
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      hintStyle: TextStyle(
                        color: Colors.grey[500], // Customize hint text color
                        fontSize: 14,
                      ),
                      prefixIcon: Icon(
                        Icons
                            .car_repair, // Add an icon to the left of the input field
                        color: Colors.blueAccent,
                      ),
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(12), // Rounded corners
                        borderSide: BorderSide(
                          color: Colors.blueAccent, // Border color when active
                          width: 1.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(12), // Rounded corners
                        borderSide: BorderSide(
                          color: Colors.blueAccent, // Focused border color
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(12), // Rounded corners
                        borderSide: BorderSide(
                          color: Colors.grey, // Border color when not focused
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Tooltip(
                  message: _selectedPays != null
                      ? "Pays sélectionné: ${_selectedPays?.name}. Cliquez ici pour plus d'informations."
                      : "Cliquez ici pour voir plus d'informations sur le pays sélectionné.",
                  child: MouseRegion(
                    onEnter: (_) {
                      setState(() {
                        if (_selectedPays != null &&
                            _immatriculationController.text.isNotEmpty) {
                          // Afficher des informations combinées sur le pays et l'immatriculation
                          _infoMessage =
                              "Pays: ${_selectedPays?.name}\nImmatriculation: ${_immatriculationController.text}";
                        } else {
                          // Si aucune information n'est entrée
                          _infoMessage = countryInfo[_selectedPays?.name] ??
                              "Sélectionnez un pays et saisissez le numéro d'immatriculation.";
                        }
                      });
                    },
                    child: const Icon(
                      Icons.info_outline,
                      size: 30,
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              _infoMessage,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 10),
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            ],
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: _makeCall,
                  // onPressed: () {
                  //   Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //       builder: (context) => GetUserMediaSample(
                  //         onCall: _makeCall, // Callback pour gestion d'appel
                  //       ),
                  //     ),
                  //   );
                  // },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green, // Couleur du bouton
                    shape: const CircleBorder(), // Optionnel : bouton rond
                    padding: const EdgeInsets.all(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize
                        .min, // Empile les éléments sans prendre plus de place
                    children: const [
                      Icon(
                        Icons.call,
                        color: Colors.white, // Couleur de l'icône
                      ),
                      Text(
                        'Appeler', // Texte sous l'icône
                        style: TextStyle(
                          color: Colors.white, // Couleur du texte
                          fontSize: 12, // Taille du texte
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: _sendMessage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, // Couleur du bouton
                    shape: const CircleBorder(), // Optionnel : bouton rond
                    padding: const EdgeInsets.all(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize
                        .min, // Empile les éléments sans prendre plus de place
                    children: const [
                      Icon(
                        Icons.message,
                        color: Colors.white, // Couleur de l'icône
                      ),
                      Text(
                        'Message', // Texte sous l'icône
                        style: TextStyle(
                          color: Colors.white, // Couleur du texte
                          fontSize: 12, // Taille du texte
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: () => _sendDefaultMessage(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red, // Couleur du bouton
                    shape: const CircleBorder(), // Optionnel : bouton rond
                    padding: const EdgeInsets.all(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize
                        .min, // Empile les éléments sans prendre plus de place
                    children: const [
                      Icon(
                        Icons.warning,
                        color: Colors.white, // Couleur de l'icône
                      ),
                      Text(
                        'Alerter', // Texte sous l'icône
                        style: TextStyle(
                          color: Colors.white, // Couleur du texte
                          fontSize: 12, // Taille du texte
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _sendDefaultMessage(BuildContext context) {
    // Afficher le modal bottom sheet
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Choisissez un message prédéfini",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              // Utilisation de SingleChildScrollView pour permettre un défilement vertical
              Expanded(
                child: SingleChildScrollView(
                  child: ListView.builder(
                    shrinkWrap:
                        true, // Cela permet d'ajuster la taille du ListView
                    itemCount: predefinedMessages.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          leading: Icon(
                            predefinedMessages[index]["icon"],
                            color: predefinedMessages[index]["iconColor"],
                          ),
                          title: Text(predefinedMessages[index]["title"]),
                          subtitle: Text(predefinedMessages[index]["message"]),
                          onTap: () {
                            Navigator.pop(context); // Fermer le modal
                            // Logique pour envoyer le message
                            print(
                                "Message envoyé : ${predefinedMessages[index]["message"]}");
                            // Implémenter ici l'envoi réel si nécessaire
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
