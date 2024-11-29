import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'register_screen.dart';
import '../../repositories/auth_repository.dart';

import '../../main.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false;
  String? emailError, passwordError, generalError;
  bool isLoading = false; // Ajout d'une variable isLoading
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // Ajout de SingleChildScrollView ici
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 100),
            const SizedBox(height: 20),
            const Text(
              'Connectez-vous à votre compte',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Application de gestion de garage pour voitures et motos, décrite comme une application automobile.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            _buildTextField(
              controller: emailController,
              label: 'Email',
              icon: Icons.email_outlined,
              errorText: emailError,
            ),
            const SizedBox(height: 20),
            _buildTextField(
              controller: passwordController,
              label: 'Mot de passe',
              icon: Icons.lock_outline,
              errorText: passwordError,
              isPassword: true,
            ),
            _buildErrorMessage(),
            const SizedBox(height: 10),
            _buildForgotPasswordButton(),
            const SizedBox(height: 20),
            _buildLoginButton(), // Bouton de connexion
            const SizedBox(height: 20),
            _buildSignUpLink(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    FocusNode? focusNode,
    String? errorText,
    bool isPassword = false,
  }) {
    return TextField(
      focusNode: focusNode,
      controller: controller,
      obscureText: isPassword && !isPasswordVisible,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: focusNode?.hasFocus ?? false ? Colors.blueAccent : Colors.grey,
        ),
        prefixIcon: Icon(icon, color: Colors.grey),
        errorText: errorText,
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  color: Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),
    );
  }

  Widget _buildErrorMessage() {
    if (generalError != null) {
      return Text(
        generalError!,
        style: const TextStyle(color: Colors.red),
      );
    }
    return Container(); // Rendre un espace vide si pas d'erreur
  }

  Widget _buildForgotPasswordButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          // Action pour mot de passe oublié
        },
        child: const Text('Mot de passe oublié ?'),
      ),
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        child: ElevatedButton(
          onPressed:
              isLoading ? null : _login, // Désactivation pendant le chargement
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.0,
                  ),
                )
              : const Text('Se connecter', style: TextStyle(fontSize: 16)),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            backgroundColor: Colors.blueAccent,
            foregroundColor: Colors.white,
            elevation: 5,
            shadowColor: Colors.blue.shade100,
          ),
        ),
      ),
    );
  }

  Future<void> _login() async {
    setState(() {
      isLoading = true; // Activer le chargement
    });

    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    setState(() {
      emailError = null;
      passwordError = null;
      generalError = null;
    });

    bool isValid = true;

    // Validation de l'email
    if (email.isEmpty) {
      setState(() {
        emailError = 'L\'email est requis';
      });
      isValid = false;
    } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
      setState(() {
        emailError = 'Veuillez entrer un email valide';
      });
      isValid = false;
    }

    // Validation du mot de passe
    if (password.isEmpty) {
      setState(() {
        passwordError = 'Le mot de passe est requis';
      });
      isValid = false;
    }

    if (!isValid) {
      setState(() {
        isLoading = false; // Désactiver le chargement si non valide
      });
      return;
    }

    // Si la validation est passée, effectuer la requête de connexion
    try {
      final response = await AuthRepository().login(email, password);
      print('response $response');
      if (response['status'] == 'error') {
        setState(() {
          if (response['message'] == 'Forbidden') {
            generalError =
                'Veuillez vérifier votre adresse e-mail avant de vous connecter.';
          } else {
            generalError = 'Email ou mot de passe invalide';
          }
        });
      } else {
        SharedPreferences prefs = await SharedPreferences.getInstance();

        await prefs.setString('token', response['token']);
        await prefs.setString('user', jsonEncode(response['user']));

        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    } catch (e) {
      setState(() {
        generalError = e.toString(); // Gérer les erreurs
      });
    } finally {
      setState(() {
        isLoading = false; // Désactiver le chargement une fois terminé
      });
    }
  }

  Widget _buildSignUpLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Vous n'avez pas de compte ?"),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SignUpPage(),
              ),
            );
          },
          child: const Text('S\'inscrire'),
        ),
      ],
    );
  }
}

