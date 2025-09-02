import 'package:cotton_kids_wear_house/core/classes/crud.dart';
import 'package:cotton_kids_wear_house/link_api.dart';

class TestData {
  Crud crud ;
  TestData(this.crud);
  getData() async {
    var response = await crud.postData(AppLink.baseUrl ,{});
  return response.fold((l) => l ,(r)=> r);
  }

}