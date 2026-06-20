import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

class HomeBannerSlider extends StatelessWidget {
  const HomeBannerSlider({
    super.key,
    required CarouselSliderController carouselCtrl,
    required ValueNotifier<int> currentSelectedIndex,
  }) : _carouselCtrl = carouselCtrl, _currentSelectedIndex = currentSelectedIndex;

  final CarouselSliderController _carouselCtrl;
  final ValueNotifier<int> _currentSelectedIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          carouselController: _carouselCtrl ,
          //controller: _carouselCtrl,
          options: CarouselOptions(
            height: 180.0,
            viewportFraction: 1,
            onPageChanged: (index , _) {

              _currentSelectedIndex.value = index ;

            },
          ),
          items: [1,2,3,4,5].map((i) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                    width: MediaQuery.of(context).size.width,
                    margin: EdgeInsets.symmetric(horizontal: 5.0),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text('text $i', style: TextStyle(fontSize: 16.0),)
                );
              },
            );
          }).toList(),
        ),

        SizedBox(height: 4,),

        ValueListenableBuilder(
          valueListenable: _currentSelectedIndex,
          builder: (context, updateValue, _) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for(int i=0 ; i<5 ; i++)
                  Container(
                    margin: EdgeInsets.all(3),
                    height: 12,
                    width: 12,
                    decoration: BoxDecoration(
                        color: i == _currentSelectedIndex.value
                            ? AppColors.primaryColor
                            : null,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: i == _currentSelectedIndex.value
                            ? AppColors.primaryColor
                            : Colors.grey,)
                    ),
                  )
              ],
            );
          },

        ),
      ],
    );
  }
}