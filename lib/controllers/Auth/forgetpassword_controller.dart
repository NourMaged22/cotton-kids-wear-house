import 'package:cotton_kids_wear_house/core/constants/routes.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';


abstract class ForgetpasswordController extends GetxController {
  Checkmail();
  goToVerifyCode();

}
class VerifyCodeControllerImp extends ForgetpasswordController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController email ;

  
  
  @override
  Checkmail() {
    var formdata =formstate.currentState;
    if(formdata!.validate()){
        print('valid');
    }
    else{
      print('not valid');
    };

    
  }

  @override
  void goToVerifyCode() {
    Get.offNamed(AppRoutes.verifyCode);
  }

  @override
  void onInit() {
    email = TextEditingController();
    super.onInit();
  }
  @override
  void dispose() {
    email.dispose();

    super.dispose();
  }
  

}