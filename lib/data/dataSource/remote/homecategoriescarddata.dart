import 'package:cotton_kids_wear_house/core/classes/crud.dart';
import 'package:cotton_kids_wear_house/link_api.dart';

class HomeCategoriesCardData {
  Crud crud;
  HomeCategoriesCardData(this.crud);

  getData(String token) async {
    var response = await crud.getData(AppLink.allCategories,{
      
    }, token);
    return response.fold((l) => l, (r) => r);
  }
}