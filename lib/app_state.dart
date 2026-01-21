// c'est ici qu'on a définit les paramètres globaux,

import 'package:flutter/material.dart';

// Nous avons créer la classe AppState , elle hérite de la classe ChangeNotifier, qui est une classe qui va permettre de notifier les widgets
class AppState extends ChangeNotifier{

  // Nous avons créer une méthode de type statique qui est _singleton, elle va récupérer l'instance AppState._internal
  static final AppState _singleton= AppState._internal();  //

// Création du constructeur AppState._internal(), permet de construire des instances en internes

AppState._internal();

factory   AppState() => _singleton;  // la fonction factory permet de retourner l'instance singleton

// Définition des variables globales à l' application
ThemeMode ? themechoisi; // theme choisi est nullrcar il y a un oint d'interrogation au niveau de thememode

bool estConnect=false; // c'est fonction permet de connaître le nombre d'utilisateur connecté à une page, ou bien l'utilisateur  qui s'est authentifié 

// méthodes qui permet de notifier touts les  widgets abonnés à notre instance

void  update ( VoidCallback callback ) {   // la méthode update prend en entrée la fonction voidCallback
    callback();    // la fonction callback est appellée ici
    notifyListeners(); // est de la classe ChangeNotify et permet de rebuilder toutes les pages
}
} 