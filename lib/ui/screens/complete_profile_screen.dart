import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:live_ecomm_app/ui/screens/main_bottom_nav_bar.dart';
import 'package:live_ecomm_app/ui/widgets/app_textfield_widgets.dart';

import '../utils/app_colors.dart';
import '../widgets/app_elevated_button.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: Column(

              children: [
                SizedBox(height: 46,),
                SvgPicture.asset('assets/images/crafty_bay_logo.svg', width: 120, fit: BoxFit.scaleDown,),
                SizedBox(height: 16,),
                Text('Complete Profile',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Colors.black54
                  ),
                ),
                SizedBox(height: 8,),
                Text('Get started with us with your details',
                    style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFFa6a6a6),
                        letterSpacing: 0.5
                    )
                ),
                SizedBox(height: 16,),
                AppTextFieldWidget(controller1: TextEditingController(), hintText1: 'First Name'),
                SizedBox(height: 8,),
                AppTextFieldWidget(controller1: TextEditingController(), hintText1: 'Last Name'),
                SizedBox(height: 8,),
                AppTextFieldWidget(controller1: TextEditingController(), hintText1: 'Mobile'),
                SizedBox(height: 8,),
                AppTextFieldWidget(controller1: TextEditingController(), hintText1: 'City'),
                SizedBox(height: 8,),
                AppTextFieldWidget(
                  controller1: TextEditingController(),
                  hintText1: 'Shipping Address',
                  maxLines: 4,
                ),
                SizedBox(height: 16,),

                AppElevatedButton(
                  onTap1: (){

                    Navigator.pushAndRemoveUntil(
                        context, MaterialPageRoute(builder: (context)=> MainBottomNavBar()), (route) => false);

                  },
                  text1: 'Complete',
                ),

                SizedBox(height: 16,),


              ],
            ),
          ),
        ),
      ),
    );
  }
}
