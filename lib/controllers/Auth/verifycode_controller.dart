import 'package:cotton_kids_wear_house/core/constants/routes.dart';

import 'package:get/get.dart';


abstract class VerifycodeController extends GetxController {
  CheckCode();
  goToRessetPassword();
  
}
class VerifycodeControllerImp extends VerifycodeController {
  late String verifycode;

  
  
  @override
  CheckCode() {
    
  }

  @override
  void goToRessetPassword() {
    Get.offNamed(AppRoutes.recetPassword);
  }

  @override
  void onInit() {
    
    super.onInit();
  }

  

}