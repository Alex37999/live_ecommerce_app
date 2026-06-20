import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:live_ecomm_app/ui/screens/verify_otp_screen.dart';

import '../utils/app_colors.dart';
import '../widgets/app_elevated_button.dart';
import '../widgets/app_textfield_widgets.dart';

class emailAuthScreen extends StatefulWidget {
  const emailAuthScreen({super.key});

  @override
  State<emailAuthScreen> createState() => _emailAuthScreenState();
}

class _emailAuthScreenState extends State<emailAuthScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(

              children: [
                SizedBox(height: 46,),
                SvgPicture.asset('assets/images/crafty_bay_logo.svg', width: 120, fit: BoxFit.scaleDown,),
                SizedBox(height: 16,),
                Text('Welcome Back',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54
                  ),
                ),
                SizedBox(height: 8,),
                Text('Please enter your email address',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFFa6a6a6),
                      letterSpacing: 0.5
                    )
                ),
                SizedBox(height: 16,),
                AppTextFieldWidget(
                  controller1: TextEditingController(),
                  hintText1: 'Email',
                ),
                SizedBox(height: 16,),
                AppElevatedButton(
                  onTap1: (){

                    Navigator.push(context, MaterialPageRoute(builder: (context) => VerifyOtpScreen()));

                  },
                  text1: 'Next',
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}




