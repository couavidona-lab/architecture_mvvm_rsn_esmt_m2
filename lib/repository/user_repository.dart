// création d'une interface, en flutter une interface est une class abstraite
// permet de récupérer la liste de sutilisateurs
import 'package:app_mvvm_rsn_esmt/models/user_model.dart';

abstract class UserRepository {

// Ses méthodes sont de types futures, car elles sont utilisés pour être envoyé vers un api externe
Future<List<UserModel>> fetchAllUsers(); // fetchAllUsers() permet de renvoyer la liste des utilisateurs 
Future<UserModel> fetchUser(int identifiant); // fetchUser prend l'identifiant et retourne une instance d'utilisateurn retourne un utilisateur
Future <UserModel> updateUser(UserModel user); // updateUser prend l'utilisateur à mettre à jour et renvoie l'utilisateur mise à jour
Future <UserModel> deleteUser(int identifiant); // deleteUser prend l'identifiant de l'utilisateur et supprime ce dernier, après elle renvoi le un message à l'administration
}