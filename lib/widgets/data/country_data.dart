// country_data.dart
class CountryData {
  final String code;
  final String name;
  final String flagUrl;

  CountryData({required this.code, required this.name, required this.flagUrl});
}

List<CountryData> countries = [
  CountryData(
    code: 'FR',
    name: 'France',
    flagUrl: 'https://flagcdn.com/fr.svg',
  ),
  CountryData(
    code: 'DE',
    name: 'Germany',
    flagUrl: 'https://flagcdn.com/de.svg',
  ),
  CountryData(
    code: 'IT',
    name: 'Italy',
    flagUrl: 'https://flagcdn.com/it.svg',
  ),
  CountryData(
    code: 'MG',
    name: 'Madagascar',
    flagUrl: 'https://flagcdn.com/mg.svg',
  ),
  // Add more countries here
];
