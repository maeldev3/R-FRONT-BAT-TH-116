import 'package:flutter/material.dart';

class CodeCouleur {
  static ThemeData lightTheme = ThemeData(
    primaryColor: const Color.fromARGB(
        255, 255, 0, 0), // Vibrant orange for automotive look
    hintColor: Colors.orangeAccent,
    textTheme: TextTheme(
      displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontSize: 16),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor:
          const Color.fromARGB(255, 255, 87, 34), // Button background color
      textTheme: ButtonTextTheme.primary,
    ),
    iconTheme: IconThemeData(
      color: const Color.fromARGB(255, 255, 11, 7), // Accent color for icons
    ),
    appBarTheme: AppBarTheme(
      backgroundColor:
          const Color.fromARGB(255, 255, 87, 34), // App bar background color
    ),
    colorScheme: ColorScheme.light(
      primary: const Color.fromARGB(
          255, 255, 87, 34), // Primary color for light theme
      onPrimary: Colors.white, // Text/icons on primary color
      secondary: Colors.orangeAccent, // Accent color for secondary elements
      onSecondary: Colors.black,
      background: Colors.white, // Background color for light theme
      onBackground: Colors.black87, // Text color for background
      surface: Colors.white, // Surface color for card-like widgets
      onSurface: Colors.black, // Text color for surface widgets
      error: Colors.red, // Error color
      onError: Colors.white, // Text color for error
    ).copyWith(background: Colors.white),
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: Colors.black, // Dark background for sleek look
    hintColor: Colors.orangeAccent,
    textTheme: TextTheme(
      displayLarge: TextStyle(
          fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.white70),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: Colors.orange, // Button background color
      textTheme: ButtonTextTheme.primary,
    ),
    iconTheme: IconThemeData(
      color: Colors.orangeAccent, // Accent color for icons
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.black, // App bar background color
    ),
    colorScheme: ColorScheme.dark(
      primary: Colors.black, // Primary color for dark theme
      onPrimary: Colors.white, // Text/icons on primary color
      secondary: Colors.orangeAccent, // Accent color for secondary elements
      onSecondary: Colors.white,
      background: Colors.black, // Background color for dark theme
      onBackground: Colors.white70, // Text color for background
      surface: Colors.grey[900]!, // Dark surface color
      onSurface: Colors.white, // Text color for surface widgets
      error: Colors.red, // Error color
      onError: Colors.white, // Text color for error
    ).copyWith(background: Colors.black),
  );
}
