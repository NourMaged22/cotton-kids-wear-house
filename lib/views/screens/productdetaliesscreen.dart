import 'package:cotton_kids_wear_house/controllers/productdetalies_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ProductDetalieScreen extends StatelessWidget {
  
  const ProductDetalieScreen({super.key});

  @override
  Widget build(BuildContext context) {

    Get.put(ProductDetaliesControllerImp());
    return Scaffold(
      body: Container(child: ListView(children: [
        Stack(children: [
          Container(
            height: MediaQuery.of(context).size.height*0.4,
            decoration: BoxDecoration(color: Colors.grey[300],
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(50),),
            ),
          ),
        ],)

      ],),),

    );
  }
}