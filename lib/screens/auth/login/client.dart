// import 'package:flutter/material.dart';

// class ClientForm extends StatelessWidget {
//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _firstNameController = TextEditingController();
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _postalCodeController = TextEditingController();
//   final TextEditingController _cityController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _countryController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController =
//       TextEditingController();
//   bool _isLoading = false;

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       // Ajout du défilement vertical
//       child: Form(
//         child: Column(
//           children: [
//             TextFormField(
//               controller: _fullNameController,
//               decoration: InputDecoration(
//                 labelText: 'Nom',
//                 prefixIcon: const Icon(Icons.person),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer votre nom';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _firstNameController,
//               decoration: InputDecoration(
//                 labelText: 'Prénom',
//                 prefixIcon: const Icon(Icons.person_outline),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer votre prénom';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _addressController,
//               decoration: InputDecoration(
//                 labelText: 'Adresse',
//                 prefixIcon: const Icon(Icons.home),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer votre adresse';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _postalCodeController,
//               decoration: InputDecoration(
//                 labelText: 'Code Postal',
//                 prefixIcon: const Icon(Icons.location_on),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer le code postal';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _cityController,
//               decoration: InputDecoration(
//                 labelText: 'Ville',
//                 prefixIcon: const Icon(Icons.location_city),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer la ville';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _phoneController,
//               decoration: InputDecoration(
//                 labelText: 'Téléphone',
//                 prefixIcon: const Icon(Icons.phone),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer votre numéro de téléphone';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _countryController,
//               decoration: InputDecoration(
//                 labelText: 'Pays',
//                 prefixIcon: const Icon(Icons.flag),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer le pays';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _emailController,
//               decoration: InputDecoration(
//                 labelText: 'Email',
//                 prefixIcon: const Icon(Icons.email),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty || !value.contains('@')) {
//                   return 'Veuillez entrer un email valide';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _passwordController,
//               obscureText: true,
//               decoration: InputDecoration(
//                 labelText: 'Mot de passe',
//                 prefixIcon: const Icon(Icons.lock),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value == null || value.length < 6) {
//                   return 'Le mot de passe doit comporter au moins 6 caractères';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             TextFormField(
//               controller: _confirmPasswordController,
//               obscureText: true,
//               decoration: InputDecoration(
//                 labelText: 'Confirmer le mot de passe',
//                 prefixIcon: const Icon(Icons.lock_outline),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               validator: (value) {
//                 if (value != _passwordController.text) {
//                   return 'Les mots de passe ne correspondent pas';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               onPressed: _isLoading ? null : null,
//               child: _isLoading
//                   ? const SizedBox(
//                       width: 24,
//                       height: 24,
//                       child: CircularProgressIndicator(
//                         color: Colors.white,
//                         strokeWidth: 2,
//                       ),
//                     )
//                   : const Text('S\'inscrire'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:automoto/models/pays/pays_model.dart';
// import 'package:automoto/services/Pays/pays_service.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// class ClientForm extends StatefulWidget {
//   final Function(Map<String, String>) onSubmit;
//   const ClientForm({Key? key, required this.onSubmit}) : super(key: key);

//   @override
//   _ClientFormState createState() => _ClientFormState();
// }

// List<Pays> _paysList = [];

// final CountriesService _countriesService = CountriesService();

// @override
// void initState() {
//   // super.initState();
//   _loadPays();
// }

// Future<void> _loadPays() async {
//   try {
//     // Récupérer la liste des pays depuis le service
//     List<Pays> countries = await _countriesService.fetchAllCountries();
//     // setState(() {
//     _paysList = countries;
//     // });
//   } catch (e) {
//     Fluttertoast.showToast(
//       msg: 'Erreur lors de la récupération des pays: $e',
//       toastLength: Toast.LENGTH_LONG,
//       gravity: ToastGravity.BOTTOM,
//     );
//   }
// }

