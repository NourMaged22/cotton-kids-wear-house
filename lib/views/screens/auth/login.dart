
import 'package:cotton_kids_wear_house/controllers/Auth/login_controllers.dart';
import 'package:cotton_kids_wear_house/core/classes/statusrequest.dart';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:cotton_kids_wear_house/core/functions/alertexitapp.dart';
import 'package:cotton_kids_wear_house/core/functions/validinput.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/custombuttonauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtextbodyauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtextformauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtexttitleauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/logoauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/textsignup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Login extends StatelessWidget {
  const Login({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    Get.put(LoginControllerImp());
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        return await alertExitApp();
      },
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 70,
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0.0,
          title: Text('Login'.tr,
            style: TextStyle(
              color: AppColors.secondaryColor,
              fontSize: 23,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',),
      
          
                  
        ),
        ),
        backgroundColor: Colors.white,
        body: GetBuilder<LoginControllerImp>(builder: (controller)=>controller.statusRequest == StatusRequest.loading ?
        const Center(child: CircularProgressIndicator(color: AppColors.primaryColor,))
        : Container(
          padding: const EdgeInsets.symmetric(vertical: 15 , horizontal: 35),
          child: Form
          (key: controller.formstate ,
            child: ListView(children: [
              const SizedBox(height: 20),
              LogoAuth(width: 180, height: 180,),
              CustomTextTitleAuth(title: 'welcome'.tr),
              const SizedBox(height: 25),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 25),
                child: CustomTextBodyAuth(text: 'social_media_login'.tr),
              ),
              const SizedBox(height: 50), 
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
                isNumber: false,
                valid: (val){
                  return validInput(val!, 5, 100, "password");
                },
                mycontroller: controller.password,
                hintText: 'password'.tr,
                labelText: 'password'.tr,
                iconData: controller.isShowPassword ? Icons.visibility : Icons.visibility_off,
                obscureText: controller.isShowPassword ? false : true,
                onTapIcon: () {
                  controller.showPassword();
                },
              ),
              InkWell(
                onTap:(){
                  controller.goToForgetPassword();
                },
                child: Text('Forget password?'.tr,
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              const SizedBox(height: 30),
              CustomButtonAuth(text: 'Login'.tr,onPressed: () {
                controller.login();
                
              },),
              const SizedBox(height: 20),
              CustomTextSignUpOrSignIn(
                textone: "dont_have_an_account".tr,
                texttwo: "signup".tr,
                onTap:(){ controller.goToSignup();
                }
              ),
              
            ]),
          
        ),
      ),)
        
      ),
    );
  }
}

