import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class AppTextFieldWidget extends StatelessWidget {
  const AppTextFieldWidget({
    super.key, required this.controller1, required this.hintText1, this.maxLines,
  });

  final TextEditingController controller1 ;
  final String hintText1 ;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller1,
      maxLines: maxLines ?? 1 ,
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        hintText: hintText1,
        border: OutlineInputBorder(
            borderSide: BorderSide(
                color: AppColors.primaryColor
            )
        ),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: AppColors.primaryColor
            )
        ),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: AppColors.primaryColor
            )
        ),
      ),



    );
  }
}