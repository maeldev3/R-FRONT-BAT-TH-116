// filters.dart

// Fonction pour créer un Map de filtres basé sur les couleurs sélectionnées
Map<String, String> createFilters(
  List<String> selectedExteriorColors,
  List<String> selectedInteriorColors,
  List<String> selectedGarniture,
  List<String> selectedEmissionc02,
  List<String> selectedCritairs,
  List<String> selectedType_vehicule,
  List<String> selectedBoitedeVitesse,
  List<String> selectedtypecarburant,
  List<String> selectedAnnee,
  List<String> selectedKilometrage,
  List<String> selectedNombreDePorte,
  List<String> selectedNombreDePlace,
  List<String> selectedPuissanceDin,
  List<String> selectedPuissanceFiscal,
  List<String> selectedEtatVehicule,
  List<String> selectedVender,
  List<String> selectedBrand,
  List<String> selectedModel,
) {
  return {
    'marque': selectedBrand.isNotEmpty
        ? '[${selectedBrand.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'couleur_exterieur': selectedExteriorColors.isNotEmpty
        ? '[${selectedExteriorColors.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'couleur_interieur': selectedInteriorColors.isNotEmpty
        ? '[${selectedInteriorColors.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'sellerie': selectedGarniture.isNotEmpty
        ? '[${selectedGarniture.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'emission_c02': selectedEmissionc02.isNotEmpty
        ? '[${selectedEmissionc02.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'crit_air': selectedCritairs.isNotEmpty
        ? '[${selectedCritairs.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'type_vehicule': selectedType_vehicule.isNotEmpty
        ? '[${selectedType_vehicule.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'boite_de_vitesse': selectedBoitedeVitesse.isNotEmpty
        ? '[${selectedBoitedeVitesse.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'type_carburant': selectedtypecarburant.isNotEmpty
        ? '[${selectedtypecarburant.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'annee': selectedAnnee.isNotEmpty
        ? '[${selectedAnnee.map((item) => '"$item"').join(', ')}]'
        : '[]',
    'kilometrage': selectedKilometrage.isNotEmpty
        ? '[${selectedKilometrage.map((item) => _formatItem(item)).join(', ')}]'
        : '[]',
    'nombre_de_porte': selectedNombreDePorte.isNotEmpty
        ? '[${selectedNombreDePorte.map((item) => _formatItem(item)).join(', ')}]'
        : '[]',
    'nombre_de_place': selectedNombreDePlace.isNotEmpty
        ? '[${selectedNombreDePlace.map((item) => _formatItem(item)).join(', ')}]'
        : '[]',
    'puissance': selectedPuissanceDin.isNotEmpty
        ? '[${selectedPuissanceDin.map((item) => _formatItem(item)).join(', ')}]'
        : '[]',
    'puissance_fiscale': selectedPuissanceFiscal.isNotEmpty
        ? '[${selectedPuissanceFiscal.map((item) => _formatItem(item)).join(', ')}]'
        : '[]',

    'etat_vehicule': selectedEtatVehicule.isNotEmpty
        ? '[${selectedEtatVehicule.map((item) => '"$item"').join(', ')}]'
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
