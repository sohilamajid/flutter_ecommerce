import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_iti/ecommerce/core/utils/app_validation.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/cubit/signup_cubit.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/cubit/signup_state.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/widgets/custom_bottom.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/widgets/welcome_login.dart';
import 'package:flutter_iti/widgets/custom_app_bar.dart';
import 'package:flutter_iti/widgets/custom_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../widgets/social_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(isCenter: false),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  WelcomeLogin(
                    text: "Register",
                    desc: "Create your new account!",
                    color: AppColors.purpleColor,
                  ),
                  SizedBox(height: 40.h),
                  CustomTextField(
                    validator: (value) => AppValidation.validateUsername(value),
                    controller: nameController,
                    label: "Full Name",
                  ),
                  SizedBox(height: 30.h),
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
                  BlocConsumer<SignUpCubit, SignUpState>(
                    listenWhen:
                        (previous, current) =>
                            current is SignUpSuccess ||
                            current is SignUpFailure,
                    listener: (context, state) {
                      if (state is SignUpSuccess) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Account Created!!')),
                        );
                        Navigator.pushReplacementNamed(context, '/login');
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              (state as SignUpFailure).errorMessage,
                            ),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      return CustomButton(
                        onTap: () {
                          context.read<SignUpCubit>().signup(
                            emailController.text,
                            passwordController.text,
                          );
                        },
                        text: "Sign Up",
                        color: AppColors.purpleColor,
                        width: 360.w,
                      );
                    },
                  ),
                  SizedBox(height: 20.h),
                  Divider(),
                  Center(
                    child: Text(
                      "Or continue with",
                      style: TextStyle(
                        color: AppColors.purpleColor,
                        fontSize: 20.sp,
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SocialButton(
                            text: "Facebook",
                            icon: FontAwesomeIcons.facebook,
                            color: Color(0xFF23468a),
                          ),
                          SizedBox(width: 20.w),
                          const SocialButton(
                            text: "Google",
                            icon: FontAwesomeIcons.google,
                            color: Color(0xFFe05a59),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      CustomBottom(
                        ques: "Already have an account?",
                        text: "Login",
                        onTap:
                            () => Navigator.pushReplacementNamed(
                              context,
                              '/login',
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
