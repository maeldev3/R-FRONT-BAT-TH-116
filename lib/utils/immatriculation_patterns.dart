// Map des regex pour valider les immatriculations par pays
// final Map<String, RegExp> immatriculationPatterns = {
// 'France': RegExp(r'^[A-Z]{2}\d{3}[A-Z]{2}$'),
// 'Germany': RegExp(r'^[A-Z]{1,3}-[A-Z]{1,2}-\d{1,4}$'),
// 'Italy': RegExp(r'^[A-Z]{2}\d{6}$'),
// 'Madagascar': RegExp(r'^[A-Z]{2}\d{4}[A-Z]{2}$'),
// 'Espagne': RegExp(r'^\d{4}[A-Z]{3}$'),
// 'Royaume-Uni': RegExp(r'^[A-Z]{2}\d{2}[A-Z]{3}$'),
// 'Belgique': RegExp(r'^[A-Z]{1,3}-\d{3}$'),
// 'Suisse': RegExp(r'^[A-Z]{2}-\d{1,6}$'),
// 'Portugal': RegExp(r'^[A-Z]{2}-\d{2}-[A-Z]{2}$'),
// 'Pays-Bas': RegExp(r'^[A-Z]{2}-\d{3}-[A-Z]{1}$'),
// 'États-Unis': RegExp(r'^[A-Z0-9]{1,7}$'),
// };

final Map<String, String> immatriculationPatterns = {
  'France': r'^[A-Z]{2}-\d{3}-[A-Z]{2}$', // Exemple : AB-123-CD
  'Germany': r'^[A-Z]{1,3}-[A-Z]{1,2}-\d{1,4}$', // Exemple : B-MA-1234
  'Italy': r'^[A-Z]{2}\d{6}$', // Exemple : AA123456
  'Madagascar': r'^[A-Z]{2}\d{4}[A-Z]{2}$', // Exemple : AB1234CD
  'USA': r'^[A-Z0-9]{1,7}$', // Exemple : ABC1234
  'Espagne': r'^\d{4}-[A-Z]{3}$', // Exemple : 1234-ABC
  'Belgique': r'^[1-9]-[A-Z]{3}-\d{3}$', // Exemple : 1-ABC-123
  'Suisse': r'^[A-Z]{2} \d{1,6}$', // Exemple : GE 123456
  'Portugal': r'^\d{2}-\d{2}-[A-Z]{2}$', // Exemple : 12-34-AA
  'Pays-Bas': r'^[A-Z]{2}-\d{3}-[A-Z]{1}$', // Exemple : AB-123-C
  'Royaume-Uni': r'^[A-Z]{2}\d{2}\s[A-Z]{3}$', // Exemple : AB12 XYZ
};
