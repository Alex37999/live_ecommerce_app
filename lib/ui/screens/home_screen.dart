import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:live_ecomm_app/ui/utils/app_colors.dart';

import '../widgets/category_item_widget.dart';
import '../widgets/home/home_banner_slider.dart';
import '../widgets/home/section_header.dart';
import '../widgets/product_item_preview_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  //final CarouselController _carouselCtrl = CarouselController();
  final CarouselSliderController _carouselCtrl = CarouselSliderController();

  //int _currentSelectedIndex = 0 ;
  final ValueNotifier<int> _currentSelectedIndex = ValueNotifier(0);  //reactive programming


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SvgPicture.asset('images/logo_nav.svg'),
        actions: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey.shade200,
            child: Icon(Icons.person_sharp, size: 18, color: Colors.grey.shade700,),
          ),

          SizedBox(width: 5),

          InkWell(
            onTap: (){},
            radius: 16,
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade200,
              child: Icon(Icons.call, size: 18, color: Colors.grey.shade700,),
            ),
          ),

          SizedBox(width: 5),

          GestureDetector(
            onTap: () {},
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade200,
              child: Icon(Icons.notifications_active, size: 18, color: Colors.grey.shade700,),
            ),
          ),

          SizedBox(width: 5),

        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.grey
                    )
                  )
                ),
              ),
              SizedBox(height: 16,),

              /*
              the below code snippet was copied from Readme section of the package

              carousel_slider: ^4.2.1

               */

              HomeBannerSlider(carouselCtrl: _carouselCtrl, currentSelectedIndex: _currentSelectedIndex),

              SectionHeader(headerName: 'Categories', onTapSeeAll: (){},),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(

                  children: [

                    CategoryItemWidget(
                      categoryItemName: 'Electronics',
                      icon: Icons.computer,
                      onTap: () {},
                    ),
                    CategoryItemWidget(
                      categoryItemName: 'Tools',
                      icon: Icons.business_center_outlined,
                      onTap: () {},
                    ),
                    CategoryItemWidget(
                      categoryItemName: 'Electronics',
                      icon: Icons.computer,
                      onTap: () {},
                    ),
                    CategoryItemWidget(
                      categoryItemName: 'Tools',
                      icon: Icons.business_center_outlined,
                      onTap: () {},
                    ),
                    CategoryItemWidget(
                      categoryItemName: 'Electronics',
                      icon: Icons.computer,
                      onTap: () {},
                    ),
                    CategoryItemWidget(
                      categoryItemName: 'Tools',
                      icon: Icons.business_center_outlined,
                      onTap: () {},
                    ),
                    CategoryItemWidget(
                      categoryItemName: 'Electronics',
                      icon: Icons.computer,
                      onTap: () {},
                    ),

                  ],

                ),
              ),

              SizedBox(height: 16,),

              SectionHeader(headerName: 'Popular', onTapSeeAll: (){},),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                  ],
                ),
              ),

              SizedBox(height: 16,),

              SectionHeader(headerName: 'Special', onTapSeeAll: (){},),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                  ],
                ),
              ),

              SizedBox(height: 16,),

              SectionHeader(headerName: 'New', onTapSeeAll: (){},),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                    ProductItemPreviewCard(),
                  ],
                ),
              ),

              //ended

            ],
          ),
        ),
      )
    );
  }
}








