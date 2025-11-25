import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:introduction_screen/introduction_screen.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 100.0),
          child: IntroductionScreen(
            pages: [
              PageViewModel(
                image: Center(
                  child: Image.asset('assets/images/Onboarding1.png', height: 250.h),
                ),
                titleWidget: Text(
                  "Various Collections Of The Latest Products",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                bodyWidget: Text(
                  "Discover our products and enjoy shopping!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22.sp,
                    color: Colors.grey,
                  ),
                ),
              ),
              PageViewModel(
                image: Center(
                  child:Image.asset('assets/images/Onboarding2.png', height: 250.h),
                ),
                titleWidget: Text("Complete Collection Of Colors And Sizes" ,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.bold,
                ),),
                bodyWidget: Text("Discover our products and enjoy shopping!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                  fontSize: 22.sp,
                  color: Colors.grey,
                ),),
              ),
              PageViewModel(
                image: Center(
                  child:Image.asset('assets/images/Onboarding3.png', height: 250.h),
                ),
                titleWidget: Text("Find The Most Suitable Outfit For You" ,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.bold,
                ),),
                bodyWidget: Text("Discover our products and enjoy shopping!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                  fontSize: 22.sp,
                  color: Colors.grey,
                ),),
              ),
            ],
            onDone: () {
              Navigator.pushNamed(context, '/welcome');
            },
            showSkipButton: true,
            skip:  Text('Skip', style: TextStyle(fontWeight: FontWeight.w600,color: Theme.of(context).textTheme.bodyMedium!.color)),
            next:  Icon(Icons.arrow_forward,color: Theme.of(context).textTheme.bodyMedium!.color),
            done:  Text('Done', style: TextStyle(fontWeight: FontWeight.w600,color: Theme.of(context).textTheme.bodyMedium!.color)),
            dotsDecorator: DotsDecorator(
              activeColor: Theme.of(context).primaryColor,
              size: const Size.square(10.0),
              activeSize: const Size(20.0, 10.0),
              activeShape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
            ),
          ),
        ),
        ),
    );
  }
}
