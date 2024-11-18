// import 'package:flutter/material.dart';
// import 'login_screen.dart';
// import '../../repositories/auth_repository.dart';
// import '../../models/user_model.dart';

// class SignupPage extends StatefulWidget {
//   const SignupPage({Key? key}) : super(key: key);

//   @override
//   _SignupPageState createState() => _SignupPageState();
// }

// class _SignupPageState extends State<SignupPage> {
//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController =
//       TextEditingController();
//   final AuthRepository _authRepository = AuthRepository();

//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;
//   bool _isLoading = false; // Nouvelle variable pour l'état de chargement
//   String? _errorMessage;
//   final _formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               const Text(
//                 'Créez votre compte',
//                 style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 10),
//               const Text(
//                 "Application de gestion de garage pour voitures et motos, décrite comme une application automobile.",
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 30),
//               TextFormField(
//                 controller: _fullNameController,
//                 decoration: InputDecoration(
//                   labelText: 'Nom Complet',
//                   prefixIcon: const Icon(Icons.person),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Veuillez entrer votre nom complet";
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               TextFormField(
//                 controller: _emailController,
//                 keyboardType: TextInputType.emailAddress,
//                 decoration: InputDecoration(
//                   labelText: 'Email',
//                   prefixIcon: const Icon(Icons.email),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Veuillez entrer votre email";
//                   }
//                   String pattern =
//                       r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
//                   RegExp regExp = RegExp(pattern);
//                   if (!regExp.hasMatch(value)) {
//                     return "Veuillez entrer un email valide";
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               TextFormField(
//                 controller: _passwordController,
//                 obscureText: _obscurePassword,
//                 decoration: InputDecoration(
//                   labelText: 'Mot de passe',
//                   prefixIcon: const Icon(Icons.lock),
//                   suffixIcon: IconButton(
//                     icon: Icon(
//                       _obscurePassword
//                           ? Icons.visibility
//                           : Icons.visibility_off,
//                     ),
//                     onPressed: () {
//                       setState(() {
//                         _obscurePassword = !_obscurePassword;
//                       });
//                     },
//                   ),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.length < 6) {
//                     return "Le mot de passe doit contenir au moins 6 caractères";
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               TextFormField(
//                 controller: _confirmPasswordController,
//                 obscureText: _obscureConfirmPassword,
//                 decoration: InputDecoration(
//                   labelText: 'Confirmer le mot de passe',
//                   prefixIcon: const Icon(Icons.lock),
//                   suffixIcon: IconButton(
//                     icon: Icon(
//                       _obscureConfirmPassword
//                           ? Icons.visibility
//                           : Icons.visibility_off,
//                     ),
//                     onPressed: () {
//                       setState(() {
//                         _obscureConfirmPassword = !_obscureConfirmPassword;
//                       });
//                     },
//                   ),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 validator: (value) {
//                   if (value != _passwordController.text) {
//                     return "Les mots de passe ne correspondent pas";
//                   }
//                   return null;
//                 },
//               ),
//               if (_errorMessage != null) ...[
//                 const SizedBox(height: 10),
//                 Text(
//                   _errorMessage!,
//                   style: const TextStyle(color: Colors.red),
//                   textAlign: TextAlign.center,
//                 ),
//               ],
//               const SizedBox(height: 30),
//               // Bouton "S'inscrire" avec gestion du chargement
//               ElevatedButton(
//                 onPressed: _isLoading
//                     ? null
//                     : _signup, // Désactiver si en cours de chargement
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   backgroundColor: Colors.blueAccent,
//                   foregroundColor: Colors.white,
//                 ),
//                 child: _isLoading
//                     ? const SizedBox(
//                         width: 24,
//                         height: 24,
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 2,
//                         ),
//                       )
//                     : const Text(
//                         'S\'inscrire',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text("Vous avez déjà un compte ?"),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.of(context).pushReplacement(
//                         MaterialPageRoute(
//                             builder: (context) => const LoginPage()),
//                       );
//                     },
//                     child: const Text('Se connecter'),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Future<void> _signup() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() {
//         _isLoading = true; // Activer le mode chargement
//         _errorMessage = null;
//       });

//       String fullName = _fullNameController.text;
//       String email = _emailController.text;
//       String password = _passwordController.text;

//       User? user = await _authRepository.register(fullName, email, password);

//       setState(() {
//         _isLoading = false; // Désactiver le mode chargement après l'inscription
//       });

//       if (user != null) {
//         Navigator.of(context).pushReplacement(
//           MaterialPageRoute(builder: (context) => const LoginPage()),
//         );
//         print('Inscription réussie');
//       } else {
//         setState(() {
//           _errorMessage = 'Échec de l\'inscription. Veuillez réessayer.';
//         });
//       }
//     }
//   }
// }

// import 'package:automoto/models/client/client_model.dart';
// import 'package:automoto/repositories/client_repository.dart';
// import 'package:automoto/screens/auth/login/client.dart';
// import 'package:automoto/screens/auth/login/user.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'login_screen.dart';
// import '../../repositories/auth_repository.dart';
// import '../../models/user_model.dart';

// class SignupPage extends StatefulWidget {
//   const SignupPage({Key? key}) : super(key: key);

//   @override
//   _SignupPageState createState() => _SignupPageState();
// }

// class _SignupPageState extends State<SignupPage> {
//   final AuthRepository _authRepository = AuthRepository();
//   final _clientRepository = ClientRepository();

//   final TextEditingController _fullNameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController =
//       TextEditingController();
//   bool _isLoading = false;
//   String _userType = 'Client'; // Valeur par défaut
//   String? _errorMessage;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             padding: const EdgeInsets.all(20.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 const Text(
//                   'Créez votre compte',
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 10),
//                 const Text(
//                   "Application de gestion de garage pour voitures et motos, décrite comme une application automobile.",
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.grey,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 30),
//                 DropdownButtonFormField<String>(
//                   value: _userType,
//                   items: ['Client', 'Garage'].map((String type) {
//                     return DropdownMenuItem(
//                       value: type,
//                       child: Text(type),
//                     );
//                   }).toList(),
//                   onChanged: (String? newValue) {
//                     setState(() {
//                       _userType = newValue!;
//                     });
//                   },
//                   // decoration: const InputDecoration(labelText: 'Type de compte',),
//                   decoration: InputDecoration(
//                     labelText: 'Type de compte',
//                     prefixIcon: const Icon(Icons.email),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 if (_userType == 'Client')
//                   ClientForm(onSubmit: _handleFormSubmitClient),
//                 if (_userType == 'Garage')
//                   GarageForm(onSubmit: _handleFormSubmit),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }

//   Future<void> _handleFormSubmit(Map<String, String> formData) async {
//     //   // Vous pouvez utiliser formData pour traiter les informations
//     // print("Form Data: ${formData}");
//     String fullName = formData['username'] ?? ''; // Utiliser la clé correcte
//     String email = formData['email'] ?? '';
//     String password = formData['password'] ?? '';

//     try {
//       // Appel de la méthode pour l'inscription avec les données fournies
//       User? user = await _authRepository.register(fullName, email, password);
//       Fluttertoast.showToast(
//         msg: "Utilisateur ajouté avec succès !",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM,
//         backgroundColor: Colors.black54,
//         textColor: Colors.white,
//         fontSize: 16.0,
//       );
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => LoginPage(),
//         ),
//       );
//     } catch (e) {
//       print('$e');
//       String errorMessage = e.toString();
//       showToastWithDelay(errorMessage);
//     }
//   }

//   Future<void> _handleFormSubmitClient(Map<String, String> formData) async {
//     print("Form Data Client: ${formData}");

// Client client = Client(
//   firstName: formData['fullName'] ?? '',
//   name: formData['firstName'] ?? '',
//   address: formData['address'] ?? '',
//   codePostal: formData['postalCode'] ?? '',
//   ville: formData['city'] ?? '', // Correspond à ville dans votre modèle
//   phone: formData['phone'] ?? '',
//   pays: formData['country'] ?? '', // Correspond à pays dans votre modèle
//   email: formData['email'] ?? '',
//   password: formData['password'] ?? '',
//   // images: [], user: null,
// );

// try {
//   await _clientRepository.createClientGarage(client);

//       Fluttertoast.showToast(
//         msg: "Client ajouté avec succès !",
//         toastLength: Toast.LENGTH_SHORT,
//         gravity: ToastGravity.BOTTOM,
//         backgroundColor: Colors.black54,
//         textColor: Colors.white,
//         fontSize: 16.0,
//       );

//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => LoginPage(),
//         ),
//       );
//     } catch (e) {
//       String errorMessage = e.toString();
//       showToastWithDelay(errorMessage);
//     }
//   }

//   void showToastWithDelay(String errorMessage) {
//     // Afficher le toast immédiatement
//     Fluttertoast.showToast(
//       msg: errorMessage,
//       toastLength: Toast.LENGTH_LONG, // Utiliser une durée longue
//       gravity: ToastGravity.BOTTOM,
//       backgroundColor: Colors.red,
//       textColor: Colors.white,
//       fontSize: 16.0,
//     );

//     // Ajouter un délai supplémentaire si vous voulez enchaîner d'autres actions après 5 secondes
//     Future.delayed(Duration(seconds: 5), () {
//       // Si vous voulez effectuer une autre action après le toast, par exemple, afficher un autre message ou autre
//       print("5 secondes écoulées après le toast");
//     });
//   }
// }

// import 'package:flutter/material.dart';

// class SignUpForm extends StatefulWidget {
//   @override
//   _SignUpFormState createState() => _SignUpFormState();
// }

// class _SignUpFormState extends State<SignUpForm> {
//   int _currentStep = 0;
//   final _formKey = GlobalKey<FormState>();
//   Map<String, String> _formData = {};

//   List<Step> _steps() {
//     return [
//       Step(
//         title: Text('Step 1: Basic Info'),
//         content: Column(
//           children: [
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Username'),
//               onSaved: (value) {
//                 _formData['username'] = value!;
//               },
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Email'),
//               onSaved: (value) {
//                 _formData['email'] = value!;
//               },
//             ),
//           ],
//         ),
//         isActive: _currentStep >= 0,
//       ),
//       Step(
//         title: Text('Step 2: Password'),
//         content: Column(
//           children: [
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Password'),
//               obscureText: true,
//               onSaved: (value) {
//                 _formData['password'] = value!;
//               },
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Confirm Password'),
//               obscureText: true,
//               onSaved: (value) {
//                 _formData['confirmPassword'] = value!;
//               },
//             ),
//           ],
//         ),
//         isActive: _currentStep >= 1,
//       ),
//       Step(
//         title: Text('Step 3: Additional Info'),
//         content: Column(
//           children: [
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Phone'),
//               onSaved: (value) {
//                 _formData['phone'] = value!;
//               },
//             ),
//             TextFormField(
//               decoration: InputDecoration(labelText: 'Address'),
//               onSaved: (value) {
//                 _formData['address'] = value!;
//               },
//             ),
//           ],
//         ),
//         isActive: _currentStep >= 2,
//       ),
//     ];
//   }

//   void _nextStep() {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();
//       setState(() {
//         if (_currentStep < _steps().length - 1) {
//           _currentStep += 1;
//         }
//       });
//     }
//   }

//   void _submitForm() {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();
//       // Process the form data
//       print(_formData);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Sign Up')),
//       body: Stepper(
//         currentStep: _currentStep,
//         onStepContinue:
//             _currentStep == _steps().length - 1 ? _submitForm : _nextStep,
//         onStepCancel: _currentStep == 0
//             ? null
//             : () {
//                 setState(() {
//                   _currentStep -= 1;
//                 });
//               },
//         steps: _steps(),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class SignUpForm extends StatefulWidget {
//   @override
//   _SignUpFormState createState() => _SignUpFormState();
// }

// class _SignUpFormState extends State<SignUpForm> {
//   int _currentStep = 0;
//   final _formKey = GlobalKey<FormState>();
//   final Map<String, String> _formData = {};

//   List<Step> _buildSteps() {
//     return [
//       Step(
//         title:
//             Text('Basic Info', style: TextStyle(fontWeight: FontWeight.bold)),
//         content: Column(
//           children: [
//             _buildTextFormField('Username', 'Enter your username', 'username'),
//             _buildTextFormField('Email', 'Enter your email', 'email',
//                 keyboardType: TextInputType.emailAddress),
//           ],
//         ),
//         isActive: _currentStep >= 0,
//         state: _currentStep > 0 ? StepState.complete : StepState.indexed,
//       ),
//       Step(
//         title: Text('Password', style: TextStyle(fontWeight: FontWeight.bold)),
//         content: Column(
//           children: [
//             _buildTextFormField('Password', 'Enter your password', 'password',
//                 obscureText: true),
//             _buildTextFormField(
//                 'Confirm Password', 'Re-enter your password', 'confirmPassword',
//                 obscureText: true),
//           ],
//         ),
//         isActive: _currentStep >= 1,
//         state: _currentStep > 1 ? StepState.complete : StepState.indexed,
//       ),
//       Step(
//         title: Text('Additional Info',
//             style: TextStyle(fontWeight: FontWeight.bold)),
//         content: Column(
//           children: [
//             _buildTextFormField('Phone', 'Enter your phone number', 'phone',
//                 keyboardType: TextInputType.phone),
//             _buildTextFormField('Address', 'Enter your address', 'address'),
//           ],
//         ),
//         isActive: _currentStep >= 2,
//         state: _currentStep == 2 ? StepState.indexed : StepState.complete,
//       ),
//     ];
//   }

//   TextFormField _buildTextFormField(String label, String hint, String key,
//       {bool obscureText = false,
//       TextInputType keyboardType = TextInputType.text}) {
//     return TextFormField(
//       decoration: InputDecoration(
//         labelText: label,
//         hintText: hint,
//         border: OutlineInputBorder(),
//         filled: true,
//         fillColor: Colors.grey[200],
//         contentPadding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 20.0),
//       ),
//       obscureText: obscureText,
//       keyboardType: keyboardType,
//       onSaved: (value) {
//         _formData[key] = value ?? '';
//       },
//       validator: (value) {
//         if (value == null || value.isEmpty) {
//           return 'Please enter $label';
//         }
//         return null;
//       },
//     );
//   }

//   void _nextStep() {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();
//       setState(() {
//         if (_currentStep < _buildSteps().length - 1) {
//           _currentStep += 2;
//         }
//       });
//     }
//   }

//   void _backStep() {
//     setState(() {
//       if (_currentStep > 0) {
//         _currentStep -= 1;
//       }
//     });
//   }

//   void _submitForm() {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();
//       // Process the form data
//       print(_formData);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Sign Up', style: TextStyle(fontSize: 24)),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: Form(
//         key: _formKey,
//         child: Stepper(
//           type: StepperType.vertical,
//           currentStep: _currentStep,
//           onStepContinue: _currentStep == _buildSteps().length - 1
//               ? _submitForm
//               : _nextStep,
//           onStepCancel: _backStep,
//           steps: _buildSteps(),
//           controlsBuilder: (BuildContext context, ControlsDetails details) {
//             return Row(
//               children: [
//                 ElevatedButton(
//                   onPressed: details.onStepContinue,
//                   child: Text(_currentStep == _buildSteps().length - 1
//                       ? 'Submit'
//                       : 'Next'),
//                 ),
//                 SizedBox(width: 8),
//                 if (_currentStep > 0)
//                   OutlinedButton(
//                     onPressed: details.onStepCancel,
//                     child: Text('Back'),
//                   ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class SignUpPage extends StatefulWidget {
//   @override
//   _SignUpPageState createState() => _SignUpPageState();
// }

// class _SignUpPageState extends State<SignUpPage> {
//   int _currentStep = 0;
//   String? selectedCountry = 'United States';
//   String? selectedNumber;
//   final _formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Sign Up'),
//         centerTitle: true,
//       ),
//       body: Stepper(
//         type: StepperType.horizontal,
//         currentStep: _currentStep,
//         onStepContinue: () {
//           if (_currentStep < 2) {
//             setState(() {
//               _currentStep += 1;
//             });
//           }
//         },
//         onStepCancel: () {
//           if (_currentStep > 0) {
//             setState(() {
//               _currentStep -= 1;
//             });
//           }
//         },
//         steps: [
//           // Step 1: Contact Form
//           Step(
//             title: Text('Contact'),
//             content: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'First Name'),
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Last Name'),
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Your phone'),
//                     keyboardType: TextInputType.phone,
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Email'),
//                     keyboardType: TextInputType.emailAddress,
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Company Name'),
//                   ),
//                   DropdownButtonFormField<String>(
//                     decoration:
//                         InputDecoration(labelText: 'Categories of businesses'),
//                     value: 'Category 1',
//                     items: ['Category 1', 'Category 2']
//                         .map((category) => DropdownMenuItem<String>(
//                               value: category,
//                               child: Text(category),
//                             ))
//                         .toList(),
//                     onChanged: (value) {},
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Password'),
//                     obscureText: true,
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Confirm Password'),
//                     obscureText: true,
//                   ),
//                 ],
//               ),
//             ),
//             isActive: _currentStep == 0,
//           ),

//           // Step 2: Choice Number
//           Step(
//             title: Text('Choice number'),
//             content: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 DropdownButtonFormField<String>(
//                   decoration: InputDecoration(labelText: 'Country'),
//                   value: selectedCountry,
//                   items: ['United States', 'Canada']
//                       .map((country) => DropdownMenuItem<String>(
//                             value: country,
//                             child: Text(country),
//                           ))
//                       .toList(),
//                   onChanged: (value) {
//                     setState(() {
//                       selectedCountry = value;
//                     });
//                   },
//                 ),
//                 TextFormField(
//                   decoration: InputDecoration(labelText: 'Your zip code'),
//                 ),
//                 SizedBox(height: 10),
//                 Text('Select a Number'),
//                 RadioListTile<String>(
//                   title: Text('(585) 123-4567'),
//                   value: '(585) 123-4567',
//                   groupValue: selectedNumber,
//                   onChanged: (value) {
//                     setState(() {
//                       selectedNumber = value;
//                     });
//                   },
//                 ),
//                 RadioListTile<String>(
//                   title: Text('(585) 330-2200'),
//                   value: '(585) 330-2200',
//                   groupValue: selectedNumber,
//                   onChanged: (value) {
//                     setState(() {
//                       selectedNumber = value;
//                     });
//                   },
//                 ),
//               ],
//             ),
//             isActive: _currentStep == 1,
//           ),

//           // Step 3: Script Configuration
//           Step(
//             title: Text('Script'),
//             content: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text('1. If they are calling',
//                     style: TextStyle(fontWeight: FontWeight.bold)),
//                 DropdownButtonFormField<String>(
//                   decoration: InputDecoration(labelText: 'to'),
//                   items: ['Cancel an appointment', 'Ask about a product']
//                       .map((option) => DropdownMenuItem<String>(
//                             value: option,
//                             child: Text(option),
//                           ))
//                       .toList(),
//                   onChanged: (value) {},
//                 ),
//                 DropdownButtonFormField<String>(
//                   decoration: InputDecoration(labelText: 'then'),
//                   items: ['Send push notification', 'Ask for their information']
//                       .map((option) => DropdownMenuItem<String>(
//                             value: option,
//                             child: Text(option),
//                           ))
//                       .toList(),
//                   onChanged: (value) {},
//                 ),
//                 SizedBox(height: 20),
//                 Text('2. If they are calling',
//                     style: TextStyle(fontWeight: FontWeight.bold)),
//                 DropdownButtonFormField<String>(
//                   decoration: InputDecoration(labelText: 'to'),
//                   items: ['Ask about a product', 'Inquire about services']
//                       .map((option) => DropdownMenuItem<String>(
//                             value: option,
//                             child: Text(option),
//                           ))
//                       .toList(),
//                   onChanged: (value) {},
//                 ),
//                 DropdownButtonFormField<String>(
//                   decoration: InputDecoration(labelText: 'then'),
//                   items:
//                       ['Ask for their information', 'Provide company details']
//                           .map((option) => DropdownMenuItem<String>(
//                                 value: option,
//                                 child: Text(option),
//                               ))
//                           .toList(),
//                   onChanged: (value) {},
//                 ),
//                 SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {},
//                   child: Text('+ Add script'),
//                 ),
//                 SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {},
//                   child: Text('Save & Continue'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                     padding: EdgeInsets.symmetric(horizontal: 40),
//                   ),
//                 ),
//               ],
//             ),
//             isActive: _currentStep == 2,
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class SignUpPage extends StatefulWidget {
//   @override
//   _SignUpPageState createState() => _SignUpPageState();
// }

// class _SignUpPageState extends State<SignUpPage> {
//   int _currentStep = 0;
//   String? selectedCountry = 'United States';
//   String? selectedNumber;
//   final _formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Sign Up'),
//         centerTitle: true,
//       ),
//       body: Stepper(
//         type: StepperType.horizontal,
//         currentStep: _currentStep,
//         onStepContinue: () {
//           if (_formKey.currentState?.validate() ?? false) {
//             if (_currentStep < 2) {
//               setState(() {
//                 _currentStep += 1;
//               });
//             }
//           }
//         },
//         onStepCancel: () {
//           if (_currentStep > 0) {
//             setState(() {
//               _currentStep -= 1;
//             });
//           }
//         },
//         steps: [
//           // Step 1: Contact Form
//           Step(
//             title: const Text('Contact'),
//             isActive: _currentStep == 0,
//             content: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildRoundedTextFormField(
//                       'First Name', 'Please enter your first name'),
//                   const SizedBox(height: 10),
//                   _buildRoundedTextFormField(
//                       'Last Name', 'Please enter your last name'),
//                   const SizedBox(height: 10),
//                   _buildRoundedTextFormField(
//                       'Your phone', 'Please enter your phone number',
//                       keyboardType: TextInputType.phone),
//                   const SizedBox(height: 10),
//                   _buildRoundedTextFormField(
//                       'Email', 'Please enter a valid email',
//                       keyboardType: TextInputType.emailAddress),
//                   const SizedBox(height: 10),
//                   _buildRoundedTextFormField('Company Name', null),
//                   const SizedBox(height: 10),
//                   _buildDropdownField(
//                       'Categories of businesses', ['Category 1', 'Category 2']),
//                   const SizedBox(height: 10),
//                   _buildRoundedTextFormField(
//                       'Password', 'Password must be at least 6 characters long',
//                       obscureText: true),
//                   const SizedBox(height: 10),
//                   _buildRoundedTextFormField(
//                       'Confirm Password', 'Please confirm your password',
//                       obscureText: true),
//                 ],
//               ),
//             ),
//           ),

//           // Step 2: Choice Number
//           Step(
//             title: const Text('Choice number'),
//             isActive: _currentStep == 1,
//             content: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _buildDropdownField('Country', ['United States', 'Canada']),
//                 const SizedBox(height: 10),
//                 _buildRoundedTextFormField(
//                     'Your zip code', 'Please enter your zip code'),
//                 const SizedBox(height: 10),
//                 const Text('Select a Number'),
//                 _buildRoundedRadioButton('(585) 123-4567'),
//                 _buildRoundedRadioButton('(585) 330-2200'),
//               ],
//             ),
//           ),

//           // Step 3: Script Configuration
//           Step(
//             title: const Text('Script'),
//             isActive: _currentStep == 2,
//             content: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text('1. If they are calling',
//                     style: TextStyle(fontWeight: FontWeight.bold)),
//                 _buildDropdownField(
//                     'to', ['Cancel an appointment', 'Ask about a product']),
//                 const SizedBox(height: 10),
//                 _buildDropdownField('then',
//                     ['Send push notification', 'Ask for their information']),
//                 const SizedBox(height: 20),
//                 const Text('2. If they are calling',
//                     style: TextStyle(fontWeight: FontWeight.bold)),
//                 _buildDropdownField(
//                     'to', ['Ask about a product', 'Inquire about services']),
//                 const SizedBox(height: 10),
//                 _buildDropdownField('then',
//                     ['Ask for their information', 'Provide company details']),
//                 const SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {},
//                   child: const Text('+ Add script'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     padding: const EdgeInsets.symmetric(horizontal: 40),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {},
//                   child: const Text('Save & Continue'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                     padding: const EdgeInsets.symmetric(horizontal: 40),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRoundedTextFormField(String label, String? validatorText,
//       {bool obscureText = false, TextInputType? keyboardType}) {
//     return TextFormField(
//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(30.0),
//         ),
//       ),
//       obscureText: obscureText,
//       keyboardType: keyboardType,
//       validator: (value) {
//         if (validatorText != null && (value == null || value.isEmpty)) {
//           return validatorText;
//         }
//         return null;
//       },
//     );
//   }

//   Widget _buildDropdownField(String label, List<String> options) {
//     return DropdownButtonFormField<String>(
//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(30.0),
//         ),
//       ),
//       value: options[0],
//       items: options.map((option) {
//         return DropdownMenuItem<String>(
//           value: option,
//           child: Text(option),
//         );
//       }).toList(),
//       onChanged: (value) {},
//     );
//   }

//   Widget _buildRoundedRadioButton(String value) {
//     return RadioListTile<String>(
//       title: Text(value),
//       value: value,
//       groupValue: selectedNumber,
//       onChanged: (newValue) {
//         setState(() {
//           selectedNumber = newValue;
//         });
//       },
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(30.0),
//         side: BorderSide(color: Colors.blue),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class SignUpPage extends StatefulWidget {
//   @override
//   _SignUpPageState createState() => _SignUpPageState();
// }

// class _SignUpPageState extends State<SignUpPage> {
//   int _currentStep = 0;
//   String? selectedCountry = 'United States';
//   String? selectedNumber;
//   final _formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Inscription'),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           _buildStepperHeader(),
//           Expanded(
//             child: Stepper(
//               type: StepperType.vertical,
//               currentStep: _currentStep,
//               onStepContinue: () {
//                 if (_formKey.currentState?.validate() ?? false) {
//                   if (_currentStep < 2) {
//                     setState(() {
//                       _currentStep += 1;
//                     });
//                   }
//                 }
//               },
//               onStepCancel: () {
//                 if (_currentStep > 0) {
//                   setState(() {
//                     _currentStep -= 1;
//                   });
//                 }
//               },
//               steps: [
//                 _buildStep('Contact', _currentStep == 0, _buildContactForm()),
//                 _buildStep(
//                     'Localisation', _currentStep == 1, _buildChoiceForm()),
//                 _buildStep(
//                     'Mot de passe', _currentStep == 2, _buildScriptForm()),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStepperHeader() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceAround,
//       children: [
//         _buildStepHeader(1, 'Contact', _currentStep >= 0),
//         _buildStepHeader(2, 'Localisation', _currentStep >= 1),
//         _buildStepHeader(3, 'Mot de passe', _currentStep >= 2),
//       ],
//     );
//   }

//   Widget _buildStepHeader(int step, String label, bool isActive) {
//     return Column(
//       children: [
//         CircleAvatar(
//           backgroundColor: isActive ? Colors.blue : Colors.grey[300],
//           child: Text(
//             '$step',
//             style: TextStyle(color: Colors.white),
//           ),
//         ),
//         const SizedBox(height: 5),
//         Text(
//           label,
//           style: TextStyle(
//             color: isActive ? Colors.blue : Colors.grey,
//             fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//       ],
//     );
//   }

//   Step _buildStep(String title, bool isActive, Widget content) {
//     return Step(
//       title: Text(title,
//           style: const TextStyle(fontSize: 0)), // Hide default title
//       isActive: isActive,
//       content: content,
//     );
//   }

//   Widget _buildContactForm() {
//     return Form(
//       key: _formKey,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildDropdownField('Type de Compte', ['Client', 'Garage']),
//           const SizedBox(height: 20),
//           _buildTextFormField('Nom', 'Please enter your first name'),
//           const SizedBox(height: 20),
//           _buildTextFormField('Prenom', 'Please enter your last name'),
//           const SizedBox(height: 20),
//           _buildTextFormField('Pseudo', 'Please enter your phone number',
//               keyboardType: TextInputType.phone),
//           const SizedBox(height: 20),
//           _buildTextFormField('Email', 'Please enter a valid email',
//               keyboardType: TextInputType.emailAddress),
//           const SizedBox(height: 20),
//         ],
//       ),
//     );
//   }

//   Widget _buildChoiceForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildDropdownField('Pays', ['United States', 'Canada']),
//         const SizedBox(height: 20),
//         _buildTextFormField('Ville', 'Please enter ville'),
//         const SizedBox(height: 20),
//         _buildTextFormField('Address', 'address'),
//         const SizedBox(height: 20),
//         _buildTextFormField('Code Postal ', 'code_postal'),
//         const SizedBox(height: 20),
//         _buildTextFormField('Telephoe', null),
//         const SizedBox(height: 20),
//       ],
//     );
//   }

//   Widget _buildScriptForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildTextFormField(
//             'Password', 'Password must be at least 6 characters long',
//             obscureText: true),
//         const SizedBox(height: 20),
//         _buildTextFormField('Confirm Password', 'Please confirm your password',
//             obscureText: true),
//         const SizedBox(height: 20),
//         ElevatedButton(
//           onPressed: () {},
//           child: const Text('Envoyer'),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.blue,
//             padding: const EdgeInsets.symmetric(horizontal: 2),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildTextFormField(String label, String? validatorText,
//       {bool obscureText = false, TextInputType? keyboardType}) {
//     return TextFormField(
//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8.0),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8.0),
//           borderSide: BorderSide(color: Colors.blue, width: 2.0),
//         ),
//       ),
//       obscureText: obscureText,
//       keyboardType: keyboardType,
//       validator: (value) {
//         if (validatorText != null && (value == null || value.isEmpty)) {
//           return validatorText;
//         }
//         return null;
//       },
//     );
//   }

//   Widget _buildDropdownField(String label, List<String> options) {
//     return DropdownButtonFormField<String>(
//       decoration: InputDecoration(
//         labelText: label,
//         // contentPadding:
//         //     const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         // filled: true,
//         // fillColor: Colors.grey[200], // Couleur de fond douce
//         // border: OutlineInputBorder(
//         //   borderRadius:
//         //       BorderRadius.circular(8.0), // Bordure légèrement arrondie
//         //   borderSide: BorderSide(color: Colors.grey.shade400, width: 1.5),
//         // ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8.0),
//           // borderSide: BorderSide(color: Colors.grey.shade400, width: 1.5),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(8.0),
//           borderSide: BorderSide(color: Colors.blue, width: 2.0),
//         ),
//       ),
//       value: options[0],
//       items: options.map((option) {
//         return DropdownMenuItem<String>(
//           value: option,
//           child: Text(option),
//         );
//       }).toList(),
//       onChanged: (value) {},
//     );
//   }

//   Widget _buildRoundedRadioButton(String value) {
//     return RadioListTile<String>(
//       title: Text(value),
//       value: value,
//       groupValue: selectedNumber,
//       onChanged: (newValue) {
//         setState(() {
//           selectedNumber = newValue;
//         });
//       },
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(30.0),
//         side: BorderSide(color: Colors.blue),
//       ),
//     );
//   }
// }

// Method to load countries from the service
// Future<void> _loadPays() async {
//   try {
//     // Fetching the list of countries from the service
//     List<Pays> countries = await _countriesService.fetchAllCountries();
//     if (mounted) {
//       setState(() {
//         _paysList = countries;
//       });
//     }
//   } catch (e) {
//     Fluttertoast.showToast(
//       msg: 'Erreur lors de la récupération des pays: $e',
//       toastLength: Toast.LENGTH_LONG,
//       gravity: ToastGravity.BOTTOM,
//     );
//   }
// }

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
          // Expanded(
          //   child: Stepper(
          //     type: StepperType.vertical,
          //     currentStep: _currentStep,
          //     onStepContinue: () {
          //       if (_currentStep == 0) {
          //         if (_formKey.currentState?.validate() ?? false) {
          //           setState(() {
          //             _currentStep += 1;
          //           });
          //         }
          //       } else if (_currentStep == 1) {
          //         // Validate the localisation form before moving to the next step
          //         if (_localisationkey.currentState?.validate() ?? false) {
          //           setState(() {
          //             _currentStep += 1;
          //           });
          //         }
          //       }
          //     },
          //     onStepCancel: () {
          //       if (_currentStep > 0) {
          //         setState(() {
          //           _currentStep -= 1;
          //         });
          //       }
          //     },
          //     controlsBuilder: (context, details) {
          //       return Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           ElevatedButton.icon(
          //             icon: const Icon(Icons.arrow_back),
          //             label: Text(_currentStep == 0 ? 'Annuler' : 'Retour'),
          //             style: ElevatedButton.styleFrom(
          //               backgroundColor: Colors.red[400],
          //               foregroundColor: Colors.white, // Couleur du texte
          //               shape: RoundedRectangleBorder(
          //                 borderRadius: BorderRadius.circular(8),
          //               ),
          //             ),
          //             onPressed: details.onStepCancel,
          //           ),
          //           if (_currentStep < 2)
          //             ElevatedButton.icon(
          //               icon: const Icon(Icons.arrow_forward),
          //               label: const Text('Continuer'),
          //               style: ElevatedButton.styleFrom(
          //                 backgroundColor: Colors.blueGrey[700],
          //                 foregroundColor: Colors.white, // Couleur du texte
          //                 shape: RoundedRectangleBorder(
          //                   borderRadius: BorderRadius.circular(
          //                       8), // Rayon des coins arrondis
          //                 ),
          //               ),
          //               onPressed: details.onStepContinue,
          //             ),
          //           if (_currentStep == 2)
          //             ElevatedButton.icon(
          //               icon: isLoading
          //                   ? const SizedBox(
          //                       width: 16,
          //                       height: 16,
          //                       child: CircularProgressIndicator(
          //                         color: Colors.white, // Couleur visible
          //                         strokeWidth: 2, // Plus petit pour s'adapter
          //                       ),
          //                     )
          //                   : const Icon(Icons.send),
          //               label: const Text('Envoyer'),
          //               onPressed: isLoading
          //                   ? null
          //                   : _submitForm, // Désactiver pendant le chargement
          //               style: ElevatedButton.styleFrom(
          //                 backgroundColor: isLoading
          //                     ? Colors.grey
          //                     : Colors.green, // Bouton désactivé
          //                 foregroundColor: Colors.white,
          //                 shape: RoundedRectangleBorder(
          //                   borderRadius: BorderRadius.circular(8),
          //                 ),
          //               ),
          //             ),
          //         ],
          //       );
          //     },
          //     steps: [
          //       _buildStep(
          //         'Contact',
          //         _currentStep == 0,
          //         _buildContactForm(),
          //         _currentStep > 0,
          //       ),
          //       _buildStep(
          //         'Localisation',
          //         _currentStep == 1,
          //         _buildChoiceForm(),
          //         _currentStep > 1,
          //       ),
          //       _buildStep(
          //         'Mot de passe',
          //         _currentStep == 2,
          //         _buildScriptForm(),
          //         _currentStep > 2,
          //       ),
          // ],
          // ),
          // ),

          // Expanded(
          //   child: Stepper(
          //     type: StepperType.vertical,
          //     currentStep: _currentStep,
          //     onStepContinue: () {
          //       if (_currentStep == 0) {
          //         if (_formKey.currentState?.validate() ?? false) {
          //           setState(() {
          //             _currentStep += 1;
          //           });
          //         }
          //       } else if (_currentStep == 1) {
          //         if (_localisationkey.currentState?.validate() ?? false) {
          //           setState(() {
          //             _currentStep += 1;
          //           });
          //         }
          //       }
          //     },
          //     onStepCancel: () {
          //       if (_currentStep > 0) {
          //         setState(() {
          //           _currentStep -= 1;
          //         });
          //       }
          //     },
          //     controlsBuilder: (context, details) {
          //       return Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           ElevatedButton.icon(
          //             icon: const Icon(Icons.arrow_back),
          //             label: Text(_currentStep == 0 ? 'Annuler' : 'Retour'),
          //             style: ElevatedButton.styleFrom(
          //               backgroundColor: Colors.red[400],
          //               foregroundColor: Colors.white,
          //               shape: RoundedRectangleBorder(
          //                 borderRadius: BorderRadius.circular(8),
          //               ),
          //             ),
          //             onPressed: details.onStepCancel,
          //           ),
          //           if (_currentStep < 2)
          //             ElevatedButton.icon(
          //               icon: const Icon(Icons.arrow_forward),
          //               label: const Text('Continuer'),
          //               style: ElevatedButton.styleFrom(
          //                 backgroundColor: Colors.blueGrey[700],
          //                 foregroundColor: Colors.white,
          //                 shape: RoundedRectangleBorder(
          //                   borderRadius: BorderRadius.circular(8),
          //                 ),
          //               ),
          //               onPressed: details.onStepContinue,
          //             ),
          //           if (_currentStep == 2)
          //             ElevatedButton.icon(
          //               icon: isLoading
          //                   ? const SizedBox(
          //                       width: 16,
          //                       height: 16,
          //                       child: CircularProgressIndicator(
          //                         color: Colors.white,
          //                         strokeWidth: 2,
          //                       ),
          //                     )
          //                   : const Icon(Icons.send),
          //               label: const Text('Envoyer'),
          //               onPressed: isLoading ? null : _submitForm,
          //               style: ElevatedButton.styleFrom(
          //                 backgroundColor:
          //                     isLoading ? Colors.grey : Colors.green,
          //                 foregroundColor: Colors.white,
          //                 shape: RoundedRectangleBorder(
          //                   borderRadius: BorderRadius.circular(8),
          //                 ),
          //               ),
          //             ),
          //         ],
          //       );
          //     },
          //     steps: [
          //       _buildStep(
          //         'Contact',
          //         _currentStep == 0,
          //         AnimatedSwitcher(
          //           duration: Duration(milliseconds: 300),
          //           child:
          //               _currentStep == 0 ? _buildContactForm() : Container(),
          //         ),
          //         _currentStep > 0,
          //       ),
          //       _buildStep(
          //         'Localisation',
          //         _currentStep == 1,
          //         AnimatedSwitcher(
          //           duration: Duration(milliseconds: 300),
          //           child: _currentStep == 1 ? _buildChoiceForm() : Container(),
          //         ),
          //         _currentStep > 1,
          //       ),
          //       _buildStep(
          //         'Mot de passe',
          //         _currentStep == 2,
          //         AnimatedSwitcher(
          //           duration: Duration(milliseconds: 300),
          //           child: _currentStep == 2 ? _buildScriptForm() : Container(),
          //         ),
          //         _currentStep > 2,
          //       ),
          //     ],
          //   ),
          // )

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
              controlsBuilder: (context, details) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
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
