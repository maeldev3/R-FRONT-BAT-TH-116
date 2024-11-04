String? validateYear(String? value) {
  // Custom validation for year
}

String? validateMileage(String? value) {
  // Custom validation for mileage
}

String? validateNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'Ce champ ne peut pas être vide';
  }
  return null;
}
