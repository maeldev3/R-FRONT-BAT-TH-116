// import 'package:automoto/models/pays/pays_model.dart';
// import 'package:automoto/services/Pays/pays_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// class GarageForm extends StatefulWidget {
//   final Function(Map<String, String>) onSubmit;

//   GarageForm({required this.onSubmit});

//   @override
//   _GarageFormState createState() => _GarageFormState();
// }

// class _GarageFormState extends State<GarageForm> {
//   final _formKey =
//       GlobalKey<FormState>(); // GlobalKey pour contrôler le formulaire
//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController =
//       TextEditingController();
//   final TextEditingController _addressController = TextEditingController();
//   final TextEditingController _postalCodeController = TextEditingController();
//   final TextEditingController _cityController = TextEditingController();
//   final CountriesService _countriesService = CountriesService();
//   bool _isPasswordVisible = false;
//   bool _isConfirmPasswordVisible = false;
//   bool _isLoading = false;
//   Pays? _selectedPays; // Pays sélectionné
//   List<Pays> _paysList = []; // List of countries

//   @override
//   void initState() {
//     super.initState();
//     _loadPays();
//   }

//   // Method to load countries from the service
//   Future<void> _loadPays() async {
//     try {
//       // Fetching the list of countries from the service
//       List<Pays> countries = await _countriesService.fetchAllCountries();
//       if (mounted) {
//         setState(() {
//           _paysList = countries;
//         });
//       }
//     } catch (e) {
//       Fluttertoast.showToast(
//         msg: 'Erreur lors de la récupération des pays: $e',
//         toastLength: Toast.LENGTH_LONG,
//         gravity: ToastGravity.BOTTOM,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: _formKey, // Associer la clé au formulaire
//       child: Column(
//         children: [
//           Container(
//             width: double.infinity,
//             child: TextFormField(
//               controller: _fullNameController,
//               decoration: InputDecoration(
//                 labelText: 'Nom complet',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 prefixIcon: Icon(Icons.person),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Veuillez entrer votre nom complet';
//                 }
//                 return null;
//               },
//             ),
//           ),
//           const SizedBox(height: 20),
//           Container(
//             width: double.infinity,
//             child: TextFormField(
//               controller: _emailController,
//               decoration: InputDecoration(
//                 labelText: 'Email',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 prefixIcon: Icon(Icons.email),
//               ),
//               validator: (value) {
//                 if (value == null || value.isEmpty || !value.contains('@')) {
//                   return 'Veuillez entrer un email valide';
//                 }
//                 return null;
//               },
//             ),
//           ),
//           const SizedBox(height: 20),

//           DropdownButtonFormField<Pays>(
//             decoration: InputDecoration(
//               labelText: 'Pays',
//               border: OutlineInputBorder(),
//             ),
//             // padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
//             value: _selectedPays,
//             items: _paysList.map((Pays pays) {
//               return DropdownMenuItem<Pays>(
//                 value: pays,
//                 child: Padding(
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       if (pays.flag != null && pays.flag!.isNotEmpty)
//                         SizedBox(
//                           width: 20,
//                           height: 15,
//                           child: SvgPicture.network(
//                             pays.flag!,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       const SizedBox(width: 10),
//                       Text(
//                         pays.name ?? '',
//                         style: TextStyle(
//                             fontSize: 14), // Adjust font size if needed
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }).toList(),
//             onChanged: (Pays? newValue) {
//               setState(() {
//                 _selectedPays = newValue;
//               });
//             },
//             validator: (value) {
//               if (value == null) {
//                 return 'Veuillez sélectionner un pays';
//               }
//               return null;
//             },
//           ),

//           const SizedBox(height: 20),
//           const SizedBox(height: 20),
//           // Postal Code Field
//           _buildTextField(
//             controller: _postalCodeController,
//             label: 'Code Postal',
//             icon: Icons.location_on,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Veuillez entrer le code postal';
//               }
//               return null;
//             },
//           ),
//           const SizedBox(height: 20),
//           // City Field
//           _buildTextField(
//             controller: _cityController,
//             label: 'Ville',
//             icon: Icons.location_city,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Veuillez entrer la ville';
//               }
//               return null;
//             },
//           ),
//           const SizedBox(height: 20),
//           Container(
//             width: double.infinity,
//             child: TextFormField(
//               controller: _passwordController,
//               decoration: InputDecoration(
//                 labelText: 'Mot de passe',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 prefixIcon: Icon(Icons.lock),
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     _isPasswordVisible
//                         ? Icons.visibility
//                         : Icons.visibility_off,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _isPasswordVisible = !_isPasswordVisible;
//                     });
//                   },
//                 ),
//               ),
//               obscureText: !_isPasswordVisible,
//               validator: (value) {
//                 if (value == null || value.length < 6) {
//                   return 'Le mot de passe doit comporter au moins 6 caractères';
//                 }
//                 return null;
//               },
//             ),
//           ),
//           const SizedBox(height: 20),
//           Container(
//             width: double.infinity,
//             child: TextFormField(
//               controller: _confirmPasswordController,
//               decoration: InputDecoration(
//                 labelText: 'Confirmer le mot de passe',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 prefixIcon: Icon(Icons.lock_outline),
//                 suffixIcon: IconButton(
//                   icon: Icon(
//                     _isConfirmPasswordVisible
//                         ? Icons.visibility
//                         : Icons.visibility_off,
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
//                     });
//                   },
//                 ),
//               ),
//               obscureText: !_isConfirmPasswordVisible,
//               validator: (value) {
//                 if (value == null || value != _passwordController.text) {
//                   return 'Les mots de passe ne correspondent pas';
//                 }
//                 return null;
//               },
//             ),
//           ),
//           const SizedBox(height: 30),
//           ElevatedButton(
//             onPressed: _isLoading ? null : _signup,
//             child: _isLoading
//                 ? const SizedBox(
//                     // width: 24,
//                     // height: 24,
//                     child: CircularProgressIndicator(
//                       color: Colors.white,
//                       strokeWidth: 2.0,
//                     ),
//                   )
//                 : const Text('S\'inscrire'),
//             style: ElevatedButton.styleFrom(
//               // padding: const EdgeInsets.symmetric(vertical: 15),
//               minimumSize: const Size(double.infinity,
//                   50), // largeur maximale (infinity) et hauteur de 50

//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10.0),
//               ),
//               backgroundColor: Colors.blueAccent,
//               foregroundColor: Colors.white,
//             ),
//           ),
//         ],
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

//   void _signup() {
//     if (_formKey.currentState != null && _formKey.currentState!.validate()) {
//       Map<String, String> formData = {
//         'username': _fullNameController.text,
//         'email': _emailController.text,
//         'password': _passwordController.text,
//         'confirmPassword': _confirmPasswordController.text,
//       };

//       widget.onSubmit(formData);
//     }
//   }
// }
