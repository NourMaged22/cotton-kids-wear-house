import 'package:get/get.dart';

validInput(String val , int min ,int max ,String type){

  if(val.isEmpty){
      return 'this_field_is_required'.tr;
    } 
    if (type == 'email') {
    if (!GetUtils.isEmail(val)) {
      return "email_not_valid".tr;
    }
  }
  /* if(type == 'username'){
      if (!GetUtils.isUsername(val)){
          return "username_not_valid".tr;
      }
    }*/

    if(type == 'phone'){
      if (!GetUtils.isPhoneNumber(val)){
          return "phone_not_valid".tr;
      }
    }
    

    if(val.length < min){
      return 'cant_be_less_than'.trParams({'min': '$min'});
    }
    if(val.length > max){
      return 'cant_be_larger_than'.trParams({'max': '$max'});
    }
}