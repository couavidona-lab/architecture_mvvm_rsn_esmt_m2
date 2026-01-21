
// DTO = Data Transfert Objet
// le DTO contient les attributs exactement tels qu'ils sont dans la base de données, il représente les données
// permet de transférer les données depuis l'api vers le model à userRepositiry

class UserDto {
  
  // Définition des attributs publiques
  final int id;
  final String  name;
  final String  username;
  final String  email;

// Définition de la méthode userDto

UserDto({

  required  this.id,
  required  this.name,
  required  this.username,
  required  this.email,

});

// Définition de la méthode factory.fromJson

factory UserDto.fromJson(Map<String, dynamic> json) { // la méthode factory, prend un Map string dynamic, json et retourne l'instance de UserDTO
  return  UserDto(
    id: json['id'] as int , // retourne l'id en tant qu'un entier
    name: json['name'] as String,  // retourne le name en tant que chaîne de caractère
    username: json['username'] as String, // retourne le username en tant que chaîne de caractère 
    email: json['email'] as String); // en tant que chaîne de caractère
}

// Définition de la méthode Tojson, cette méthode fait le contraire de ce que fromJson fait

Map<String, dynamic> toJson(UserDto userDto){ // tojson prend une variable UserDto et retourn un Ma String dynamic
  return{
'id':  userDto.id,
'name'  : userDto.name,
'username': userDto.username,
'email': userDto.email,
  };
}

}