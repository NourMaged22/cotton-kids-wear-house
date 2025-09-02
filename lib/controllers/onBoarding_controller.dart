import 'package:get/get_state_manager/src/simple/get_controllers.dart';

abstract class onboardingController extends GetxController {
next();
onpageChanged(int index);
} 

class OnboardingControllerImp extends onboardingController {
  int currentPage = 0;

  @override
  next() {
    
  }

  @override
  onpageChanged(int index) {
    currentPage = index;
    update();
  
  }
  
}