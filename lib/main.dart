import 'package:app_mvvm_rsn_esmt/app_state.dart';
import 'package:app_mvvm_rsn_esmt/utils/routeur.dart';
import 'package:app_mvvm_rsn_esmt/utils/theme_perso.dart';
import 'package:app_mvvm_rsn_esmt/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';


void main() {  // void main est la fonction qui permet  de lancer notre appli
  AppState appState=AppState();
  runApp(ChangeNotifierProvider(  // la fonction changeNotifierProvider permet d'encapsuler notre application
    //create: (context) => AppState(),
    create: (context) => appState,
    child: MonApplication(),
  ),
  );  // runApp() permet de lancer l'application
}

//Nous avon créer une classe stateless

class MonApplication extends StatelessWidget {
  const MonApplication({super.key}); // lorqu'on crée la classe, le constructeur est créer de façon autaumatique

  @override        // @override montre que le widget build hérite de la classe mère stateless
  Widget build(BuildContext context) { // build permet de créer un widget
    
    debugPrint("Construction de l'application" );
    
    context.watch<AppState>(); //  permet de faire un rebuild à notre page, c'est à dire que cette fonction permet de connecter le build à notre class AppState, emlle abonne MonApplication à AppState
    
    return MaterialApp(
     
     debugShowCheckedModeBanner: false, // permet de supprimer la banière qui s'affiche lorsqu'on lance l'application
     
     // Nous avons définit une route inititiale

     initialRoute: Routeur.routeInitiale,  // Nous accédons à la variable  routeInitiale via la classe Router car c'ets une variable static
     
     // Définition de toutes les routes

     routes: Routeur.routes, // la variable routes est aussi une variable static car on y accède via la classe abstraite Routeur
    
    // Dans le cas où une route n'est pas reconnu, la fonction onUnKnownRoute, est utilisé pour redirigé vers une page donnée
    // Dans notre cas, lorsqu'une route n'est pas reconnu, on instancie la page d'accueil

  onUnknownRoute: (settings) => MaterialPageRoute(builder: (context) => PageAccueil()) ,


  // Paramètrage des langues
  // la variable locale permet de définir la langue locale de notre application, 
 // 'fr' veut dire que la langue ets le français, et 'FR' indique qu'il s'agit du français de la France
  
  locale: Locale('fr','FR'), 

 // la variable supportedLocales est une liste qui contient les différentes langues que notre appli peut supporter
  supportedLocales: [ Locale('fr','FR'),  Locale('en','US'), ],

 //  LocalizationsDelegates est une propriété qui s'occupe de la gestion des langues

  localizationsDelegates: [
   GlobalWidgetsLocalizations.delegate, // est utilisé pour indiquer à flutter s'il doit lire de la gauche vers la droite ou de la droite vers la gauche, ça gère en réalité l'orientation
   GlobalMaterialLocalizations.delegate, // est utilisé pour les applications android
   GlobalCupertinoLocalizations.delegate, // est utilisé pour les applications ios
],

// Définition des thèmes
//Définition du thème clair , 
//ThemePerso est une classe abstraite, non insctanciable qui va nous permettre de centraliser nos thèmes 

theme: ThemePerso.modeClair, // modeClair est une variable static  

//Définition du thème sombre

darkTheme: ThemePerso.modeSombre,   // permet d'adapter le theme en fonction du theme du téléphone de l'utilisateur  // modeSombre est une variable static

// La sélection du thème

// Cette fonction permet de choisir le thème en fonction de la valeur de themechoisi
//lorsque themechoisi serait =0, le theme choisi sera le mode system, sinon le theme sera pris en fonction du mode de l'application
themeMode: AppState().themechoisi?? ThemeMode.system, 

);
  }

}

