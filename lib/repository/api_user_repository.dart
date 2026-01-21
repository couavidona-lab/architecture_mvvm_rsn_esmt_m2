

import 'dart:convert';

import 'package:app_mvvm_rsn_esmt/dto/user_dto.dart';
import 'package:app_mvvm_rsn_esmt/models/user_model.dart';
import 'package:app_mvvm_rsn_esmt/repository/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiUserRepository implements  UserRepository{

  static  const String _baseUrl= 'https://jsonplaceholder.typicode.com/';
  @override
  Future<UserModel> deleteUser(int identifiant) {

    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async {
  
  List<UserModel> users=[]; // nous avons déclaré une vraiable vide de type UserMode
    try {
      final response= await http.get(Uri.parse("$_baseUrl/users")); // la méthode get permet de récupérer les données de l'url
   
    // ignore: unrelated_type_equality_checks
    if(response.statusCode==200) {

//final List<dynamic> data=jsonDecode(response.body);
  debugPrint(response.body);
// traitement avec user dto, user model !!!! IMPORTANT

//1- Récupération des résultat en  Map dynamic

    final  resultat=jsonDecode(response.body);

// 2- Convertion du résulsta en list Map string dynamic

    List<Map<String,  dynamic>> contenu = List<Map<String,  dynamic>>.from(resultat); // contenu est en List<Map<String,  dynamic>>

//  3- Convertir contenu en list User Model

    users=contenu.map((utilisateurEncours){
  //3-1 Convertir l'utilisateur en cours en DTO

          UserDto dto=UserDto.fromJson(utilisateurEncours);

  //3-2 Convertir le DTO en Model

         UserModel user=UserModel(identifiant: dto.id,
                                prenomNom: dto.name, 
                                nomUtilisateur: dto.username, 
                                emailUtilisateur: dto.email);
                                
  //3-3, on retourne le usermodel dans la list
                     return user;
                     }).toList();
    
    }else{
      throw Exception("Erreur de chargement d'utilisateurteur"); // lorsquue le chargement n'a pas marché
    }
    } catch (e) {

      debugPrint("Erreur de chargement, $e"); // lorsquue le chargement n'a pas marché
      rethrow; // le rethrow permet de laiser la méthode appelante, ici  fetchAllUsers, de gérer les erreurs
    }
    return  users; // permet de retourner une liste vide  dans le cas où on a pas récupérer des utilisateurs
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