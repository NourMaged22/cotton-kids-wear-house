import 'package:cotton_kids_wear_house/controllers/Auth/resetpassword_controller.dart';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:cotton_kids_wear_house/core/functions/validinput.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/custombuttonauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtextformauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtexttitleauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Resetpassword extends StatelessWidget {
  const Resetpassword({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ResetPasswordControllerImp controller = Get.put(ResetPasswordControllerImp());
    return Scaffold(
      
      appBar: AppBar(
        toolbarHeight: 70,
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: Text('reset_password'.tr,
          style: TextStyle(
            color: AppColors.secondaryColor,
            fontSize: 23,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',),

        
                
      ),
      ),
      backgroundColor: Colors.white,
      body: 
      Container(
        padding: const EdgeInsets.symmetric(vertical: 15 , horizontal: 35),
        child: Form(
          key: controller.formstate,
          child: ListView(children: [
            const SizedBox(height: 20),
            
            CustomTextTitleAuth(title: 'new_password'.tr ),
          
          /* Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              child: CustomTextBodyAuth(text: 'enter_your_email_address_to_recover_your_password'.tr),
            ),*/
            
            const SizedBox(height: 50),
            CustomTextFormAuth(
              isNumber: false,
              valid: (val){
                return validInput(val!, 8, 30, "password");
              },
              mycontroller: controller.password,
              hintText: 'Password'.tr,
              labelText: 'new_password'.tr, 
              iconData: Icons.lock_outline,
            
            ),
            SizedBox(height: 20),
            CustomTextFormAuth(
              isNumber: false,
              valid: (val){
                return validInput(val!, 8, 30, "repassword");
              },
              mycontroller: controller.repassword,
              hintText: 'Password'.tr,
              labelText: 'confirm_password'.tr, 
              iconData: Icons.lock_outline,
            
            ),
            
            
              
            
            const SizedBox(height: 30),
            CustomButtonAuth(text: 'confirm'.tr,onPressed: () {
              controller.goToSuccessResetPassword();
            },),
          ]),
        ),
    ),
    );

  }
}

