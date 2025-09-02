
import 'package:cotton_kids_wear_house/controllers/Auth/verifycode_controller.dart';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtextbodyauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/customtexttitleauth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

class Verifycode extends StatelessWidget {
  const Verifycode({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    VerifycodeControllerImp controller = Get.put(VerifycodeControllerImp());
    return Scaffold(
      
      appBar: AppBar(
        toolbarHeight: 70,
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.0,
        title: Text('Verification Code'.tr,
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
        child: ListView(children: [
          const SizedBox(height: 20),
          
          CustomTextTitleAuth(title: 'check_code'.tr ),
        SizedBox(height: 20),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 25),
            child: CustomTextBodyAuth(text: 'insert_your_verification_code'.tr),
          ),
          
          const SizedBox(height: 50),
    OtpTextField(
        fieldWidth: 50,
        borderRadius: BorderRadius.circular(15),
        numberOfFields: 5,
        borderColor: Color(0xFF512DA8),
        //set to true to show as box or false to show as dash
        showFieldAsBox: true, 
        //runs when a code is typed in
        onCodeChanged: (String code) {
            //handle validation or checks here           
        },
        //runs when every textfield is filled
        onSubmit: (String verificationCode){
          controller.goToRessetPassword();
        
        }, // end onSubmit
    ),
          
          
            
          
          const SizedBox(height: 30),
        /*  CustomButtonAuth(text: 'verify'.tr,onPressed: () {
            
          },
          ),*/
        ]),
    ),
    );

  }
}

