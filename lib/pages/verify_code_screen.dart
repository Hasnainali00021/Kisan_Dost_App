import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';
import 'package:kisan_dost_app/widgets/reusable_outlined_button.dart';
import 'package:lottie/lottie.dart';
import 'package:kisan_dost_app/routes/app_routes.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/green_small_container.dart';
import '../widgets/text_forget_password_screens.dart';
import '../widgets/code_input_field.dart';

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Forgot Password'),
      backgroundColor: AppColors.backgroundLight,
      body: Column(
        children: [
          // Upper section with animation + title and subtitle
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 18),
                  // Lottie animation
                  Lottie.asset(
                    'assets/animations/password.json',
                    width: 250,
                    height: 250,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 6),

                  // Reusable centered header for title + subtitle
                  const TextForgetPasswordScreens(
                    title: 'Verify Your Code',
                    subtitle:
                        'Enter the 4-digit code we sent to your email to proceed.',
                  ),
                ],
              ),
            ),
          ),

          // Bottom green container with code inputs and button
          GreenSmallContainer(
            child: Column(
              children: [
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                    4,
                    (index) => CodeInputField(controller: _controllers[index]),
                  ),
                ),
                const SizedBox(height: 24),
                ReusableOutlinedButton(
                  text: 'Verify',
                  onPressed: () {
                    // Navigate to set new password screen using named route
                    Navigator.of(context).pushNamed(AppRoutes.setNewPassword);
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
