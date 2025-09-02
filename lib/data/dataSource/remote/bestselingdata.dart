import 'package:cotton_kids_wear_house/core/classes/crud.dart';
import 'package:cotton_kids_wear_house/link_api.dart';

class BestSellingProductsData {
  Crud crud;
  BestSellingProductsData(this.crud);

  getData(String categorySlug, String token) async {
    var response = await crud.getBestSellingData(AppLink.allBestSellingProducts, {
      "category_slug": categorySlug
    }, token);
    return response.fold((l) => l, (r) => r);
  }
  }
