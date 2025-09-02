import 'package:cotton_kids_wear_house/core/classes/statusrequest.dart';
import 'package:cotton_kids_wear_house/core/constants/routes.dart';
import 'package:cotton_kids_wear_house/core/functions/handlingdatacontroller.dart';
import 'package:cotton_kids_wear_house/data/dataSource/remote/auth/signup.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';


abstract class SignupControllers extends GetxController {
  SignUp();
  goTologin();
}
class SignupControllerImp extends SignupControllers {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController name;
  late TextEditingController email ;
  late TextEditingController phone;
  late TextEditingController password ;
  late StatusRequest statusRequest ;
  SignupData signupData = SignupData(Get.find());
  List data =[];

  
  @override
  SignUp() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      var response = await signupData.postData(
          name.text,email.text, phone.text, password.text);
          print(response);
      
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['success'] == true) {
          
          Get.offNamed(AppRoutes.home);
        } else {
          Get.defaultDialog(title: "ُWarning" , middleText: " Email Already Exists") ; 
          statusRequest = StatusRequest.Failure;
        }
      }
      update();
    } else {}
  }

  @override
  void goTologin() {
    Get.toNamed(AppRoutes.login);
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController(); 
    name = TextEditingController();
    phone = TextEditingController();
    super.onInit();
  }
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    name.dispose();
    phone.dispose();
    super.dispose();
  }
  

}