import 'package:flutter/material.dart';
import 'package:live_ecomm_app/ui/screens/email_auth_screen.dart';
import 'package:live_ecomm_app/ui/screens/main_bottom_nav_bar.dart';
import 'package:live_ecomm_app/ui/screens/splash_screen.dart';

void main() {
  runApp(const CraftyBayApp());
}

class CraftyBayApp extends StatelessWidget {
  const CraftyBayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      //home: emailAuthScreen(),
      home: MainBottomNavBar()


    );
  }
}





