import 'package:automoto/models/filter_item.dart';
import 'package:automoto/widgets/annonce/filtre/request/filter_state.dart';

class FilterSwtich {
  final FilterState filterState;

  FilterSwtich(this.filterState);

  // Fonction pour obtenir la liste cible en fonction du type
  List<String> getTargetList(String type) {
    switch (type) {
      case 'couleur_exterieur':
        return filterState.selectedExteriorColors;
      case 'interieur':
        return filterState.selectedInteriorColors;
      case 'garniture':
        return filterState.selectedGarniture;
      case 'emission_co2':
        return filterState.selectedEmissionc02;
      case 'crit_air':
        return filterState.selectedCritairs;
      case 'type_de_vehicule':
        return filterState.selectedType_vehicule;

      case 'boite_de_vitesse':
        return filterState.selectedBoitedeVitesse;

      case 'type_carburant':
        return filterState.selectedtypecarburant;

      case 'annee':
        return filterState.selectedAnnee;
      case 'kilometrage':
        return filterState.selectedKilometrage;
      case 'nombre_de_porte':
        return filterState.selectedNombreDePorte;

      case 'nombre_de_place':
        return filterState.selectedNombreDePlace;
      case 'puissance_din':
        return filterState.selectedPuissanceDin;
      case 'puissance_fiscale':
        return filterState.selectedPuissanceFiscal;
      case 'etat_vehicule':
        return filterState.selectedEtatVehicule;

      case 'vendeur':
        return filterState.selectedVender;
      case 'brand_id':
        return filterState.brandId;
      case 'model_id':
        return filterState.modelId;

      // case 'garanties':
      //   return filterState.selectedGaranties;

      default:
        throw ArgumentError('Type inconnu: $type');
    }
  }

  // Fonction pour ajouter un préfixe en fonction du type
  String getItemWithPrefix(String item, String type) {
    switch (type) {
      case 'couleur_exterieur':
        return 'La couleur de l\'extérieur: $item';
      case 'interieur':
        return 'La couleur de Intérieur: $item';
      case 'garniture':
        return 'Sellerie : $item';
      case 'emission_co2':
        return 'Classe d\'émission: $item';
      case 'crit_air':
        return 'Critairs : $item';
      case 'type_de_vehicule':
        return 'Type de vehicule : $item';
      case 'boite_de_vitesse':
        return 'Type boite : $item';
      case 'type_carburant':
        return 'Type de carburant : $item';
      case 'annee':
        return 'de : $item';
      case 'kilometrage':
        return ' à: $item';
      case 'nombre_de_porte':
        return ' Nombre de porte: $item';
      case 'nombre_de_place':
        return 'Nombre de place : $item';
      case 'puissance_din':
        return '  $item (KH)';
      case 'puissance_fiscale':
        return ' $item (CH)';
      case 'etat_vehicule':
        return 'Etat vehicule : $item';
      case 'vendeur':
        return 'type de vender : $item';
      case 'brand_id':
        return 'Marque : $item';
      case 'model_id':
        return 'Model : $item';

      case 'garanties':
        return 'garanties';

      default:
        return item;
    }
  }

  // Fonction générique pour gérer l'ajout/retrait de l'item
  void updateFilterList(
      String item, List<String> targetList, FilterItem filterItem) {
    if (targetList.contains(item)) {
      targetList.remove(item);
      filterState.items
          .removeWhere((fi) => fi.key == filterItem.key); // Comparer par 'key'
    } else {
      targetList.add(item);
      filterState.items.add(filterItem);
    }
  }
}



  // void _addTabToItems(String item, String type) {
  //   setState(() {
  //     String prefixedColor = (type == 'exterieur')
  //         ? "La couleur de l'extérieur : $item"
  //         : "La couleur de l'intérieur : $item";

  //     if (type == 'exterieur') {
  //       // Gestion des couleurs extérieures
  //       if (filterState.selectedExteriorColors.contains(item)) {
  //         // Si la couleur est déjà sélectionnée, on la retire
  //         filterState.selectedExteriorColors.remove(item);
  //         filterState.items.remove(item);
  //         // Si la couleur sélectionnée est celle actuellement active, on la réinitialise
  //         filterState.selectedColor = (filterState.selectedColor == item)
  //             ? null
  //             : filterState.selectedColor;
  //       } else {
  //         // Sinon, on l'ajoute à la sélection
  //         filterState.selectedExteriorColors.add(item);
  //         filterState.items.add(item);
  //         // On met à jour la couleur sélectionnée
  //         filterState.selectedColor = item;
  //       }
  //       _fetchAnnonces(); // Actualise les annonces après modification
  //     } else if (type == 'interieur') {
  //       // Gestion des couleurs intérieures
  //       if (filterState.selectedInteriorColors.contains(item)) {
  //         // Si la couleur est déjà sélectionnée, on la retire
  //         filterState.selectedInteriorColors.remove(item);
  //         filterState.items.remove(item);
  //         // Si la couleur sélectionnée est celle actuellement active, on la réinitialise
  //         filterState.selectedColor = (filterState.selectedColor == item)
  //             ? null
  //             : filterState.selectedColor;
  //       } else {
  //         // Sinon, on l'ajoute à la sélection
  //         filterState.selectedInteriorColors.add(item);
  //         filterState.items.add(item);
  //         // On met à jour la couleur sélectionnée
  //         filterState.selectedColor = item;
  //       }
  //       _fetchAnnonces(); // Actualise les annonces après modification
  //     } else if (type == 'garniture') {
  //       // Gestion des couleurs intérieures
  //       if (filterState.selectedGarniture.contains(item)) {
  //         // Si la couleur est déjà sélectionnée, on la retire
  //         filterState.selectedGarniture.remove(item);
  //         filterState.items.remove(item);
  //         // Si la couleur sélectionnée est celle actuellement active, on la réinitialise
  //         // _selectedColor = (_selectedColor == item) ? null : _selectedColor;
  //       } else {
  //         // Sinon, on l'ajoute à la sélection
  //         filterState.selectedGarniture.add(item);
  //         filterState.items.add(item);
  //         // On met à jour la couleur sélectionnée
  //         // _selectedColor = item;
  //       }
  //       _fetchAnnonces(); // Actualise les annonces après modification
  //     } else if (type == 'emission_co2') {
  //       print('emission 02 $item');
  //       // Gestion des couleurs intérieures
  //       if (filterState.selectedEmissionc02.contains(item)) {
  //         filterState.selectedEmissionc02.remove(item);
  //         filterState.items.remove(item);
  //         // Si la couleur sélectionnée est celle actuellement active, on la réinitialise
  //         // _selectedColor = (_selectedColor == item) ? null : _selectedColor;
  //       } else {
  //         // Sinon, on l'ajoute à la sélection
  //         filterState.selectedEmissionc02.add(item);
  //         filterState.items.add(item);
  //         // On met à jour la couleur sélectionnée
  //         // _selectedColor = item;
  //       }
  //       _fetchAnnonces(); // Actualise les annonces après modification
  //     }
  //   });

  //   _scrollToEnd(); // Optionnel pour faire défiler la vue vers la fin
  // }