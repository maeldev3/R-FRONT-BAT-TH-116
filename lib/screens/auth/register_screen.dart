import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/pays/pays_model.dart';
import 'package:automoto/repositories/client_repository.dart';
import 'package:automoto/screens/auth/verify_code_screen.dart';
import 'package:automoto/services/Pays/pays_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Import the flutter_svg package

class SignUpPage extends StatefulWidget {
  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  int _currentStep = 0;
  // final _formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _localisationkey = GlobalKey<FormState>();

  final GlobalKey<FormState> _formKeyPasswd = GlobalKey<FormState>();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _pseudoController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String? _selectedTypeCompte = 'Client';
  // Controllers pour les champs de mot de passe
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  // Controllers pour les champs de texte
  final TextEditingController _villeController = TextEditingController();
  final TextEditingController _codePostalController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final CountriesService _countriesService = CountriesService();
  final _clientRepository = ClientRepository();
  bool isLoading = false; // Variable pour suivre l'état de chargement

  Pays? _selectedPays; // Pays sélectionné
  // List<Pays> _paysList = []; // List of countries
  List<Pays> _paysList = [
    Pays(name: 'France', flag: 'https://flagcdn.com/fr.svg'),
    Pays(name: 'USA', flag: 'https://flagcdn.com/us.svg'),
    Pays(name: 'Madagascar', flag: 'https://flagcdn.com/mg.svg'),
  ];
  @override
  void initState() {
    super.initState();
    // _loadPays();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[700], // Fond plus subtil
        elevation: 4, // Ombre plus légère pour une meilleure profondeur
        title: Text(
          'Inscription Automoto',
          style: TextStyle(
            fontFamily: 'Roboto', // Choisir une police moderne
            fontSize: 22, // Taille de police légèrement plus grande
            fontWeight:
                FontWeight.w600, // Police semi-grasse pour plus de lisibilité
            color: Colors.white, // Texte en blanc pour le contraste
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.help_outline,
                color: Colors.white), // Ajouter une icône d'aide
            onPressed: () {
              // Action lorsque l'icône est pressée
              print("Aide pressée");
            },
          ),
        ],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30), // Coins arrondis pour un effet moderne
          ),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.blueGrey[700]!,
                Colors.blueGrey[900]!
              ], // Dégradé subtile
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          _buildStepperHeader(),
          Expanded(
            child: Stepper(
              type: StepperType.vertical,
              currentStep: _currentStep,
              onStepContinue: () {
                if (_currentStep == 0) {
                  if (_formKey.currentState?.validate() ?? false) {
                    setState(() {
                      _currentStep += 1;
                    });
                  }
                } else if (_currentStep == 1) {
                  if (_localisationkey.currentState?.validate() ?? false) {
                    setState(() {
                      _currentStep += 1;
                    });
                  }
                }
              },
              onStepCancel: () {
                if (_currentStep > 0) {
                  setState(() {
                    _currentStep -= 1;
                  });
                }
              },
              // controlsBuilder: (context, details) {
              //   return Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //         ElevatedButton.icon(
              //           icon: const Icon(Icons.arrow_back),
              //           label: Text(_currentStep == 0 ? 'Annuler' : 'Retour'),
              //           style: ElevatedButton.styleFrom(
              //             backgroundColor: Colors.red[400],
              //             foregroundColor: Colors.white,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(8),
              //             ),
              //           ),
              //           onPressed: details.onStepCancel,
              //         ),
              //       if (_currentStep < 2)
              //         ElevatedButton.icon(
              //           icon: const Icon(Icons.arrow_forward),
              //           label: const Text('Continuer'),
              //           style: ElevatedButton.styleFrom(
              //             backgroundColor: Colors.blueGrey[700],
              //             foregroundColor: Colors.white,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(8),
              //             ),
              //           ),
              //           onPressed: details.onStepContinue,
              //         ),
              //       if (_currentStep == 2)
              //         ElevatedButton.icon(
              //           icon: isLoading
              //               ? const SizedBox(
              //                   width: 16,
              //                   height: 16,
              //                   child: CircularProgressIndicator(
              //                     color: Colors.white,
              //                     strokeWidth: 2,
              //                   ),
              //                 )
              //               : const Icon(Icons.send),
              //           label: const Text('Envoyer'),
              //           onPressed: isLoading ? null : _submitForm,
              //           style: ElevatedButton.styleFrom(
              //             backgroundColor:
              //                 isLoading ? Colors.grey : Colors.green,
              //             foregroundColor: Colors.white,
              //             shape: RoundedRectangleBorder(
              //               borderRadius: BorderRadius.circular(8),
              //             ),
              //           ),
              //         ),
              //     ],
              //   );
              // },
              controlsBuilder: (context, details) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Masquer le bouton "Annuler" si on est sur le premier step
                    if (_currentStep > 0)
                      ElevatedButton.icon(
                        icon: const Icon(Icons.arrow_back),
                        label: Text(_currentStep == 0 ? 'Annuler' : 'Retour'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red[400],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: details.onStepCancel,
                      ),
                    if (_currentStep < 2)
                      ElevatedButton.icon(
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Continuer'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey[700],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: details.onStepContinue,
                      ),
                    if (_currentStep == 2)
                      ElevatedButton.icon(
                        icon: isLoading
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.send),
                        label: const Text('Envoyer'),
                        onPressed: isLoading ? null : _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              isLoading ? Colors.grey : Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                  ],
                );
              },

              steps: [
                _buildStep(
                  'Contact',
                  _currentStep == 0,
                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 400),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1, 0), // Commence à droite
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      );
                    },
                    child:
                        _currentStep == 0 ? _buildContactForm() : Container(),
                  ),
                  _currentStep > 0,
                ),
                _buildStep(
                  'Localisation',
                  _currentStep == 1,
                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 400),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1, 0), // Commence à droite
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      );
                    },
                    child: _currentStep == 1 ? _buildChoiceForm() : Container(),
                  ),
                  _currentStep > 1,
                ),
                _buildStep(
                  'Mot de passe',
                  _currentStep == 2,
                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 400),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1, 0), // Commence à droite
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      );
                    },
                    child: _currentStep == 2 ? _buildScriptForm() : Container(),
                  ),
                  _currentStep > 2,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStepperHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStepHeader(Icons.contact_page, 'Contact', _currentStep >= 0),
        _buildStepHeader(Icons.location_on, 'Localisation', _currentStep >= 1),
        _buildStepHeader(Icons.lock, 'Mot de passe', _currentStep >= 2),
      ],
    );
  }

  Widget _buildStepHeader(IconData icon, String label, bool isActive) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment:
              CrossAxisAlignment.center, // Centrer horizontalement
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? Colors.blueGrey[900] : Colors.grey[300],
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: Colors.blueGrey.withOpacity(0.6),
                          blurRadius: 10,
                          spreadRadius: 2,
                          offset: Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Icon(
                  icon,
                  color: isActive ? Colors.white : Colors.black54,
                  size: 30,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.blueGrey[900] : Colors.grey,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Step _buildStep(
      String title, bool isActive, Widget content, bool isCompleted) {
    return Step(
      title: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          if (isCompleted)
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 20,
            ),
        ],
      ),
      isActive: isActive,
      content: content,
    );
  }

  Widget _buildContactForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 5),
          _buildDropdownField(
            'Type de Compte',
            ['Client', 'Garage'],
            (value) {
              _selectedTypeCompte = value;
            },
          ),
          const SizedBox(height: 20),
          _buildTextFormField(
              'Nom',
              'Veuillez entrer votre nom',
              prefixIcon: Icons.person, // Icône pour le champ "Nom"
              _nomController,
              isRequired: true),
          const SizedBox(height: 20),
          _buildTextFormField(
              'Prénom',
              'Veuillez entrer votre prénom',
              prefixIcon: Icons.person,
              _prenomController,
              isRequired: false),
          const SizedBox(height: 20),
          _buildTextFormField(
              'Pseudo', 'Veuillez entrer votre pseudo', _pseudoController,
              prefixIcon: Icons.alternate_email, isRequired: true),
          const SizedBox(height: 20),
          _buildTextFormField(
            'Email',
            'Veuillez entrer un email',
            prefixIcon: Icons.email, // Icône pour le champ "Email"
            _emailController,
            keyboardType: TextInputType.emailAddress,
            isEmail: true, // Active la vérification du format email
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Widget _buildDropdownField(
  //     String label, List<String> items, Function(String?) onChanged) {
  //   return DropdownButtonFormField<String>(
  //     decoration: InputDecoration(
  //       border: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8.0),
  //       ),
  //       focusedBorder: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8.0),
  //         borderSide: const BorderSide(color: Colors.blue, width: 2.0),
  //       ),
  //     ),
  //     items: items.map((item) {
  //       return DropdownMenuItem<String>(
  //         value: item,
  //         child: Text(item),
  //       );
  //     }).toList(),
  //     onChanged: onChanged,
  //     validator: (value) {
  //       if (value == null || value.isEmpty) {
  //         return 'Veuillez sélectionner un $label';
  //       }
  //       return null;
  //     },
  //   );
  // }

  // Widget _buildDropdownField(
  //     String label, List<String> items, Function(String?) onChanged) {
  //   return DropdownButtonFormField<String>(
  //     decoration: InputDecoration(
  //       labelText: label,
  //       prefixIcon:
  //           const Icon(Icons.account_circle), // Icône pour tout le champ
  //       border: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8.0),
  //       ),
  //       focusedBorder: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8.0),
  //         borderSide: const BorderSide(color: Colors.blue, width: 2.0),
  //       ),
  //     ),
  //     items: items.map((item) {
  //       // Définir une icône spécifique pour chaque élément
  //       IconData? icon;
  //       if (item == 'Client') {
  //         icon = Icons.person;
  //       } else if (item == 'Garage') {
  //         icon = Icons.garage; // Utilise une icône spécifique au garage
  //       }

  //       return DropdownMenuItem<String>(
  //         value: item,
  //         child: Row(
  //           children: [
  //             if (icon != null) Icon(icon, size: 20, color: Colors.grey),
  //             const SizedBox(width: 8), // Espacement entre l'icône et le texte
  //             Text(item),
  //           ],
  //         ),
  //       );
  //     }).toList(),
  //     onChanged: onChanged,
  //     validator: (value) {
  //       if (value == null || value.isEmpty) {
  //         return 'Veuillez sélectionner un $label';
  //       }
  //       return null;
  //     },
  //   );
  // }

  Widget _buildDropdownField(
      String label, List<String> items, Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      value: _selectedTypeCompte, // Définit "Client" comme valeur par défaut
      decoration: InputDecoration(
        labelText: label,
        // prefixIcon: const Icon(Icons.account_circle), // Icône pour le champ
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: Colors.blue, width: 2.0),
        ),
      ),
      items: items.map((item) {
        // Définir une icône spécifique pour chaque élément
        IconData? icon;
        if (item == 'Client') {
          icon = Icons.person;
        } else if (item == 'Garage') {
          icon = Icons.garage; // Utilise une icône spécifique au garage
        }

        return DropdownMenuItem<String>(
          value: item,
          child: Row(
            children: [
              if (icon != null) Icon(icon, size: 20, color: Colors.grey),
              const SizedBox(width: 8), // Espacement entre l'icône et le texte
              Text(item),
            ],
          ),
        );
      }).toList(),
      onChanged: (value) {
        _selectedTypeCompte =
            value ?? 'Client'; // Met à jour la valeur sélectionnée
        onChanged(value); // Appelle la fonction de mise à jour
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez sélectionner un $label';
        }
        return null;
      },
    );
  }

  // Widget _buildTextFormField(
  //   String label,
  //   String? validatorText,
  //   TextEditingController controller, {
  //   TextInputType keyboardType = TextInputType.text,
  //   bool isEmail = false,
  //   bool isPhone =
  //       false, // Nouveau paramètre pour valider les numéros de téléphone
  //   bool isRequired =
  //       true, // Paramètre pour indiquer si le champ est obligatoire
  // }) {
  //   return TextFormField(
  //     controller: controller,
  //     decoration: InputDecoration(
  //       label: Row(
  //         children: [
  //           Text(
  //             label,
  //             style: const TextStyle(color: Colors.black),
  //           ),
  //           if (isRequired && validatorText != null)
  //             const Text(
  //               ' *',
  //               style: TextStyle(
  //                   color:
  //                       Colors.red), // Étoile rouge pour indiquer l'obligation
  //             ),
  //         ],
  //       ),
  //       border: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(8.0),
  //       ),
  //     ),
  //     keyboardType: keyboardType,
  //     validator: (value) {
  //       if (isRequired &&
  //           validatorText != null &&
  //           (value == null || value.isEmpty)) {
  //         return validatorText;
  //       }
  //       if (isEmail && value != null && value.isNotEmpty) {
  //         // Validation de l'email avec regex
  //         final emailRegex =
  //             RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  //         if (!emailRegex.hasMatch(value)) {
  //           return 'Veuillez entrer un email valide';
  //         }
  //       }
  //       if (isPhone && value != null && value.isNotEmpty) {
  //         // final phoneRegex = RegExp(r'^(?:\+?[1-9]\d{1,14}|\d{10})$');
  //         final phoneRegex = RegExp(r'^(?:\+?[1-9]\d{1,14}|\d{9,10})$');

  //         if (!phoneRegex.hasMatch(value)) {
  //           return 'Veuillez entrer un numéro de téléphone valide';
  //         }
  //       }
  //       return null;
  //     },
  //   );
  // }

  Widget _buildTextFormField(
    String label,
    String? validatorText,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
    bool isEmail = false,
    bool isPhone =
        false, // Nouveau paramètre pour valider les numéros de téléphone
    bool isRequired =
        true, // Paramètre pour indiquer si le champ est obligatoire
    IconData? prefixIcon, // Nouveau paramètre pour l'icône de préfixe
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        label: Row(
          children: [
            Text(
              label,
              style: const TextStyle(color: Colors.black),
            ),
            if (isRequired && validatorText != null)
              const Text(
                ' *',
                style: TextStyle(
                    color:
                        Colors.red), // Étoile rouge pour indiquer l'obligation
              ),
          ],
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        prefixIcon: prefixIcon != null
            ? Icon(
                prefixIcon,
                color: Colors.blueGrey,
              )
            : null, // Ajoute l'icône si définie
      ),
      keyboardType: keyboardType,
      validator: (value) {
        if (isRequired &&
            validatorText != null &&
            (value == null || value.isEmpty)) {
          return validatorText;
        }
        if (isEmail && value != null && value.isNotEmpty) {
          final emailRegex =
              RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
          if (!emailRegex.hasMatch(value)) {
            return 'Veuillez entrer un email valide';
          }
        }
        if (isPhone && value != null && value.isNotEmpty) {
          final phoneRegex = RegExp(r'^(?:\+?[1-9]\d{1,14}|\d{9,10})$');
          if (!phoneRegex.hasMatch(value)) {
            return 'Veuillez entrer un numéro de téléphone valide';
          }
        }
        return null;
      },
    );
  }

  Widget _buildChoiceForm() {
    return Form(
        key: _localisationkey,
        child: Column(
          children: [
            const SizedBox(height: 5),
            DropdownButtonFormField<Pays>(
              decoration: const InputDecoration(
                labelText: 'Pays',
                border: OutlineInputBorder(),
              ),
              value: _selectedPays,
              items: _paysList.map((Pays pays) {
                return DropdownMenuItem<Pays>(
                  value: pays,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                      Text(
                        pays.name ?? '',
                        style: const TextStyle(fontSize: 14), // Police ajustée
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (Pays? value) {
                setState(() {
                  _selectedPays = value; // Met à jour le pays sélectionné
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Veuillez sélectionner un pays';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            _buildTextFormField(
                'Ville', 'Veuillez entrer votre ville', _villeController,
                prefixIcon: Icons.location_city, // Icône pour "Ville"

                isRequired: true),
            const SizedBox(height: 20),
            _buildTextFormField('Code Postal',
                'Veuillez entrer votre Code Postal', _codePostalController,
                prefixIcon: Icons.local_post_office, // Icône pour "Code Postal"

                isRequired: true),
            const SizedBox(height: 20),
            _buildTextFormField(
                'Address', 'Veuillez entrer votre Address', _addressController,
                prefixIcon: Icons.home, // Icône pour "Address"

                isRequired: true),
            const SizedBox(height: 20),
            _buildTextFormField(
              'Téléphone',
              'Veuillez entrer votre téléphone',
              prefixIcon: Icons.phone, // Icône pour le champ "Téléphone"

              _phoneController,
              isPhone:
                  true, // Activation de la validation pour le numéro de téléphone
              isRequired: true,
              keyboardType: TextInputType
                  .number, // Spécifier que c'est un champ numérique
            ),
            const SizedBox(height: 20),
          ],
        ));
  }

  Widget _buildScriptForm() {
    return Form(
        key: _formKeyPasswd,
        child: Column(
          children: [
            const SizedBox(height: 5),
            _buildTextFormField(
                'Mot de passe',
                'Le mot de passe doit contenir au moins 6 caractères',
                _passwordController,
                prefixIcon: Icons.lock,
                isRequired: true),
            const SizedBox(height: 20),
            _buildTextFormField(
                'Confirmer le mot de passe',
                'Veuillez confirmer votre mot de passes',
                _confirmPasswordController,
                prefixIcon: Icons.lock_outline,
                isRequired: true),
            const SizedBox(height: 20),
          ],
        ));
  }

  Future<void> _submitForm() async {
    if (_passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      _showSnackbar(
        message: "Les mots de passe doivent être remplis.",
        color: Colors.red,
      );
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      _showSnackbar(
        message: "Les mots de passe ne correspondent pas !",
        color: Colors.red,
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    // Création de l'objet client
    Client client = Client(
      firstName: _nomController.text.trim(),
      name: _prenomController.text.trim(),
      pseudo: _pseudoController.text.trim(),
      email: _emailController.text.trim(),
      type_compte: _selectedTypeCompte,
      address: _addressController.text.trim(),
      codePostal: _codePostalController.text.trim(),
      ville: _villeController.text.trim(),
      phone: _phoneController.text.trim(),
      pays: _selectedPays?.name ?? '',
      password: _passwordController.text,
    );

    try {
      await _clientRepository.createClientGarage(client);

      // Succès
      _showSnackbar(
        message: "Email envoyé avec succès !",
        color: Colors.green,
      );

      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('step', 'client');
      await prefs.setString('email', _emailController.text);

      // Naviguer vers VerifyCodeScreen avec email
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) =>
              VerifyCodeScreen(email: _emailController.text.trim()),
        ),
      );
    } catch (e) {
      // Échec
      _showSnackbar(
        message: "Erreur : ${e.toString()}",
        color: Colors.red,
      );
    } finally {
      // Arrêter le chargement
      setState(() {
        isLoading = false;
      });
    }
  }

// Méthode utilitaire pour afficher un SnackBar
  void _showSnackbar({required String message, required Color color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
