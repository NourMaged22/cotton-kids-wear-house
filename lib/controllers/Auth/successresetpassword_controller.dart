import 'package:cotton_kids_wear_house/core/constants/routes.dart';
import 'package:get/get.dart';

abstract class SuccessResetPasswordController extends GetxController {

goToPageLogin() ; 

}

class SuccessResetPasswordControllerImp extends SuccessResetPasswordController {
  @override
  goToPageLogin() {
    Get.offAllNamed(AppRoutes.login) ; 
  }

}