// import 'package:flutter/material.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   _LoginPageState createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             _buildTopCurveWithLogo(),
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   const Text(
//                     'Bienvenue, connectez-vous',
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.blue,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   _buildTextField(
//                     hintText: 'Nom d’utilisateur',
//                     prefixIcon: Icons.person_outline,
//                   ),
//                   const SizedBox(height: 15),
//                   _buildTextField(
//                     hintText: 'Mot de passe',
//                     prefixIcon: Icons.lock_outline,
//                     isPassword: true,
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: [
//                           Checkbox(
//                             value: false,
//                             onChanged: (bool? value) {},
//                           ),
//                           const Text(
//                             'Se souvenir de moi',
//                             style: TextStyle(color: Colors.grey),
//                           ),
//                         ],
//                       ),
//                       GestureDetector(
//                         onTap: () {},
//                         child: const Text(
//                           'Mot de passe oublié ?',
//                           style: TextStyle(
//                             color: Colors.blue,
//                             decoration: TextDecoration.underline,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   _buildSignInButton(),
//                   const SizedBox(height: 30),
//                   _buildSignUpText(),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTopCurveWithLogo() {
//     return Container(
//       height: 200,
//       decoration: const BoxDecoration(
//         color: Colors.blue,
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(50),
//           bottomRight: Radius.circular(50),
//         ),
//       ),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const SizedBox(height: 40),
//             Image.asset(
//               'assets/images/logo.png', // Remplacez par le chemin de votre logo
//               height: 80,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField({
//     required String hintText,
//     required IconData prefixIcon,
//     bool isPassword = false,
//   }) {
//     return TextField(
//       obscureText: isPassword,
//       decoration: InputDecoration(
//         hintText: hintText,
//         filled: true,
//         fillColor: const Color(0xFFF3F4F8),
//         prefixIcon: Icon(prefixIcon, color: Colors.grey),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }

//   Widget _buildSignInButton() {
//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton(
//         onPressed: () {},
//         style: ElevatedButton.styleFrom(
//           padding: const EdgeInsets.symmetric(vertical: 15),
//           backgroundColor: Colors.blue,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//         child: const Text(
//           'SE CONNECTER',
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.white, // Texte en blanc
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSignUpText() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         const Text("Pas encore de compte ? "),
//         GestureDetector(
//           onTap: () {},
//           child: const Text(
//             'Créez-en un ici',
//             style: TextStyle(
//               color: Colors.blue,
//               decoration: TextDecoration.underline,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'dart:convert';

// import 'package:automoto/main.dart';
// import 'package:automoto/repositories/auth_repository.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final _formKey = GlobalKey<FormState>();
//   bool _rememberMe = false;
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   bool isPasswordVisible = false;
//   String? emailError, passwordError, generalError;
//   bool isLoading = false; // Ajout d'une variable isLoading
//   final FocusNode emailFocusNode = FocusNode();
//   final FocusNode passwordFocusNode = FocusNode();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const _TopCurveWithLogo(),
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     const Text(
//                       'Bienvenue, connectez-vous',
//                       style: TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.blue,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     _CustomTextField(
//                       hintText: 'Nom d’utilisateur',
//                       prefixIcon: Icons.person_outline,
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Veuillez entrer votre nom d’utilisateur';
//                         }
//                         return null;
//                       },
//                     ),
//                     const SizedBox(height: 15),
//                     _CustomTextField(
//                       hintText: 'Mot de passe',
//                       prefixIcon: Icons.lock_outline,
//                       isPassword: true,
//                       validator: (value) {
//                         if (value == null || value.length < 6) {
//                           return 'Le mot de passe doit contenir au moins 6 caractères';
//                         }
//                         return null;
//                       },
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             Checkbox(
//                               value: _rememberMe,
//                               onChanged: (bool? value) {
//                                 setState(() {
//                                   _rememberMe = value ?? false;
//                                 });
//                               },
//                             ),
//                             const Text(
//                               'Se souvenir de moi',
//                               style: TextStyle(color: Colors.grey),
//                             ),
//                           ],
//                         ),
//                         GestureDetector(
//                           onTap: () {
//                             // Ajoutez votre action ici
//                           },
//                           child: const Text(
//                             'Mot de passe oublié ?',
//                             style: TextStyle(
//                               color: Colors.blue,
//                               decoration: TextDecoration.underline,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     _SignInButton(onPressed: _handleSignIn),
//                     const SizedBox(height: 30),
//                     const _SignUpText(),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> _handleSignIn() async {
//     setState(() {
//       isLoading = true; // Activer le chargement
//     });

//     String email = emailController.text.trim();
//     String password = passwordController.text.trim();

//     setState(() {
//       emailError = null;
//       passwordError = null;
//       generalError = null;
//     });

//     bool isValid = true;

//     // Validation de l'email
//     if (email.isEmpty) {
//       setState(() {
//         emailError = 'L\'email est requis';
//       });
//       isValid = false;
//     } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email)) {
//       setState(() {
//         emailError = 'Veuillez entrer un email valide';
//       });
//       isValid = false;
//     }

//     // Validation du mot de passe
//     if (password.isEmpty) {
//       setState(() {
//         passwordError = 'Le mot de passe est requis';
//       });
//       isValid = false;
//     }

//     if (!isValid) {
//       setState(() {
//         isLoading = false; // Désactiver le chargement si non valide
//       });
//       return;
//     }

//     // Si la validation est passée, effectuer la requête de connexion
//     try {
//       final response = await AuthRepository().login(email, password);
//       print('response $response');
//       if (response['status'] == 'error') {
//         setState(() {
//           if (response['message'] == 'Forbidden') {
//             generalError =
//                 'Veuillez vérifier votre adresse e-mail avant de vous connecter.';
//           } else {
//             generalError = 'Email ou mot de passe invalide';
//           }
//         });
//       } else {
//         SharedPreferences prefs = await SharedPreferences.getInstance();

//         await prefs.setString('token', response['token']);
//         await prefs.setString('user', jsonEncode(response['user']));

//         Navigator.of(context).pushReplacement(
//           MaterialPageRoute(builder: (context) => const HomeScreen()),
//         );
//       }
//     } catch (e) {
//       setState(() {
//         generalError = e.toString(); // Gérer les erreurs
//       });
//     } finally {
//       setState(() {
//         isLoading = false; // Désactiver le chargement une fois terminé
//       });
//     }
//   }
// }

// class _TopCurveWithLogo extends StatelessWidget {
//   const _TopCurveWithLogo();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 200,
//       decoration: const BoxDecoration(
//         color: Colors.blue,
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(50),
//           bottomRight: Radius.circular(50),
//         ),
//       ),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const SizedBox(height: 40),
//             Image.asset(
//               'assets/images/logo.png',
//               height: 80,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _CustomTextField extends StatelessWidget {
//   final String hintText;
//   final IconData prefixIcon;
//   final bool isPassword;
//   final String? Function(String?)? validator;

//   const _CustomTextField({
//     required this.hintText,
//     required this.prefixIcon,
//     this.isPassword = false,
//     this.validator,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       obscureText: isPassword,
//       validator: validator,
//       decoration: InputDecoration(
//         hintText: hintText,
//         filled: true,
//         fillColor: const Color(0xFFF3F4F8),
//         prefixIcon: Icon(prefixIcon, color: Colors.grey),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }

// class _SignInButton extends StatelessWidget {
//   final VoidCallback onPressed;

//   const _SignInButton({required this.onPressed});

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           padding: const EdgeInsets.symmetric(vertical: 15),
//           backgroundColor: Colors.blue,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//         child: const Text(
//           'SE CONNECTER',
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _SignUpText extends StatelessWidget {
//   const _SignUpText();

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         const Text("Pas encore de compte ? "),
//         GestureDetector(
//           onTap: () {
//             // Ajoutez l'action pour la création d’un compte
//           },
//           child: const Text(
//             'Créez-en un ici',
//             style: TextStyle(
//               color: Colors.blue,
//               decoration: TextDecoration.underline,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
