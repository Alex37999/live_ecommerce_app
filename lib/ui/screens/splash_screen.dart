import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:live_ecomm_app/ui/utils/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Column(
          children: [
            Spacer(),
            SvgPicture.asset('assets/images/crafty_bay_logo.svg', width: 120, fit: BoxFit.scaleDown,),
            Spacer(),
            CircularProgressIndicator(color: AppColors.primaryColor,),
            SizedBox(height: 16,),
            Text('Version 1.0.0',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.6,

              ),
            ),
            SizedBox(height: 32,)

          ],
        ),
      ),

    );
  }
}
