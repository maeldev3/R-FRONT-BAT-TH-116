// filters.dart

// Fonction pour créer un Map de filtres basé sur les couleurs sélectionnées
Map<String, String> createFiltersGarages(
  List<String> selectedType_vehicule,
) {
  return {
    'type_vehicule': selectedType_vehicule.isNotEmpty
        ? '[${selectedType_vehicule.map((item) => '"$item"').join(', ')}]'
        : '[]',

    // 'vendeur': selectedVender.isNotEmpty
    //     ? '[${selectedVender.map((item) => '"$item"').join(', ')}]'
    //     : '[]',
  };
}

// Fonction utilitaire pour formater chaque valeur de kilométrage
String _formatItem(String item) {
  if (item.contains(' - ')) {
    // Si l'élément est une plage (ex : "57190 - 84147")
    return item.split(' - ').map((e) => '"$e"').join(', ');
  } else {
    // Si l'élément est une seule valeur (ex : "20000")
    return '"$item"';
  }
}
