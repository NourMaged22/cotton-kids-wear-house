
import 'package:cotton_kids_wear_house/controllers/Auth/signup_controllers.dart';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:cotton_kids_wear_house/core/functions/validinput.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/custombuttonauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtextbodyauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtextformauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtexttitleauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/textsignup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUp extends StatelessWidget {
  const SignUp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: Text('signup'.tr,
          style: TextStyle(
            color: AppColors.secondaryColor,
            fontSize: 23,
            fontWeight: FontWeight.bold,
            fontFamily: 'Cairo',),

        
                
      ),
      ),
      backgroundColor: Colors.white,
      body: GetBuilder<SignupControllerImp>(builder: (controller) => Container(
        padding: const EdgeInsets.symmetric(vertical: 15 , horizontal: 35),
        child: Form(
          key: controller.formstate,
          child: ListView(children: [
            const SizedBox(height: 20),
            
            CustomTextTitleAuth(title: 'welcome'.tr ),
            const SizedBox(height: 25),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 25),
              child: CustomTextBodyAuth(text: 'social_media_login'.tr),
            ),
            const SizedBox(height: 50), 
            CustomTextFormAuth(
              isNumber: false,
              valid: (val){
                return validInput(val!, 5, 100, "name");
              },
              mycontroller: controller.name,
              hintText: 'name'.tr,
              labelText: 'name'.tr,
              iconData: Icons.person_outline,
              
            ),
            SizedBox(height: 10),
            CustomTextFormAuth(
              isNumber: false,
              valid: (val){
                return validInput(val!, 5, 100, "email");
              },
              mycontroller: controller.email,
              hintText: 'enter_your_email_address'.tr,
              labelText: 'email'.tr,
              iconData: Icons.email_outlined,
              
            ),
            SizedBox(height: 10),
            CustomTextFormAuth(
              isNumber: true,
              valid: (val){
                return validInput(val!, 11, 11, "phone");
              },
              mycontroller: controller.phone,
              hintText: 'phone_number'.tr,
              labelText: 'phone_number'.tr,
              iconData: Icons.phone_android_outlined,
              
            ),
            SizedBox(height: 10),
            CustomTextFormAuth(
              isNumber: false,
              valid: (val){
                return validInput(val!, 8, 30, "password");
              },
              mycontroller: controller.password,
              hintText: 'Password'.tr,
              labelText: 'Password'.tr, 
              iconData: Icons.lock_outline,
            
            ),
            
              
            
            const SizedBox(height: 30),
            CustomButtonAuth(text: 'signup'.tr,onPressed: () {
              controller.SignUp();
              
            },),
            const SizedBox(height: 20),
            CustomTextSignUpOrSignIn(
              textone: "already_have_an_account".tr,
              texttwo: "Login".tr,
              onTap:(){ controller.goTologin();
              }
            ),
          ]),
        ),
      ),
      ),
      
    );
  }
}

