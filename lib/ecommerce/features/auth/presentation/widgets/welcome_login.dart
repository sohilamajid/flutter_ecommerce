import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WelcomeLogin extends StatelessWidget {
  final String? image;
  final String text;
  final String desc;
  final Color? color;
  const WelcomeLogin({
    super.key,
    this.image,
    required this.text,
    required this.desc,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (image != null && image!.isNotEmpty)
          Center(
            child: Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(image!)),
              ),
            ),
          ),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26.sp,
            fontWeight: FontWeight.bold,
            color: color ?? Colors.white,
          ),
        ),
        SizedBox(height: 5.h),
        Text(
          desc,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20.sp, color: color ?? Colors.white),
        ),
      ],
    );
  }
}
