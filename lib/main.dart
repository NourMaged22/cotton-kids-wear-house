import 'package:cotton_kids_wear_house/bindings.dart';
import 'package:cotton_kids_wear_house/core/localization/changelocal.dart';
import 'package:cotton_kids_wear_house/core/services/services.dart';
import 'package:cotton_kids_wear_house/routes.dart';
import 'package:cotton_kids_wear_house/views/screens/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/localization/translation.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await IntialServises();
  
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
  LocaleController localeController = Get.put(LocaleController());
    return GetMaterialApp(
      locale: localeController.language,
      translations: MyTranslation(),
      home: OnBoarding(),
      debugShowCheckedModeBanner: false,
      routes:routes,
      initialBinding: Mybindings(),
    );
  }
}

