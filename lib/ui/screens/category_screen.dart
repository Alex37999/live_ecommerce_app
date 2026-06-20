import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:live_ecomm_app/ui/widgets/category_item_widget.dart';

import '../getx/bottom_nav_controller.dart';

class ProductCategoryScreen extends StatefulWidget {
  const ProductCategoryScreen({super.key});

  @override
  State<ProductCategoryScreen> createState() => _ProductCategoryScreenState();
}

class _ProductCategoryScreenState extends State<ProductCategoryScreen> {

  BottomNavigationController controller = Get.put(BottomNavigationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        leading: IconButton(
            onPressed: (){
              controller.changeIndex(0);
            },
            icon: Icon(Icons.arrow_back_ios, color: Colors.black54,)
        ),
        elevation: 2,
        backgroundColor: Colors.white,
        title: Text('Categories', style: TextStyle(color: Colors.black),),
      ),

      body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4
          ),
          itemCount: 10,
          itemBuilder: (context, index) {
            return CategoryItemWidget(
                categoryItemName: 'Android',
                icon: Icons.adb,
                onTap: () {}
            );
          } ,
      ),


    );
  }
}
