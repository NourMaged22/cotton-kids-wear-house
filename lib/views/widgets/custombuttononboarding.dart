import 'package:cotton_kids_wear_house/controllers/onBoarding_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Custombuttononboarding extends GetView<OnboardingControllerImp> {
  const Custombuttononboarding( {super.key, this.text ,this.color, this.textColor, this.onPressed});
  final String? text;
  final Color? color;
  final Color ? textColor;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(11),
      height: 50,
      width: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
      ),
      child: MaterialButton(
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 0),
          textColor: textColor ?? Colors.white,
          
          onPressed: onPressed ,
          color: color ?? Colors.blue,
          child:  Text(text! ,style: TextStyle(fontSize: 17,fontWeight:FontWeight.w900 ),),),
    );
  }
}
