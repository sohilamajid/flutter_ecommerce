import 'package:flutter/material.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    _navigateAfterSplash();
    super.initState();
  }
  void _navigateAfterSplash() async {
    await Future.delayed(const Duration(seconds: 3)); // splash delay

    final prefs = await SharedPreferences.getInstance();

    // check if onboarding was shown
    final bool? onBoardingSeen = prefs.getBool("onBoarding");

    if (onBoardingSeen == null || onBoardingSeen == false) {
      // First time => show onboarding
      Navigator.pushReplacementNamed(context, '/onboarding');
    } else {
      // Already seen onboarding => check token
      final token = prefs.getString("token");
      if (token != null && token.isNotEmpty) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        Navigator.pushReplacementNamed(context, '/login');
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.purpleColor,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 200.w,
                height: 200.h,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage("assets/images/ecommerce-logo.png"))
                ),
              ),
              Text("Kutuku" , style: TextStyle(
                fontSize: 30.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.pinkColor
              ),),
              Text("Any shopping just from home" , style: TextStyle(
                  fontSize: 20.sp,
                  color: AppColors.pinkColor
              ),),
            ],
          ),
        ),
      ),
    );
  }
}
