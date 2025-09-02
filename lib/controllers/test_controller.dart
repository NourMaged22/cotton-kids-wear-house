import 'package:cotton_kids_wear_house/core/classes/statusrequest.dart';
import 'package:cotton_kids_wear_house/core/functions/handlingdatacontroller.dart';
import 'package:cotton_kids_wear_house/data/dataSource/remote/test_data.dart';
import 'package:get/get.dart';

class TestController extends GetxController {

  TestData testData = TestData(Get.find());
  List data =[];

  late StatusRequest statusRequest;
  getData() async{
    statusRequest = StatusRequest.loading;
    var response = await testData.getData();
    statusRequest =handlingData(response);
    if (StatusRequest.success == statusRequest){
      data.addAll(response['data']);
    }
    update();

    


  }
  @override
  void onInit() {
    getData();
    super.onInit();
  }
}