import 'package:flutter/material.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/widgets/bottom_container.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/widgets/welcome_login.dart';
import 'package:flutter_iti/widgets/custom_app_bar.dart';


class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(isCenter: false , color: AppColors.purpleColor,),
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.purpleColor,
        body: Stack(
          children: [
            WelcomeLogin(
              image: "assets/images/ecommerce-logo.png",
              text: "Welcome",
              desc: "Sign in to continue",
            ),
            BottomContainer(
              emailController: emailController,
              passwordController: passwordController,
            ),
          ],
        ),
      ),
    );
  }
}
