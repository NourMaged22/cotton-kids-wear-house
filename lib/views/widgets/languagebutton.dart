import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:cotton_kids_wear_house/core/constants/routes.dart';
import 'package:cotton_kids_wear_house/core/localization/changelocal.dart';
import 'package:cotton_kids_wear_house/views/widgets/custombuttononboarding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class Languagebutton extends GetView<LocaleController> {
  const Languagebutton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Custombuttononboarding(text: 'English', color: AppColors.primaryColor, textColor: Colors.white, 
                      onPressed: () { 
                        controller.changeLang('en');
                        Get.offAllNamed(AppRoutes.login);
                      }, ),
                      Custombuttononboarding(text: 'العربية', color: Colors.white, textColor: AppColors.primaryColor, 
                      onPressed: () {
                        controller.changeLang('ar');
                        Get.offAllNamed(AppRoutes.login);
                        },),
                    ],
                  );
  }
}