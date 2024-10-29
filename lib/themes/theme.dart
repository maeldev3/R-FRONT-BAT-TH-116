import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primaryColor: Colors.orange,
    hintColor: Colors.orangeAccent,
    textTheme: TextTheme(
      displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontSize: 16),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: Colors.orange, // Background color for buttons
      textTheme: ButtonTextTheme.primary, // Text color for buttons
    ),
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: Colors.grey[800],
    hintColor: Colors.orangeAccent,
    textTheme: TextTheme(
      displayLarge: TextStyle(
          fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.white),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: Colors.orange, // Background color for buttons
      textTheme: ButtonTextTheme.primary, // Text color for buttons
    ),
  );
}
