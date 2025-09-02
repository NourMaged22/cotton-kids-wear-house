import 'package:cotton_kids_wear_house/core/classes/statusrequest.dart';
import 'package:cotton_kids_wear_house/core/functions/handlingdatacontroller.dart';
import 'package:cotton_kids_wear_house/core/services/services.dart';
import 'package:cotton_kids_wear_house/data/dataSource/remote/homecategoriescarddata.dart';
import 'package:cotton_kids_wear_house/data/dataSource/remote/homecategoriesdata.dart';
import 'package:cotton_kids_wear_house/data/models/categoriescardmodel.dart';
import 'package:get/get.dart';

abstract class CategoriesController extends GetxController {
initialData();
  getData();
  getAllData();

}

class CategoriesControllerImp extends CategoriesController {
MyServises myServises = Get.find();
  String? accessToken;
  String? id;

  HomeCategoriesData homeCategoriesData = HomeCategoriesData(Get.find());
  HomeCategoriesCardData homeCategoriesCardData = HomeCategoriesCardData(Get.find());

  List data = [];
  List categories = [];
  late StatusRequest statusRequest;

  final List<String> categorySlugs = [
    "boys-collecton-lvjpu",
    'girlscollection-haxwy',
    "womens-collection-dwmvt", 
    "mens-collection-akvww",
  ];

  @override
  initialData(){
    accessToken = myServises.sharedPreferences.getString("access_token");
    id = myServises.sharedPreferences.getString("id");
  }

  @override
  void onInit() {
    initialData();
    getData();
    getAllData();
  
    
    super.onInit();}
    
      @override
      getAllData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await homeCategoriesCardData.getData(accessToken!);
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['data'] != null) {
        // avoid duplicates
        data.addAll(
          (response['data'] as List)
              .map((item) => CategoriesCardModel.fromJson(item))
              .toList(),
        );
        print(response['data'][1]['children']['data'][1]['name']);
      } else {
        statusRequest = StatusRequest.Failure;
      }
    }

    update();
  }
    
      @override
      getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await homeCategoriesData.getData(accessToken!);
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['data'] != null) {
        categories.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.Failure;
      }
    }

    update();
  }
  }
  
  
