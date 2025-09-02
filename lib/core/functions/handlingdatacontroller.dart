import 'package:cotton_kids_wear_house/core/classes/statusrequest.dart';

handlingData(response){
  if (response is StatusRequest){
    return response;
  

  }
  else{

    return StatusRequest.success;
  }
}