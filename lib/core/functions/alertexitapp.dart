import 'dart:io';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
Future<bool> alertExitApp() {
  Get.defaultDialog(
      title: "Alert",
      titleStyle:const  TextStyle(color: AppColors.primaryColor , fontWeight: FontWeight.bold),
      middleText: "Are you sure you want to exit the app?",
      actions: [
        ElevatedButton(
            style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.all(AppColors.backgroundColor)),
                    
            onPressed: () {
              exit(0);
            },
            child:const Text("confirm")),
        ElevatedButton(
            style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.all(AppColors.backgroundColor)),
            onPressed: () {
              Get.back();
            },
            child:const Text("cancel"))
      ]);
  return Future.value(true);
}