import 'package:cotton_kids_wear_house/core/classes/crud.dart';
import 'package:cotton_kids_wear_house/link_api.dart';

class LoginData {
  Crud crud ;
  LoginData(this.crud);
  postData(String email , String password) async {
    var response = await crud.postData(AppLink.logIn ,{
      
      'email': email,
      'password': password,

    });
  return response.fold((l) => l ,(r)=> r);
  }

}