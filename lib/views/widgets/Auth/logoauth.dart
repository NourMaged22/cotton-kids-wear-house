import 'package:flutter/material.dart';

class LogoAuth extends StatelessWidget {
  const LogoAuth({super.key, required this.width, required this.height});
  final double width;
  final double height ;
  @override
  Widget build(BuildContext context) {
    return Image.asset( 'assets/images/logo1.png',
      width: width,
      height: height,
      
    );
  }
}