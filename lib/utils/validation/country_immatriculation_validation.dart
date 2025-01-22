import 'package:flutter/material.dart';

class CountryImmatriculationValidator {
  // Map to store country info
  static const Map<String, String> countryInfo = {
    'France':
        'A French immatriculation plate is 7 characters long (2 letters, 3 digits, 2 letters).',
    'Germany':
        'A German immatriculation plate typically consists of 1-3 letters followed by 1-4 digits.',
    'Italy':
        'An Italian immatriculation plate is a 2-letter code followed by 6 digits.',
    'Madagascar':
        'A Madagascan immatriculation plate follows a format of 2 letters followed by 4 digits and 2 letters.',
  };

  // Map to store regex patterns for validation
  static Map<String, RegExp> countryValidationRegex = {
    'France': RegExp(r'^[A-Z]{2}\d{3}[A-Z]{2}$'), // French pattern
    'Germany': RegExp(r'^[A-Z]{1,3}\d{1,4}$'), // German pattern
    'Italy': RegExp(r'^[A-Z]{2}\d{6}$'), // Italian pattern
    'Madagascar': RegExp(r'^[A-Z]{2}\d{4}[A-Z]{2}$'), // Madagascan pattern
  };

  // Function to validate immatriculation number based on selected country
  static String? validateImmatriculation(
      String country, String immatriculation) {
    if (immatriculation.isEmpty) {
      return 'Please enter a valid immatriculation number.';
    }

    // Get the regex pattern for the selected country
    RegExp? regex = countryValidationRegex[country];

    // Validate the immatriculation number using the regex
    if (regex != null && !regex.hasMatch(immatriculation)) {
      return 'Invalid $country immatriculation format.';
    }

    return null; // Return null if valid
  }

  // Function to get info message based on country
  static String getCountryInfo(String country) {
    return countryInfo[country] ??
        'Select a country and enter the immatriculation number.';
  }
}
