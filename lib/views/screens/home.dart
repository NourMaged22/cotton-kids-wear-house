import 'package:cotton_kids_wear_house/controllers/home_controller.dart';
import 'package:cotton_kids_wear_house/core/classes/handlingdataview.dart';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:cotton_kids_wear_house/core/constants/routes.dart';
import 'package:cotton_kids_wear_house/data/models/productmodel.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/logoauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/categorygridview.dart';
import 'package:cotton_kids_wear_house/views/widgets/dropdownmenulang.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late TabController tabController;
  late HomeControllerImp controller;
  late ProductModel product;


  @override
  void initState() {
    super.initState();
    controller = Get.put(HomeControllerImp());
    tabController = TabController(length: 4, vsync: this);
    
    
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        
        controller.onTabChanged(tabController.index);
      }
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  
  Widget _buildTabContent(int tabIndex) {
    return GetBuilder<HomeControllerImp>(
      builder: (controller) {
        
        if (controller.categories.isEmpty || 
            controller.data.isEmpty || 
            tabIndex >= controller.data.length ||
            controller.data[tabIndex].children.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        final bannerUrl = tabIndex < controller.categories.length 
            ? controller.categories[tabIndex]['banner'] as String?
            : null;
        
        final categoryImages = <String>[];
        for (var child in controller.data[tabIndex].children) {
          final banner = child.banner?.toString() ?? '';
          if (banner.isNotEmpty) {
            categoryImages.add(banner);
          }
        }
        
        final itemCount = controller.data[tabIndex].children.length;

        
        final tabTitles = ['Best Selling In Boys', 'Best Selling In Girls', 'Best Selling In Women', 'Best Selling In Men'];
        final productSectionTitle = tabIndex < tabTitles.length ? tabTitles[tabIndex] : 'New Products';

        return CategoryGridWidget(
          itemCount: itemCount,
          bannerImageUrl: bannerUrl,
          categoryImageUrls: categoryImages,
          products: controller.bestSellingProducts,
          productSectionTitle: productSectionTitle,
          onCategoryTap: (index) {
            
            final category = controller.data[tabIndex].children[index];
            print('Tapped category: ${category.name} in tab $tabIndex');
            
            
          },
          onProductTap: (product) {
            
            print('Tapped product: ${product['name']}');
            
            Get.toNamed(AppRoutes.ProductDetalies, arguments: {
              'Id': product['id'],
              'product': product,
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return  GetBuilder<HomeControllerImp>(
        builder: (controller) => HandlingDataView(
          statusRequest: controller.statusRequest,
          widget: Column(
            children: [
              const SizedBox(height: 25),
              
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Row(
                  children: [
                    DropDownMenuLang(),
                    LogoAuth(width: 60, height: 60),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: "search".tr,
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.grey[200],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              
              TabBar(
                controller: tabController,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.blueGrey,
                indicatorColor: AppColors.primaryColor,
                indicatorSize: TabBarIndicatorSize.label,
                tabs: const [
                  Tab(text: 'Boys'),
                  Tab(text: 'Girls'),
                  Tab(text: 'Women'),
                  Tab(text: 'Men'),
                ],
              ),

            
              Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: [
                    _buildTabContent(0), 
                    _buildTabContent(1), 
                    _buildTabContent(2), 
                    _buildTabContent(3), 
                  ],
                ),
              ),
          
            ],
          ),
        ),
      );
  }
}