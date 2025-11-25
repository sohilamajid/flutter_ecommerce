import 'package:flutter/material.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_iti/widgets/custom_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          width: 390.w,
          height: 844.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/welcome.jpg',
                  height: 170.h,
                  width: 250.w,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(height: 30.h),
              const Text(
                'Welcome to Kutuku',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10.h),
              const Text(
                'Your favorite shopping app',
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 60.h),
              CustomButton(
                text: "Sign In",
                color: AppColors.purpleColor,
                width: 330.w,
                onTap: () => Navigator.pushNamed(context, '/login'),
              ),
              SizedBox(height: 20.h),
              CustomButton(
                text: "Sign Up",
                color: AppColors.purpleColor,
                width: 330.w,
                onTap: () => Navigator.pushNamed(context, '/signup'),
              ),
              SizedBox(height: 20.h),
              TextButton(
                onPressed: () {
                 Navigator.pushReplacementNamed(context, '/home');
                },
                child: Text('Skip' , style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold
                ),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
