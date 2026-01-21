
import 'package:app_mvvm_rsn_esmt/app_state.dart';
import 'package:app_mvvm_rsn_esmt/repository/api_user_repository.dart';
import 'package:app_mvvm_rsn_esmt/view_models/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {

//déclaration de la variable privé  _uvm

late  UserViewModel _uvm; 

// déclaration de la méthode initstate, qui est lancé une seule fois au chargement de notre application

@override
  void initState() {
    
    super.initState();

    _uvm=UserViewModel(ApiUserRepository());// permet de faire l'instanciation
    
    _recuperUsers();
    
  }

// défition d'une méthode assynchrone

Future<void> _recuperUsers  ()  async {

  setState(() {}); // déclaration de setstate au début, permet de faire un rebuild
  await _uvm.chargementUtilisateurs();   // charger les utilisateurs
  setState(() {}); // déclaration de setstate à la fin

}
  @override
  Widget build(BuildContext context) {
    return Scaffold(  // le widget scaffold permet de définir une application

// Définition des différents paramètres de AppBar
appBar: AppBar(
  title: Text('Accueil'),
  actions: [
    
    // pour le mode clair
    IconButton(onPressed: (){      // IconButon est une fonction qui permet de créer une icon cliquable
    debugPrint('Passe en mode clair');

    AppState().themechoisi= ThemeMode.light; // permet de modifier la variable dans appstate
   
    AppState().update((){});  // permet de rebuilder toutes les pages
    }, icon: Icon(Icons.light_mode)), // définition de  l'icon pour le mode clair 

  
  // pour le mode sombre

  IconButton(onPressed: (){
    debugPrint('Passer en mode sombre');

    AppState().themechoisi=ThemeMode.dark; // permet de modifier la variable dans Appstate
    AppState().update((){});  // permet d'appeler NotifierListener, et permet de rebuilder
}, icon: Icon(Icons.dark_mode)) // définition de l'icon pour le mode sombre
  ],


),

// Nous avons définit le widget body qui permet de définir le corp de l'appli,  nous avons le widget column qui est son enfant, 
body: Center(
  child: _buildbody(context), // création de la méthode build body
),
    );  
  
  
  
  }
    Widget _buildbody(BuildContext  context  ){

    // Chargement en cours, on affiche le chargeur

    if(_uvm.isLoading){   // si le chargement est vrai, 
      return  CircularProgressIndicator();  // la fonction renvoie l'indicateur
    }

  // 2- si erreur

  if(_uvm.erreur  !=null){    // la condition si erreur est nulle
    return  Text("Une erreur  est  survenue: ${_uvm.erreur!}",        // le point d"exclamation signal a date que l'erreur est forcément dufférent de null
        style: TextStyle(color: Theme.of(context).colorScheme.error),
    
); 

  }

  //3- Si liste est vide
if(_uvm.utilisateurs.isEmpty){
    return  Text("Aucun Utilisateur trouvé");
  }

//4- Pas besoin d'un if car à ce niveau la variable utilisateur contient obligatoirement des utilisateurs,
//donc on retourne la liste view

return  ListView.separated(
  itemBuilder: (context,  index) {
    // Récupération de l'utilisateur en cours
    final user = _uvm.utilisateurs[index];
    return  ListTile(
      title: Text(user.prenomNom),
      subtitle: Text(user.emailUtilisateur),
      leading: CircleAvatar( // per;et de cr2er une image
        radius: 40,
        backgroundImage: NetworkImage("https://i.pravatar.cc/160?img=${user.identifiant};"),
      ),
    );
  },

  separatorBuilder: (context, index) => Divider(height: 3),
  itemCount: _uvm.utilisateurs.length,
);
  }

}