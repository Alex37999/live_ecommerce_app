import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class ProductItemPreviewCard extends StatelessWidget {
  const ProductItemPreviewCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8)
      ),
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          Image.asset(
              'assets/images/nike1.png',
              height: 80,
              width: 160,
              fit: BoxFit.cover
          ),

          SizedBox(height: 6,),

          Text(
            'Product Name',
            maxLines: 2,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 13,
              overflow: TextOverflow.ellipsis,
              color: Colors.black54,
              letterSpacing: 0.4,
            ),
          ),

          SizedBox(height: 8),

          Row(

            children: [
              Text('\$500', style: TextStyle(
                  color: AppColors.primaryColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600
              )),
              SizedBox(width: 8),
              Icon(Icons.star, color: Colors.amberAccent, size: 14,),
              Text('4.5', style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w400
              )),
              SizedBox(width: 8),
              GestureDetector(
                  onTap: (){},
                  child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(4)
                      ),
                      child: Icon(Icons.favorite, color: Colors.white, size: 10)
                  )
              )
            ],

          ),

          SizedBox(height: 8),

        ],
      ),
    );
  }
}