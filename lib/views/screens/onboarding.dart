import 'package:cotton_kids_wear_house/views/widgets/custompageslider.dart';
import 'package:cotton_kids_wear_house/views/widgets/dotcontrolleronboarding.dart';
import 'package:cotton_kids_wear_house/views/widgets/languagebutton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/onBoarding_controller.dart';


class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnboardingControllerImp());
    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                flex: 3,
                child: Custompageslider()
              ),
              Expanded(
                flex: 1,
                child: Column(children: [
                  Dotcontrolleronboarding(),
                  const SizedBox(height: 100),
                  
                  Languagebutton(),
                  
                ],
                ),
              )
            ],
          ),
        ),
        );
  }
}
