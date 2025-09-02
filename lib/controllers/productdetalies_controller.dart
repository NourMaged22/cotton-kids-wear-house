import 'package:cotton_kids_wear_house/data/models/productmodel.dart';
import 'package:get/get.dart';

abstract class ProductDetaliesController extends GetxController{

}
class ProductDetaliesControllerImp extends ProductDetaliesController{

  late ProductModel product ;
  
  intialData(){
    product = Get.arguments['product'];

  }

  @override
  void onInit() {
    
    super.onInit();
  }
}