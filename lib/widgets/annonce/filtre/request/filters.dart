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
    List<String> selectedAnnee) {
  return {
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
  };
}
