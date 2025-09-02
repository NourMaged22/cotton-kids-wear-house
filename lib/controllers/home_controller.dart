import 'package:cotton_kids_wear_house/core/classes/statusrequest.dart';
import 'package:cotton_kids_wear_house/core/constants/routes.dart';
import 'package:cotton_kids_wear_house/core/functions/handlingdatacontroller.dart';
import 'package:cotton_kids_wear_house/core/services/services.dart';
import 'package:cotton_kids_wear_house/data/dataSource/remote/bestselingdata.dart';
import 'package:cotton_kids_wear_house/data/dataSource/remote/homecategoriescarddata.dart';
import 'package:cotton_kids_wear_house/data/dataSource/remote/homecategoriesdata.dart';
import 'package:cotton_kids_wear_house/data/models/categoriescardmodel.dart';
import 'package:cotton_kids_wear_house/data/models/productmodel.dart';
import 'package:cotton_kids_wear_house/views/screens/categoriesscreen.dart';
import 'package:cotton_kids_wear_house/views/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeController extends GetxController {
  initialData();
  getData();
  getAllData();
  getBestSellingProducts(String categorySlug); 
  onTabChanged(int tabIndex);
  goToProductDetailsPage(ProductModel product);
}

class HomeControllerImp extends HomeController {
  MyServises myServises = Get.find();
  String? accessToken;
  String? id;
  HomeCategoriesData homeCategoriesData = HomeCategoriesData(Get.find());
  HomeCategoriesCardData homeCategoriesCardData = HomeCategoriesCardData(Get.find());
  BestSellingProductsData bestSellingProductsData = BestSellingProductsData(Get.find());
  
  List data = [];
  List categories = [];
  List bestSellingProducts = []; 
  int currentTabIndex = 0; // Track current tab


  late StatusRequest statusRequest;
  var selectedIndex = 0.obs;

  // Category slugs for each tab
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
    // Load initial best selling products for the first tab (Boys)
    if (categorySlugs.isNotEmpty) {
      getBestSellingProducts(categorySlugs[0]);
    }
    super.onInit();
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
  final List<Widget> screens = [
    Home(),
    CategoriesScreen(),
    const Center(child: Text(" shopping cart")),
    const Center(child: Text("❤️ Favorites Screen")),
    const Center(child: Text("👤 Profile Screen")),
  ];

  @override
  getBestSellingProducts(String categorySlug) async {
    
    var response = await bestSellingProductsData.getData(categorySlug, accessToken!);
    var productStatus = handlingData(response);

    if (productStatus == StatusRequest.success) {
      if (response['data'] != null) {
        bestSellingProducts.clear(); 
        bestSellingProducts.addAll(response['data']);
        print("Best selling products loaded: ${bestSellingProducts.length}");
      }
    } else {
      print("Failed to load best selling products for $categorySlug");
    }
    
    update(); 
  }

  @override
  void onTabChanged(int tabIndex) {
    if (tabIndex != currentTabIndex && tabIndex < categorySlugs.length) {
      currentTabIndex = tabIndex;
      print("Tab changed to: $tabIndex, loading products for: ${categorySlugs[tabIndex]}");
      getBestSellingProducts(categorySlugs[tabIndex]);
    }
  }
  
  @override
  goToProductDetailsPage( product) {
    Get.toNamed(AppRoutes.ProductDetalies, arguments: {
      //'Id': product['id'],
      'product': product,});
  }
}