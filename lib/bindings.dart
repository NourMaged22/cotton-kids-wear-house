import 'package:cotton_kids_wear_house/controllers/Auth/signup_controllers.dart';
import 'package:cotton_kids_wear_house/core/classes/crud.dart';
import 'package:get/get.dart';

class Mybindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupControllerImp>(() => SignupControllerImp(),
      fenix: true,
    );
    Get.put(Crud());
  }
}