import 'dart:convert';

import 'package:cotton_kids_wear_house/core/classes/statusrequest.dart';
import 'package:cotton_kids_wear_house/core/functions/checkinternet.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

class Crud {
  Future<Either<StatusRequest, Map>> postData(String linkUrl,Map data ,) async{
    try {
      if (await checkInternet()) {
      var response = await http.post(Uri.parse(linkUrl),body: data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map responseBody = jsonDecode(response.body);
        return Right(responseBody);
      }
      else{
        return const Left(StatusRequest.serverFailure);
      }
        

      
    }else{
      return const Left(StatusRequest.offlineFailure);
    }
      
    } catch (_) {
      return Left(StatusRequest.ServerExeption);
      
    }


  }
  Future<Either<StatusRequest, Map>> getData(String linkUrl,Map data ,String token) async {
  try {
    if (await checkInternet()) {
      var response = await http.get(
        Uri.parse(linkUrl),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json"
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map responseBody = jsonDecode(response.body);
        return Right(responseBody);
      } else {
        return const Left(StatusRequest.serverFailure);
      }
    } else {
      return const Left(StatusRequest.offlineFailure);
    }
  } catch (_) {
    return const Left(StatusRequest.ServerExeption);
  }
}


Future<Either<StatusRequest, Map>> getBestSellingData(String linkUrl, Map<String, dynamic>? queryParams, String token) async {
  try {
    if (await checkInternet()) {
      // Build URI with query parameters
      Uri uri;
      if (queryParams != null && queryParams.isNotEmpty) {
        uri = Uri.parse(linkUrl).replace(queryParameters: queryParams);
      } else {
        uri = Uri.parse(linkUrl);
      }
      
      var response = await http.get(
        uri,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json"
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map responseBody = jsonDecode(response.body);
        return Right(responseBody);
      } else {
        return const Left(StatusRequest.serverFailure);
      }
    } else {
      return const Left(StatusRequest.offlineFailure);
    }
  } catch (_) {
    return const Left(StatusRequest.ServerExeption);
  }
}
}

