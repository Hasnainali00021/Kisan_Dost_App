import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';
import 'package:lottie/lottie.dart';
import 'package:kisan_dost_app/routes/app_routes.dart';
import 'package:kisan_dost_app/widgets/reusable_outlined_button.dart';
import 'package:kisan_dost_app/widgets/rounded_text_field.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/green_small_container.dart';
import '../widgets/text_forget_password_screens.dart';

class SetNewPasswordScreen extends StatefulWidget {
  const SetNewPasswordScreen({super.key});

  @override
  State<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends State<SetNewPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Forgot Password'),
      backgroundColor: AppColors.backgroundLight,
      body: Column(
        children: [
          // Upper section with animation and centered title/subtitle
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  // Lottie success tick animation
                  Lottie.asset(
                    'assets/animations/password_tick.json',
                    width: 250,
                    height: 250,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 10),
                  const TextForgetPasswordScreens(
                    title: 'Set Your New Password',
                    subtitle:
                        'Enter a strong password to secure your account and continue.',
                  ),
                ],
              ),
            ),
          ),

          // Bottom green container with password inputs and button
          GreenSmallContainer(
            child: Column(
              children: [
                const SizedBox(height: 8),
                RoundedTextField(
                  hintText: 'Password',
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  controller: _passwordController,
                ),
                const SizedBox(height: 16),
                RoundedTextField(
                  hintText: 'Confirm Password',
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                  controller: _confirmPasswordController,
                ),
                const SizedBox(height: 16),
                ReusableOutlinedButton(
                  text: 'Continue',
                  onPressed: () {
                    // Validate passwords match
                    if (_passwordController.text ==
                        _confirmPasswordController.text) {
                      // Navigate to success screen and replace this route
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.success);
                    } else {
                      // Show error message
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Passwords do not match'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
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
