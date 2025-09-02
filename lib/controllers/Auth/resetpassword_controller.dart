import 'package:cotton_kids_wear_house/core/constants/routes.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';


abstract class ResetPasswordController extends GetxController {
  ResetPassword();
  goToSuccessResetPassword();
  
}
class ResetPasswordControllerImp extends ResetPasswordController {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  late TextEditingController password ;
  late TextEditingController repassword ;

  
  
  @override
  ResetPassword() {
    var formdata =formstate.currentState;
    if(formdata!.validate()){
        print('valid');
    }
    else{
      print('not valid');
    };
    
  }

  @override
  void goToSuccessResetPassword() {
    Get.offNamed(AppRoutes.SuccessResetPassword);
  }

  @override
  void onInit() {
    password = TextEditingController();
    repassword = TextEditingController();
    super.onInit();
  }
  @override
  void dispose() {
    password.dispose();
    repassword.dispose();

    super.dispose();
  }
  

}