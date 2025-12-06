// File: screens/forgot_password_screen.dart

import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';
import 'package:kisan_dost_app/widgets/reusable_outlined_button.dart';
import 'package:kisan_dost_app/widgets/rounded_text_field.dart';
import 'package:kisan_dost_app/widgets/text_forget_password_screens.dart';
import 'package:kisan_dost_app/routes/app_routes.dart';
import 'package:lottie/lottie.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/green_small_container.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const CustomAppBar(title: 'Forgot Password'),
      body: Column(
        children: [
          // Upper section with animation, title and subtitle
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                // move children slightly toward the top so the animation sits a bit higher
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  // Lottie animation (slightly higher)
                  Lottie.asset(
                    'assets/animations/password.json',
                    width: 250,
                    height: 250,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 10),

                  TextForgetPasswordScreens(
                    title: "Forgot Your Password?",
                    subtitle:
                        "Don't worry, we'll help you reset it. Enter your email to \n get started.",
                  ),
                ],
              ),
            ),
          ),

          // Bottom green container with input and button (unchanged layout)
          GreenSmallContainer(
            child: Column(
              children: [
                const SizedBox(height: 8),
                const RoundedTextField(
                  hintText: 'Email Address',
                  prefixIcon: Icons.email_outlined,
                  showPrefixCircle: false,
                ),
                const SizedBox(height: 16),
                ReusableOutlinedButton(
                  text: 'Send Request',
                  onPressed: () {
                    // Navigate to verify code screen using named route
                    Navigator.of(context).pushNamed(AppRoutes.verifyCode);
                  },
                  borderColor: Colors.white,
                  textColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  fontSize: 18,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
