import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:live_ecomm_app/ui/screens/complete_profile_screen.dart';
import 'package:live_ecomm_app/ui/utils/app_colors.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../widgets/app_elevated_button.dart';
import '../widgets/app_textfield_widgets.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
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
                Text('Enter OTP Code',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Colors.black54
                  ),
                ),
                SizedBox(height: 8,),
                Text('A 4-digit number has been sent to your email',
                    style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFFa6a6a6),
                        letterSpacing: 0.5
                    )
                ),
                SizedBox(height: 16,),

                //Below code snippet was collected from the "Read me" section of the "pin_code_field"
                // documentation from pub.dev

                PinCodeTextField(
                  length: 4,
                  obscureText: false,
                  animationType: AnimationType.fade,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(8),
                    fieldHeight: 50,
                    fieldWidth: 40,
                    activeFillColor: Colors.white,
                    inactiveFillColor: Colors.white,
                    selectedFillColor: Colors.white,
                    selectedColor: AppColors.primaryColor
                  ),
                  animationDuration: Duration(milliseconds: 300),
                  backgroundColor: Colors.transparent,
                  enableActiveFill: true,

                  onCompleted: (v) {
                  },
                  onChanged: (value) {

                  },
                  beforeTextPaste: (text) {

                    return true;
                  }, appContext: context,
                ),

                //ended

                SizedBox(height: 16,),
                AppElevatedButton(
                  onTap1: (){

                    Navigator.push(context, MaterialPageRoute(builder: (context) => CompleteProfileScreen()));

                  },
                  text1: 'Next',
                ),

                SizedBox(height: 16,),

                RichText(
                  text: TextSpan(
                      text: 'This code will expire in ',
                      style: TextStyle(color: Colors.grey),
                      children: [
                        TextSpan(
                            text: '120s',
                            style: TextStyle(
                                color: AppColors.primaryColor
                            )
                        ),
                      ]
                  ),

                ),

                SizedBox(height: 16,),

                TextButton(
                    onPressed: () {},
                    child: Text('Resend Code')
                )


              ],
            ),
          ),
        ),
      ),
    );
  }
}
