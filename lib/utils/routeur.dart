
// Nous avons créer une class abstrète , cette classe va contenir les différentes routes de notre application, c'est une class non instanciable

import 'package:app_mvvm_rsn_esmt/views/page_accueil.dart';
import 'package:app_mvvm_rsn_esmt/views/page_compteur.dart';
import 'package:app_mvvm_rsn_esmt/views/page_profil.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  // nous avons définit notre route initial de type stactic ici
  //nous avons utilisé le type const, car on connait la valeur finale de la variable routeInitiale
  
  static const String routeInitiale = '/page-accueil'; 

// nous avons utiliser widget final ici, car on veut instancier une page dont on ne connait pas encore la valeur finale 
 static  final Map<String,WidgetBuilder> routes={
    routeInitiale: (context) => PageAccueil(),
    '/page-profil': (context) => PageProfil(),
    '/page-compteur': (context) => PageCompteur(),
 };
}
