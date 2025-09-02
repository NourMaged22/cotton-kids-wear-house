import 'package:cotton_kids_wear_house/core/constants/routes.dart';
import 'package:cotton_kids_wear_house/views/screens/auth/forget_password.dart';
import 'package:cotton_kids_wear_house/views/screens/auth/resetpassword.dart';
import 'package:cotton_kids_wear_house/views/screens/auth/signup.dart';
import 'package:cotton_kids_wear_house/views/screens/auth/success_resetpassword.dart';
import 'package:cotton_kids_wear_house/views/screens/auth/verifycode.dart';
import 'package:cotton_kids_wear_house/views/screens/home.dart';
import 'package:cotton_kids_wear_house/views/screens/homescreen.dart';
import 'package:cotton_kids_wear_house/views/screens/productdetaliesscreen.dart';
import 'package:flutter/material.dart';

import 'views/screens/auth/login.dart';

Map<String,Widget Function(BuildContext)> routes = {
  AppRoutes.login: (context) => const Login(),
  AppRoutes.signup: (context) => const SignUp(),
  AppRoutes.forgetPassword: (context) => const ForgetPassword(),
  AppRoutes.recetPassword: (context) => const Resetpassword(),
  AppRoutes.verifyCode: (context) => const Verifycode(),
  AppRoutes.SuccessResetPassword: (context) => const SuccessResetPassword(),
  AppRoutes.home: (context) => const Home(),
  AppRoutes.HomeScreen: (context) => const HomeScreen(),
  AppRoutes.ProductDetalies :(context) => const ProductDetalieScreen(),
      

};
