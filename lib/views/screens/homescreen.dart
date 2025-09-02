import 'package:cotton_kids_wear_house/controllers/home_controller.dart';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:get/get.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeControllerImp());

    return Scaffold(
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
      bottomNavigationBar: Container(
        
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(70),
          
        ),
        
        margin: const EdgeInsets.only(bottom: 15),
        child: Padding(
          
          padding: const EdgeInsets.all(10.0),
          child: Obx(
            () => GNav(
              
              selectedIndex: controller.selectedIndex.value,
              onTabChange: (index) {
                controller.selectedIndex.value = index;
              },
              duration: const Duration(milliseconds: 400),
              rippleColor: AppColors.primaryColor,
              color: Colors.black,
              activeColor: Colors.black,
              tabBackgroundColor: Colors.red[200]!,
              padding: const EdgeInsets.all(16),
              gap: 8,
              tabs: const [
                GButton(icon: Icons.home, text: 'Home'),
                GButton(icon: Icons.widgets_outlined, text: 'Categories'),
                GButton(icon: Icons.shopping_cart_outlined, text: 'Cart'),
                GButton(icon: Icons.favorite_border_outlined, text: 'Favorites'),
                GButton(icon: Icons.person_2_outlined, text: 'Profile'),
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
