
class UserModel { // nous avons défini la classe Usermodel

final int _identifiant;  // définition de l'attribut privé identifiant
String  _prenomNom; //  // définition de l'attribut privé prenomNom
String _nomUtilisateur; // définition de l'attribut privé nomutilisateur
String  _emailUtilisateur; // définition de l'attribut privé email

// Définition du constructeur nommé UserMode

UserModel({  

// déclaration des attributs
required int identifiant, 
required   String   prenomNom, 
required    String  nomUtilisateur,
required    String  emailUtilisateur,

}) : _identifiant=identifiant ,  // affectation des varianles
    _prenomNom=prenomNom,
    _nomUtilisateur=nomUtilisateur,
    _emailUtilisateur=emailUtilisateur {
        // rèle de métier

    _validationIdentifiant(_identifiant);  //  cette méthode permet de valider l'identifiant
    _validationPrenomNom(_prenomNom);           // cette méthode permet de valider prenomNom
    _validationNomUtilisateur(_nomUtilisateur);  //cette méthode permet de valider nom utilisateur
    _validationEmailUtilisateur(_emailUtilisateur); //cette méthode permet de valider emailUtilisateur
    }

    // Règles métier privées

   void _validationIdentifiant(int identifiant) {
        if (identifiant < 0) {  // nous avons posé une condition sur l'attribut identifiant
            throw Exception(" Identifiant ne peux pas être inférieur à zéro"); // la fonction throw permet de levé une exception lorsque l'identifiant est inférieur à zéro
        }
    }

  void   _validationPrenomNom(String prenomNom) {
        if(prenomNom.trim().isEmpty)  // la fonction trim() permet de supprimer les espaces au débiut et à la fin, isEmpty() est une fonction qui permet de vérifier si l'attribut est vide
         {
            throw Exception(" Le prénom et le nom ne doivent pas être vide");

        }
}

  void   _validationNomUtilisateur(String nomUtilisateur){
            if(nomUtilisateur.trim().contains(' ')){  // si le nom d'utilisateur contient de l'espace
                throw Exception(" Le nom d'utilisateur ne doit pas contenir de l'espace"); // la fonction throw lève une exception ici, lorsque le nom d'utilisateur contient une espace
            }
    }

  void  _validationEmailUtilisateur(String emailUtilisateur){

    if(!emailUtilisateur.trim().contains("@")){ 
        throw   Exception(" L'adresse mail de l'utilisateur doit contenir @"); // la fonction throw lève une exception, si l'email ne contient pas @
    }
    }
    
    //  Définition des getters 
    int get identifiant => _identifiant;
    String get prenomNom => _prenomNom;
    String  get nomUtilisateur => _nomUtilisateur;
    String get emailUtilisateur => _emailUtilisateur; 

    // Définition des méthodes métiers

    void changerPrenomNom (String nouveauPrenomNom) { // la méthode changerPrenomNom prend en entrée nouveauPrenomNom
        _validationPrenomNom(nouveauPrenomNom); // lorsque l'utilisateur entre un nouveau prenonNom, cette nouvelle valeur est valider dans la fonction _validationPrenomNom
        _prenomNom=nouveauPrenomNom;  // lorsque l'étape de validation est validé, on passe la nouvelle valeur dans l'attribut prenomNom
    
 }

 void changerNomUtilisateur(String nouveaunomUtilisateur){
    _validationNomUtilisateur(nouveaunomUtilisateur);
    _nomUtilisateur=nouveaunomUtilisateur;
 }

 void changerEmailUtilisateur(String nouveauemailUtilisateur){
    _validationEmailUtilisateur(nouveauemailUtilisateur);
    _emailUtilisateur=nouveauemailUtilisateur;
 }

 
}