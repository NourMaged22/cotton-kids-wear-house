import 'package:cotton_kids_wear_house/controllers/test_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class TestView extends StatelessWidget {
  const TestView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TestController());
    return Container();
  }
}