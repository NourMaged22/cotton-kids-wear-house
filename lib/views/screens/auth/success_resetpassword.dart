import 'package:cotton_kids_wear_house/controllers/Auth/successresetpassword_controller.dart';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/custombuttonauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessResetPassword extends StatelessWidget {
  const SuccessResetPassword({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SuccessResetPasswordControllerImp controller = Get.put(SuccessResetPasswordControllerImp());
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: Text('changed_password'.tr,
          style: TextStyle(
            color: AppColors.secondaryColor,
            fontSize: 23,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',),

        
                
      ),
      ),
      backgroundColor: Colors.white,
      body: Container(
        
        padding: const EdgeInsets.all(15),
        child: Column(children: [
          const Center(
              child: Icon(
            Icons.check_circle_outline,
            size: 300,
            color: AppColors.successColor,
          ),
          ),
          const SizedBox(height: 20),
          Text("successfully_changed_password".tr , style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textColor,
          )),
          
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: CustomButtonAuth(
                text: "Login".tr,
                onPressed: () {
                  controller.goToPageLogin();
                }),
          ),
          SizedBox(height: 30)
        ]),
      ),
    );
  }
}