import 'package:cotton_kids_wear_house/controllers/home_controller.dart';
import 'package:cotton_kids_wear_house/core/classes/handlingdataview.dart';
import 'package:cotton_kids_wear_house/core/constants/appcolor.dart';
import 'package:cotton_kids_wear_house/views/widgets/Auth/logoauth.dart';
import 'package:cotton_kids_wear_house/views/widgets/dropdownmenulang.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late HomeControllerImp controller;
  int selectedIndex = 0; 

  final List<Map<String, dynamic>> sidebarItems = [
    {'title': 'Boys', 'icon': Icons.boy, 'color': Colors.blue},
    {'title': 'Girls', 'icon': Icons.girl, 'color': Colors.pink},
    {'title': 'Women', 'icon': Icons.woman, 'color': Colors.purple},
    {'title': 'Men', 'icon': Icons.man, 'color': Colors.teal},
  ];

  @override
  void initState() {
    super.initState();
    controller = Get.put(HomeControllerImp());
  
    controller.onTabChanged(0);
  }

  Widget _buildSidebar() {
    return Container(
      width: 90,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            // ignore: deprecated_member_use
            AppColors.primaryColor.withOpacity(0.05),
            Colors.white,
          ],
        ),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 30),
          
        
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  // ignore: deprecated_member_use
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                ),
              ],
            ),
            child: LogoAuth(width: 45, height: 45),
          ),
          
          const SizedBox(height: 30),
          
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: sidebarItems.length,
              itemBuilder: (context, index) {
                final item = sidebarItems[index];
                final isSelected = selectedIndex == index;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                        controller.onTabChanged(index);
                      },
                      borderRadius: BorderRadius.circular(15),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                        decoration: BoxDecoration(
                          color: isSelected 
                              ? AppColors.primaryColor
                              : Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: isSelected ? [
                            BoxShadow(
                              // ignore: deprecated_member_use
                              color: AppColors.primaryColor.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ] : [
                            BoxShadow(
                              // ignore: deprecated_member_use
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: isSelected 
                                    // ignore: deprecated_member_use
                                    ? Colors.white.withOpacity(0.2)
                                    : item['color'].withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                item['icon'],
                                color: isSelected 
                                    ? Colors.white
                                    : item['color'],
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['title'],
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: isSelected 
                                    ? FontWeight.w600 
                                    : FontWeight.w500,
                                color: isSelected 
                                    ? Colors.white
                                    : Colors.grey[700],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  
  Widget _buildBanner(String? bannerUrl) {
    return Container(
      height: 180,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: bannerUrl != null && bannerUrl.isNotEmpty
            ? Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    bannerUrl,
                    fit: BoxFit.fill,
                    errorBuilder: (context, error, stackTrace) => _buildDefaultBanner(),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          // ignore: deprecated_member_use
                          Colors.black.withOpacity(0.3),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                      ],
                    ),
                  ),
                ],
              )
            : _buildDefaultBanner(),
      ),
    );
  }

  Widget _buildDefaultBanner() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            sidebarItems[selectedIndex]['color'].withOpacity(0.8),
            sidebarItems[selectedIndex]['color'],
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              sidebarItems[selectedIndex]['icon'],
              size: 48,
              color: Colors.white,
            ),
            const SizedBox(height: 8),
          
          ],
        ),
      ),
    );
  }

  
  Widget _buildCategoriesGrid(int tabIndex) {
    return GetBuilder<HomeControllerImp>(
      builder: (controller) {
        if (controller.data.isEmpty || 
            tabIndex >= controller.data.length ||
            controller.data[tabIndex].children.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Loading categories...'),
              ],
            ),
          );
        }

        final categories = controller.data[tabIndex].children;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Categories',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: AppColors.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${categories.length}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.85,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final banner = category.banner?.toString() ?? '';

                    return Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          print('Tapped category: ${category.name} in tab $tabIndex');
                          
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                // ignore: deprecated_member_use
                                color: Colors.grey.withOpacity(0.1),
                                spreadRadius: 1,
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 3,
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(16),
                                    topRight: Radius.circular(16),
                                  ),
                                  child: banner.isNotEmpty
                                      ? Image.network(
                                          banner,
                                          width: double.infinity,
                                          fit: BoxFit.fill,
                                          errorBuilder: (context, error, stackTrace) =>
                                              _buildCategoryPlaceholder(category.name ?? 'Category'),
                                        )
                                      : _buildCategoryPlaceholder(category.name ?? 'Category'),
                                ),
                              ),
                            
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryPlaceholder(String categoryName) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            sidebarItems[selectedIndex]['color'].withOpacity(0.3),
            sidebarItems[selectedIndex]['color'].withOpacity(0.1),
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.category,
              size: 32,
              color: sidebarItems[selectedIndex]['color'],
            ),
            const SizedBox(height: 4),
            Text(
              categoryName,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: sidebarItems[selectedIndex]['color'],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: GetBuilder<HomeControllerImp>(
          builder: (controller) => HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: Row(
              children: [
                
                _buildSidebar(),
                
              
                Expanded(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      
                      
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            DropDownMenuLang(),
                            const SizedBox(width: 12),
                          
                          ],
                        ),
                      ),

                      
                      if (controller.categories.isNotEmpty && selectedIndex < controller.categories.length)
                        _buildBanner(controller.categories[selectedIndex]['banner'] as String?),

                      
                      Expanded(
                        child: _buildCategoriesGrid(selectedIndex),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}