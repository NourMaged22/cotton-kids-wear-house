import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:flutter/material.dart';


class CustomTextFormAuth extends StatelessWidget {
  final String hintText;
  final String labelText;
  final IconData iconData;
  final TextEditingController? mycontroller;
  final String? Function(String?)? valid;
  final bool isNumber;
  final bool? obscureText;
  final void Function()? onTapIcon;

  const CustomTextFormAuth({
    super.key, required this.hintText,
    required this.labelText, 
    required this.iconData,
    required this.mycontroller, 
    required this.valid,
    required this.isNumber, 
    this.obscureText, 
    this.onTapIcon,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      //height: 50,
      child: TextFormField(
        keyboardType: isNumber ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
        validator: valid, 
        obscureText: obscureText == null || obscureText == false ? false : true,
      
        controller: mycontroller,
        decoration: InputDecoration( 
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey,
            fontSize: 15,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: EdgeInsets.symmetric(vertical: 5 , horizontal: 30),
          label: Text(labelText),
          labelStyle: TextStyle(
            color: AppColors.secondaryColor,
            fontSize: 22,
          ),
          suffixIcon: InkWell(child: Icon(iconData),
          onTap: onTapIcon ,),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30)
          )
        ),
      ),
    );
  }
}