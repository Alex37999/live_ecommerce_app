import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:live_ecomm_app/ui/screens/category_screen.dart';
import 'package:live_ecomm_app/ui/screens/home_screen.dart';
import 'package:live_ecomm_app/ui/utils/app_colors.dart';

import '../getx/bottom_nav_controller.dart';

class MainBottomNavBar extends StatefulWidget {
  const MainBottomNavBar({super.key});

  @override
  State<MainBottomNavBar> createState() => _MainBottomNavBarState();
}

class _MainBottomNavBarState extends State<MainBottomNavBar> {

  BottomNavigationController controller = Get.put(BottomNavigationController());

  //int _selectedIndex = 0 ;

  final List<Widget> screens = [

    HomeScreen(),
    ProductCategoryScreen(),
    HomeScreen(),
    HomeScreen(),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<BottomNavigationController>(
        builder: (_) {
          return screens[controller.selectedIndex];
        }
      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.selectedIndex,
          selectedItemColor: AppColors.primaryColor,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          onTap: (index){
            
            controller.changeIndex(index) ;
            
            // controller.selectedIndex = index;
            //
            // setState(() {
            //
            // });

          },
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.widgets_outlined), label: 'Category'),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
            BottomNavigationBarItem(icon: Icon(Icons.wallet_giftcard_sharp), label: 'Wish'),
          ]

      ),


    );
  }
}
