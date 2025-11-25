import 'package:flutter/material.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottom extends StatelessWidget {
  final void Function()? onTap ;
  final String ques;
  final String? text ;
  const CustomBottom({
    super.key, this.onTap, this.text, required this.ques,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          ques,
          style: TextStyle(
            fontSize: 16.sp,
            color: AppColors.purpleColor,
          ),
        ),
        const Spacer(),
        const Icon(Icons.arrow_right_outlined,
            size: 40, color: Colors.black),
        InkWell(
          onTap: onTap ,
          child: Text(
            text!,
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.purpleColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}