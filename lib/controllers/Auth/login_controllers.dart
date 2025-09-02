import 'package:cotton_kids_wear_house/core/classes/statusrequest.dart';
import 'package:cotton_kids_wear_house/core/constants/routes.dart';
import 'package:cotton_kids_wear_house/core/functions/handlingdatacontroller.dart';
import 'package:cotton_kids_wear_house/core/services/services.dart';
import 'package:cotton_kids_wear_house/data/dataSource/remote/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_messaging/firebase_messaging.dart';


abstract class LoginController extends GetxController {
  login();
  goToSignup();
  goToForgetPassword();
}
class LoginControllerImp extends LoginController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController email ;
  late TextEditingController password ;
  bool isShowPassword = true;
  StatusRequest? statusRequest ;
  LoginData loginData = LoginData(Get.find());
  MyServises myServises = Get.find();

  showPassword(){
    isShowPassword = isShowPassword == true ? false : true;
    update();
  }
  Future<void> saveAccessToken(String token) async {
  await myServises.sharedPreferences.setString("access_token", token);
}
  @override
  void login() async{
    
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;

      var response = await loginData.postData(
          email.text, password.text);
          
      
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['success'] == true) {
          myServises.sharedPreferences.setString("id", response['user']['id'].toString());
          myServises.sharedPreferences.setString("email", response['user']['email']);
          myServises.sharedPreferences.setString("phone", response['user']['phone']);
          myServises.sharedPreferences.setString("name", response['user']['name']);
          await saveAccessToken(response['access_token']);

          
          Get.offNamed(AppRoutes.HomeScreen);
        } else {
          Get.defaultDialog(title: "ُWarning" , middleText: " Email or Password Not Correct") ; 
          statusRequest = StatusRequest.Failure;
        }
      }
      update();
    } else {}
  }

  @override
  void goToSignup() {
    Get.toNamed(AppRoutes.signup);
  }

  @override
  void onInit() {
    FirebaseMessaging.instance.getToken().then((value) {
      print(value);
      myServises.sharedPreferences.getString("access_token");
    });
    email = TextEditingController();
    password = TextEditingController(); 
    super.onInit();
  }
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }
  
  @override
  goToForgetPassword() {
    Get.toNamed(AppRoutes.forgetPassword);
  }
}