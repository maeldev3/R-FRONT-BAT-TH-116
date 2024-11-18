// import 'package:automoto/repositories/auth_repository.dart';
// import 'package:automoto/screens/auth/login_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:async';
// import 'package:shared_preferences/shared_preferences.dart';

// class VerifyCodeScreen extends StatefulWidget {
//   final String email; // Email transmis

//   const VerifyCodeScreen({Key? key, required this.email}) : super(key: key);

//   @override
//   _VerifyCodeScreenState createState() => _VerifyCodeScreenState();
// }

// class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
//   final int _timerDuration = 120; // 2 minutes en secondes
//   late Timer _timer;
//   int _remainingTime = 120;
//   final List<TextEditingController> _controllers = List.generate(
//     4,
//     (index) => TextEditingController(),
//   );
//   final AuthRepository _authRepository = AuthRepository();
//   @override
//   void initState() {
//     super.initState();
//     _startTimer();
//   }

//   @override
//   void dispose() {
//     _timer.cancel();
//     for (var controller in _controllers) {
//       controller.dispose();
//     }
//     super.dispose();
//   }

//   void _startTimer() {
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_remainingTime > 0) {
//         setState(() {
//           _remainingTime--;
//         });
//       } else {
//         timer.cancel();
//       }
//     });
//   }

//   String _formatTime(int seconds) {
//     final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
//     final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
//     return '$minutes:$remainingSeconds';
//   }

//   Future<void> _submitCode() async {
//     // Récupérer le code entré
//     String verificationCode = _controllers.map((c) => c.text).join();

//     if (verificationCode.length < 4) {
//       _showSnackbar(
//         message: "Veuillez entrer un code complet de 4 chiffres.",
//         color: Colors.red,
//       );
//       return;
//     }

//     try {
//       // Sauvegarder le code et l'email localement
//       // SharedPreferences prefs = await SharedPreferences.getInstance();
//       // await prefs.setString('email', widget.email);

//       // Envoyer le code et l'email à la base de données
//       await _sendCodeToServer(widget.email, verificationCode);
//     } catch (e) {
//       _showSnackbar(
//         message: "Erreur lors de l'envoi du code : ${e.toString()}",
//         color: Colors.red,
//       );
//     }
//   }

//   Future<void> _sendCodeToServer(String email, String code) async {
//     try {
//       // Call the verification method from the repository (verificode)
//       final response = await _authRepository.verificode(email, code);

//       // Assuming response is a map or a string with the success message
//       print('Response: $response');
//       _showSnackbar(
//         message: "Code de vérification soumis avec succès !",
//         color: Colors.green,
//       );

//       Navigator.of(context).pushReplacement(
//         MaterialPageRoute(builder: (context) => LoginPage()),
//       );

//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       await prefs.remove('step');
//       await prefs.remove('email');
//     } catch (error) {
//       // Handle any errors that occurred during the API call
//       print('Error occurred: $error');

//       // Optionally, you can show an error message to the user using a Snackbar or alert dialog
//       _showSnackbar(
//         message: 'Erreur lors de l\'envoi du code : ${error.toString()}',
//         color: Colors.red,
//       );
//     }
//   }

//   void _showSnackbar({required String message, required Color color}) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: color,
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         // leading: IconButton(
//         //   icon: const Icon(Icons.arrow_back, color: Colors.black),
//         //   onPressed: () => Navigator.of(context).pop(),
//         // ),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Vérification du Code',
//               style: TextStyle(
//                 fontSize: 32,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blue,
//               ),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               "Veuillez vérifier votre boîte de réception ou vos SMS.\nNous avons envoyé le code à ${widget.email}.",
//               style: const TextStyle(
//                 fontSize: 16,
//                 color: Colors.black54,
//               ),
//             ),
//             const SizedBox(height: 32),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: List.generate(
//                 4,
//                 (index) => SizedBox(
//                   width: 60,
//                   height: 60,
//                   child: TextField(
//                     controller: _controllers[index],
//                     keyboardType: TextInputType.number,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.blue,
//                     ),
//                     inputFormatters: [
//                       FilteringTextInputFormatter.digitsOnly,
//                       LengthLimitingTextInputFormatter(1),
//                     ],
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.blue[50],
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                         borderSide: BorderSide.none,
//                       ),
//                     ),
//                     onChanged: (value) {
//                       if (value.isNotEmpty && index < 3) {
//                         FocusScope.of(context).nextFocus();
//                       }
//                     },
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             Center(
//               child: Text(
//                 '(${_formatTime(_remainingTime)})',
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black54,
//                 ),
//               ),
//             ),
//             const Spacer(),
//             Center(
//               child: ElevatedButton(
//                 onPressed: _submitCode,
//                 child: const Text("Valider le Code"),
//               ),
//             ),
//             const SizedBox(height: 24),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:automoto/repositories/auth_repository.dart';
import 'package:automoto/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

class VerifyCodeScreen extends StatefulWidget {
  final String email; // Email transmis

  const VerifyCodeScreen({Key? key, required this.email}) : super(key: key);

  @override
  _VerifyCodeScreenState createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final int _timerDuration = 120; // 2 minutes en secondes
  late Timer _timer;
  int _remainingTime = 120;
  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final AuthRepository _authRepository = AuthRepository();

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime > 0) {
        setState(() {
          _remainingTime--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  Future<void> _submitCode() async {
    // Récupérer le code entré
    String verificationCode = _controllers.map((c) => c.text).join();

    if (verificationCode.length < 4) {
      _showSnackbar(
        message: "Veuillez entrer un code complet de 4 chiffres.",
        color: Colors.red,
      );
      return;
    }

    try {
      await _sendCodeToServer(widget.email, verificationCode);
    } catch (e) {
      _showSnackbar(
        message: "${e.toString()}",
        color: Colors.red,
      );
    }
  }

  Future<void> _sendCodeToServer(String email, String code) async {
    try {
      final response = await _authRepository.verificode(email, code);

      print('Response: $response');
      _showSnackbar(
        message: "Code de vérification soumis avec succès !",
        color: Colors.green,
      );

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => LoginPage()),
      );

      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove('step');
      await prefs.remove('email');
    } catch (error) {
      print('Error occurred: $error');
      _showSnackbar(
        message: '${error.toString()}',
        color: Colors.red,
      );
    }
  }

  void _showSnackbar({required String message, required Color color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      // ),
      body: Padding(
        // padding: const EdgeInsets.symmetric(horizontal: 24),
        padding: const EdgeInsets.only(left: 20, right: 20, top: 65),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Vérification du Code',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Veuillez vérifier votre boîte de réception ou vos SMS.\nNous avons envoyé le code à ${widget.email}.",
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                4,
                (index) => SizedBox(
                  width: 60,
                  height: 60,
                  child: TextField(
                    controller: _controllers[index],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(1),
                    ],
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.blue[50],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.blue),
                      ),
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty && index < 3) {
                        FocusScope.of(context).nextFocus();
                      }
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Center(
            //   child: Text(
            //     '(${_formatTime(_remainingTime)})',
            //     style: const TextStyle(
            //       fontSize: 18,
            //       fontWeight: FontWeight.bold,
            //       color: Colors.black54,
            //     ),
            //   ),
            // ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: _submitCode,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                ),
                child: const Text(
                  "Valider le Code",
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
