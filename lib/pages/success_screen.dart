import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';
import 'package:kisan_dost_app/routes/app_routes.dart';

import '../widgets/text_forget_password_screens.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to welcome screen after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      // Clear the auth/reset flow stack and go to welcome
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(AppRoutes.welcome, (route) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Lottie green tick animation
              Lottie.asset(
                'assets/animations/green_tick.json',
                width: 220,
                height: 220,
                repeat: false,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 24),

              // Reusable title + subtitle widget
              const TextForgetPasswordScreens(
                title: "You're All Set",
                subtitle: 'Your Password has been updated. Welcome Back!',
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
