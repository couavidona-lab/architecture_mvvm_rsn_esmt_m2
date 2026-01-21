// ce fichier sert à gérer les états, sans utilisation de provider,indique si les données sont en cours de téléchargement

import 'package:app_mvvm_rsn_esmt/models/user_model.dart';
import 'package:app_mvvm_rsn_esmt/repository/user_repository.dart';

class UserViewModel {
  final UserRepository  repository; // polymorphisme, déclaration de la variable repository

  // définition du constructeur
  UserViewModel(this.repository);

  // Déclaration des variables d'état qui gère l'afffichage

  List<UserModel>  utilisateurs  =[]; // Délcaration de la variable qui va permettre de renvoyer tout les utilisateurs

// la variable qui gère les erreurs
String  ? erreur ; // cette variable peutprendre la valeur 0, lorsque sa valeur est 0 il n'y a pas d'erreur, dans le cas contraire il y a d'erreur

bool isLoading= false; // permet d'indiquer le chargement

// fonction qui permet de charger les utilisateurs

Future <void> chargementUtilisateurs()  async {
  erreur  = null; // initialisation de erreur à lull
  isLoading=true; // on met cette variable à true pour dire que le chargemnet à commencer

  try {   // ce try cahe permet de capturer les erreurs
    
 utilisateurs= await repository.fetchAllUsers(); //permet de récupérer la liste des utilisateurs 


  } catch (e) {

      erreur=e.toString(); // affectation de l'erreur dans la vaiable erreur
      isLoading=false; // isloading est mis à false si une erreur survient
  } finally{
    isLoading=false; // permet de mettre à la fin isloading à false quelquesoit l'erreur pour éviter un chargeur qui est bloqué 
  }

}
}