// class _ClientFormState extends State<ClientForm> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _firstNameController = TextEditingController();
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _postalCodeController = TextEditingController();
//   final TextEditingController _cityController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _countryController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController =
//       TextEditingController();
//   bool _isLoading = false;
//   Pays? _selectedPays; // Pays sélectionné
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Form(
//         key: _formKey, // Key for form validation
//         child: Column(
//           children: [
//             // Full Name Field
//             _buildTextField(
//               controller: _fullNameController,
//               label: 'Nom',
//               icon: Icons.person,
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer votre nom';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             // First Name Field
//             _buildTextField(
//               controller: _firstNameController,
//               label: 'Prénom',
//               icon: Icons.person_outline,
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer votre prénom';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             // Address Field
//             _buildTextField(
//               controller: _addressController,
//               label: 'Adresse',
//               icon: Icons.home,
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer votre adresse';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             // Postal Code Field
//             _buildTextField(
//               controller: _postalCodeController,
//               label: 'Code Postal',
//               icon: Icons.location_on,
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer le code postal';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             // City Field
//             _buildTextField(
//               controller: _cityController,
//               label: 'Ville',
//               icon: Icons.location_city,
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer la ville';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             // Phone Field
//             _buildTextField(
//               controller: _phoneController,
//               label: 'Téléphone',
//               icon: Icons.phone,
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer votre numéro de téléphone';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             // Country Field
//             // _buildTextField(
//             //   controller: _countryController,
//             //   label: 'Pays',
//             //   icon: Icons.flag,
//             //   validator: (value) {
//             //     if (value == null || value.isEmpty) {
//             //       return 'Veuillez entrer le pays';
//             //     }
//             //     return null;
//             //   },
//             // ),
//             DropdownButtonFormField<Pays>(
//               decoration: InputDecoration(
//                 labelText: 'Pays',
//                 border: OutlineInputBorder(),
//               ),
//               value: _selectedPays,
//               items: _paysList.map((Pays pays) {
//                 return DropdownMenuItem<Pays>(
//                   value: pays,
//                   child: Text(pays.name ?? ''),
//                 );
//               }).toList(),
//               onChanged: (Pays? newValue) {
//                 setState(() {
//                   _selectedPays = newValue;
//                 });
//               },
//               validator: (value) {
//                 if (value == null) {
//                   return 'Veuillez sélectionner un pays';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             // Email Field
//             _buildTextField(
//               controller: _emailController,
//               label: 'Email',
//               icon: Icons.email,
//               validator: (value) {
//                 if (value == null || value.isEmpty || !value.contains('@')) {
//                   return 'Veuillez entrer un email valide';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             // Password Field
//             _buildPasswordField(
//               controller: _passwordController,
//               label: 'Mot de passe',
//               validator: (value) {
//                 if (value == null || value.length < 6) {
//                   return 'Le mot de passe doit comporter au moins 6 caractères';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 20),
//             // Confirm Password Field
//             _buildPasswordField(
//               controller: _confirmPasswordController,
//               label: 'Confirmer le mot de passe',
//               validator: (value) {
//                 if (value != _passwordController.text) {
//                   return 'Les mots de passe ne correspondent pas';
//                 }
//                 return null;
//               },
//             ),
//             const SizedBox(height: 30),
//             // Submit Button with loading state
//             ElevatedButton(
//               onPressed: _isLoading ? null : _signup,
//               child: _isLoading
//                   ? const SizedBox(
//                       width: 24,
//                       height: 24,
//                       child: CircularProgressIndicator(
//                         color: Colors.white,
//                         strokeWidth: 2,
//                       ),
//                     )
//                   : const Text('S\'inscrire'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Method to build regular text fields
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     required String? Function(String?) validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: Icon(icon),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//       ),
//       validator: validator,
//     );
//   }

//   // Method to build password fields
//   Widget _buildPasswordField({
//     required TextEditingController controller,
//     required String label,
//     required String? Function(String?) validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       obscureText: true,
//       decoration: InputDecoration(
//         labelText: label,
//         prefixIcon: const Icon(Icons.lock),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//         ),
//       ),
//       validator: validator,
//     );
//   }

//   // Form submission handler
//   void _signup() async {
//     if (_formKey.currentState != null && _formKey.currentState!.validate()) {
//       setState(() {
//         _isLoading = true;
//       });

//       Map<String, String> formData = {
//         'fullName': _fullNameController.text,
//         'firstName': _firstNameController.text,
//         'address': _addressController.text,
//         'postalCode': _postalCodeController.text,
//         'city': _cityController.text,
//         'phone': _phoneController.text,
//         'country': _countryController.text,
//         'email': _emailController.text,
//         'password': _passwordController.text,
//         'confirmPassword': _confirmPasswordController.text,
//       };

//       // Call the onSubmit callback from the parent widget
//       widget.onSubmit(formData);

//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }
// }

import 'package:automoto/models/pays/pays_model.dart';
import 'package:automoto/services/Pays/pays_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Import the flutter_svg package
// import 'package:dropdown_search/dropdown_search.dart';

class ClientForm extends StatefulWidget {
  final Function(Map<String, String>) onSubmit;

  const ClientForm({Key? key, required this.onSubmit}) : super(key: key);

  @override
  _ClientFormState createState() => _ClientFormState();
}

class _ClientFormState extends State<ClientForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _postalCodeController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _isLoading = false;
  Pays? _selectedPays; // Pays sélectionné
  List<Pays> _paysList = []; // List of countries
  final CountriesService _countriesService = CountriesService();

  @override
  void initState() {
    super.initState();
    _loadPays();
  }

  // Method to load countries from the service
  Future<void> _loadPays() async {
    try {
      // Fetching the list of countries from the service
      List<Pays> countries = await _countriesService.fetchAllCountries();
      if (mounted) {
        setState(() {
          _paysList = countries;
        });
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Erreur lors de la récupération des pays: $e',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey, // Key for form validation
        child: Column(
          children: [
            // Full Name Field
            _buildTextField(
              controller: _fullNameController,
              label: 'Nom',
              icon: Icons.person,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre nom';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            // First Name Field
            _buildTextField(
              controller: _firstNameController,
              label: 'Prénom',
              icon: Icons.person_outline,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre prénom';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            // Address Field
            _buildTextField(
              controller: _addressController,
              label: 'Adresse',
              icon: Icons.home,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre adresse';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            // Postal Code Field
            _buildTextField(
              controller: _postalCodeController,
              label: 'Code Postal',
              icon: Icons.location_on,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer le code postal';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            // City Field
            _buildTextField(
              controller: _cityController,
              label: 'Ville',
              icon: Icons.location_city,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer la ville';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            // Phone Field
            // _buildTextField(
            //   controller: _phoneController,
            //   label: 'Téléphone',
            //   icon: Icons.phone,
            //   validator: (value) {
            //     if (value == null || value.isEmpty) {
            //       return 'Veuillez entrer votre numéro de téléphone';
            //     }
            //     return null;
            //   },
            // ),

            _buildTextField(
              controller: _phoneController,
              label: 'Téléphone',
              icon: Icons.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Veuillez entrer votre numéro de téléphone';
                }

                final phoneRegExp = RegExp(r'^[0-9]+$');
                if (!phoneRegExp.hasMatch(value)) {
                  return 'Le numéro de téléphone doit contenir uniquement des chiffres';
                }

                if (value.length < 10 || value.length > 15) {
                  return 'Le numéro de téléphone doit comporter entre 10 et 15 chiffres';
                }

                return null;
              },
            ),

            const SizedBox(height: 20),
            DropdownButtonFormField<Pays>(
              decoration: InputDecoration(
                labelText: 'Pays',
                border: OutlineInputBorder(),
              ),
              // padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
              value: _selectedPays,
              items: _paysList.map((Pays pays) {
                return DropdownMenuItem<Pays>(
                  value: pays,
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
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
                          style: TextStyle(
                              fontSize: 14), // Adjust font size if needed
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
              onChanged: (Pays? newValue) {
                setState(() {
                  _selectedPays = newValue;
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
            // Email Field
            _buildTextField(
              controller: _emailController,
              label: 'Email',
              icon: Icons.email,
              validator: (value) {
                if (value == null || value.isEmpty || !value.contains('@')) {
                  return 'Veuillez entrer un email valide';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            // Password Field
            _buildPasswordField(
              controller: _passwordController,
              label: 'Mot de passe',
              validator: (value) {
                if (value == null || value.length < 6) {
                  return 'Le mot de passe doit comporter au moins 6 caractères';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            // Confirm Password Field
            _buildPasswordField(
              controller: _confirmPasswordController,
              label: 'Confirmer le mot de passe',
              validator: (value) {
                if (value != _passwordController.text) {
                  return 'Les mots de passe ne correspondent pas';
                }
                return null;
              },
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: _isLoading ? null : _signup,
              child: _isLoading
                  ? const SizedBox(
                      // width: 24,
                      // height: 24,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.0,
                      ),
                    )
                  : const Text('S\'inscrire'),
              style: ElevatedButton.styleFrom(
                // padding: const EdgeInsets.symmetric(vertical: 15),
                minimumSize: const Size(double.infinity,
                    50), // largeur maximale (infinity) et hauteur de 50

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Method to build regular text fields
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      validator: validator,
    );
  }

  // Method to build password fields
  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.lock),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      validator: validator,
    );
  }

  // Form submission handler
  void _signup() async {
    if (_formKey.currentState != null && _formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      Map<String, String> formData = {
        'fullName': _fullNameController.text,
        'firstName': _firstNameController.text,
        'address': _addressController.text,
        'postalCode': _postalCodeController.text,
        'city': _cityController.text,
        'phone': _phoneController.text,
        'country': _selectedPays?.name ?? '',
        'email': _emailController.text,
        'password': _passwordController.text,
        'confirmPassword': _confirmPasswordController.text,
      };

      // Call the onSubmit callback from the parent widget
      widget.onSubmit(formData);

      setState(() {
        _isLoading = false;
      });
    }
  }
}
