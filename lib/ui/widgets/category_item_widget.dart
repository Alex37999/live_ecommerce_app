import 'package:flutter/cupertino.dart';

import '../utils/app_colors.dart';

class CategoryItemWidget extends StatelessWidget {
  const CategoryItemWidget({
    super.key, required this.categoryItemName, required this.icon, required this.onTap,
  });

  final String categoryItemName ;
  final IconData icon ;
  final VoidCallback onTap ;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(

                  borderRadius: BorderRadius.circular(8),
                  color: AppColors.primaryColor.withAlpha(80)

              ),

              child: Icon( icon , size: 32, color: AppColors.primaryColor,),
            ),

            SizedBox(height: 6,),

            Text( categoryItemName , style: TextStyle(
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
                color: AppColors.primaryColor
            ),)


          ],
        ),
      ),
    );
  }
}