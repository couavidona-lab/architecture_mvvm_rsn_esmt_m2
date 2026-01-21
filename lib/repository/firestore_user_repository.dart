
import 'package:app_mvvm_rsn_esmt/models/user_model.dart';
import 'package:app_mvvm_rsn_esmt/repository/user_repository.dart';

class FirestoreUserRepository implements  UserRepository{  // cette cmasse implémente la classe UserRepository
  @override
  Future<UserModel> deleteUser(int identifiant) {

    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() {
   
    // Récupération des données depuis fireStore
    throw UnimplementedError();
  }

  @override
  Future<UserModel> fetchUser(int identifiant) {
  
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {

    throw UnimplementedError();
  }
}