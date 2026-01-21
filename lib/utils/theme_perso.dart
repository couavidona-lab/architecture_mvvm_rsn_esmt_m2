

import 'package:flutter/material.dart';

abstract class ThemePerso {
  
// Pour le thème clair

static  final ThemeData modeClair=ThemeData(
     
     // colorScheme, permet de générer une palette de couleur ) partir d'une couleur de base

    colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 249, 253, 4),
                                      
                    brightness: Brightness.light,  //  brightness permet de définir la luminosité des écritures 

    ),   
      
    useMaterial3: true, // permet à flutter d'utiliser sa dernières versions de couleurs

    // Définition des couleurs de la partie AppBar

    appBarTheme: AppBarTheme(
      backgroundColor: const Color.fromARGB(255, 249, 253, 4),     // backgroundColor, permet de définir la couleur de l'arrière plan du widget AppBar
      foregroundColor: Colors.white,                               // permet de définir la couleur de l'écriture
      centerTitle: true,                        // centerTittle permet de centrer le titre
    
    )



  );
  
  // Pour le thème sombre
 
  static final  ThemeData modeSombre=ThemeData(

colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 158, 124, 2),
                                       brightness: Brightness.dark,),
    
useMaterial3: true,

// Définition des thèmes du widget AppBar si le thème est sombre

appBarTheme:  AppBarTheme(
  backgroundColor: const Color.fromARGB(255, 158, 124, 2),
  foregroundColor: Colors.black,
) 

  );
}