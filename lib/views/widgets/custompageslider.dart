import 'package:cotton_kids_wear_house/controllers/onBoarding_controller.dart';
import 'package:cotton_kids_wear_house/data/dataSource/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Custompageslider extends GetView<OnboardingControllerImp> {
  const Custompageslider({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      onPageChanged: (value) {
        controller.onpageChanged(value);
      },
                  itemCount: onboardinglist.length,
                  itemBuilder: (context, i) => Column(
                    children: [
                      SizedBox(height: 40),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(300),
                          child: Image.asset(
                            onboardinglist[i].image!,
                            height: 400,
                            width: 400,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          onboardinglist[i].body!,
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                              fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                );
  }
}