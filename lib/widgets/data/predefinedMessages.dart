import 'package:flutter/material.dart';

final List<Map<String, dynamic>> predefinedMessages = [
  {
    "category": "Stationnement",
    "title": "Stationnement gênant",
    "message":
        "Bonjour, votre véhicule (plaque [XXX]) gêne l'accès à ma sortie/mon garage. Pourriez-vous, s'il vous plaît, le déplacer ? Merci.",
    "icon": Icons.directions_car,
    "iconColor": Colors.red,
  },
  {
    "category": "Stationnement",
    "title": "Stationnement sur une place réservée",
    "message":
        "Bonjour, votre véhicule est stationné sur une place réservée (PMR, livraison, etc.). Merci de bien vouloir le déplacer rapidement.",
    "icon": Icons.local_parking,
    "iconColor": Colors.orange,
  },
  {
    "category": "Stationnement",
    "title": "Stationnement incorrect",
    "message":
        "Bonjour, votre véhicule semble stationné sur deux places ou dépasse des limites de la zone de stationnement. Merci de vérifier.",
    "icon": Icons.local_parking,
    "iconColor": Colors.orange,
  },
  {
    "category": "Sécurité",
    "title": "Lumière laissée allumée",
    "message":
        "Bonjour, les lumières de votre véhicule (plaque [XXX]) sont restées allumées. Cela pourrait décharger la batterie. Merci de vérifier.",
    "icon": Icons.lightbulb,
    "iconColor": Colors.yellow,
  },
  {
    "category": "Sécurité",
    "title": "Fenêtres ouvertes ou véhicule non sécurisé",
    "message":
        "Bonjour, il semble que les fenêtres de votre véhicule soient ouvertes ou que votre porte ne soit pas verrouillée. Merci de vérifier pour éviter tout risque.",
    "icon": Icons.security,
    "iconColor": Colors.blue,
  },
  {
    "category": "Urgence",
    "title": "Problème mécanique visible",
    "message":
        "Bonjour, il semble que votre véhicule ait un problème visible (ex. : pneu crevé, fuite). Merci de vérifier rapidement pour votre sécurité.",
    "icon": Icons.warning,
    "iconColor": Colors.red,
  },
  {
    "category": "Urgence",
    "title": "Vandalisme ou dommage",
    "message":
        "Bonjour, votre véhicule semble avoir subi un dommage (ex. : rayure, impact). Je souhaitais vous en informer pour que vous puissiez agir.",
    "icon": Icons.broken_image,
    "iconColor": Colors.purple,
  },
  {
    "category": "Vente ou demande d'information",
    "title": "Demande concernant un véhicule en vente",
    "message":
        "Bonjour, je suis intéressé par votre véhicule en vente (plaque [XXX]). Pourriez-vous m'envoyer plus d'informations ou fixer un rendez-vous ?",
    "icon": Icons.shopping_cart,
    "iconColor": Colors.green,
  },
  {
    "category": "Vente ou demande d'information",
    "title": "Proposition d'achat ou de service",
    "message":
        "Bonjour, je propose un service qui pourrait être utile pour votre véhicule. Seriez-vous intéressé(e) par un contrôle ou une réparation ? Contactez-moi pour plus de détails.",
    "icon": Icons.autorenew,
    "iconColor": Colors.blue,
  },
  {
    "category": "Courtoisie et bienveillance",
    "title": "Remerciement ou aide",
    "message":
        "Bonjour, merci d’avoir déplacé votre véhicule si rapidement. Bonne journée à vous !",
    "icon": Icons.thumb_up,
    "iconColor": Colors.green,
  },
  {
    "category": "Courtoisie et bienveillance",
    "title": "Signalement d’un objet oublié",
    "message":
        "Bonjour, il semble qu’un objet (ex. : sac, portable) soit visible dans votre véhicule. Je souhaitais vous en informer pour éviter tout risque.",
    "icon": Icons.warning_amber_rounded,
    "iconColor": Colors.amber,
  },
  {
    "category": "Transactions et vérifications",
    "title": "Contact pour un rendez-vous de contrôle",
    "message":
        "Bonjour, nous avons programmé un contrôle technique pour votre véhicule. Merci de confirmer votre disponibilité à la date prévue.",
    "icon": Icons.calendar_today,
    "iconColor": Colors.blue,
  },
  {
    "category": "Transactions et vérifications",
    "title": "Demande de confirmation d’identité",
    "message":
        "Bonjour, pour des raisons de sécurité, merci de confirmer que vous êtes bien le propriétaire du véhicule immatriculé [XXX].",
    "icon": Icons.person,
    "iconColor": Colors.grey,
  },
];
