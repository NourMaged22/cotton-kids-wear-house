import 'package:cotton_kids_wear_house/controllers/onBoarding_controller.dart';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:cotton_kids_wear_house/data/dataSource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class Dotcontrolleronboarding extends StatelessWidget {
  const Dotcontrolleronboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingControllerImp>(builder:
    (controller)=>Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  ...List.generate(onboardinglist.length, (index) => AnimatedContainer(duration: Duration(milliseconds: 400),
                  margin: EdgeInsets.only(right: 5),
                  height: 6,
                  width: controller.currentPage == index ? 20 : 6,
                  decoration: BoxDecoration(
                    color:  controller.currentPage == index 
                        ? AppColors.primaryColor// Active dot color
                        : Colors.grey, // Inactive dot color
                    
                    borderRadius: BorderRadius.circular(10),
                    
                  ),
                  ),
                  ),
                    ],
                  ),
                  );
  }
}