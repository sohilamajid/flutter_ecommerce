import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/ecommerce/core/utils/app_validation.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/widgets/custom_bottom.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_iti/widgets/custom_button.dart';
import 'package:flutter_iti/const.dart';
import 'custom_text_field.dart';

class BottomContainer extends StatelessWidget {
  const BottomContainer({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        height: 400.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomTextField(
              validator: (value) => AppValidation.validateEmail(value),
              controller: emailController,
              label: "Email Address",
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 30.h),
            CustomTextField(
              validator: (value) => AppValidation.validatePassword(value),
              controller: passwordController,
              label: "Password",
              isPassword: true,
            ),
            SizedBox(height: 40.h),
            BlocConsumer<AuthCubit, AuthState>(
              listenWhen:
                  (previous, current) =>
                      current is AuthSuccess || current is AuthFailure,
              listener: (context, state) {
                if (state is AuthSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Welcome ${state.user!.email!}')),);
                    Navigator.pushReplacementNamed(context,'/home');
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text((state as AuthFailure).errorMessage),
                    ),
                  );
                }
              },
              builder: (context, state) {
                return CustomButton(
                  onTap: () {
                    context.read<AuthCubit>().login(
                      emailController.text,
                      passwordController.text,
                    );
                  },
                  text: "Login",
                  color: AppColors.purpleColor,
                  width: 350.w,
                );
              },
            ),
            const Spacer(),
            CustomBottom(
              ques: "Dont have account?",
              text: "Sign Up",
              onTap: () => Navigator.pushReplacementNamed(context, '/signup'),
            ),
          ],
        ),
      ),
    );
  }
}
