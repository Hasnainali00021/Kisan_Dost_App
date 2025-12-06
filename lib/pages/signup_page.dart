import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';
import 'package:kisan_dost_app/routes/app_routes.dart';
import 'package:kisan_dost_app/widgets/rounded_text_field.dart';
import 'package:kisan_dost_app/widgets/reusable_outlined_button.dart';
import 'package:kisan_dost_app/widgets/social_login_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top,
            ),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top section with back arrow and logo
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 12.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.black87,
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Center(
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/images/Kisan-Dost.png',
                                height: 75,
                              ),
                              const SizedBox(height: 25),
                              const Text(
                                'Create Your Account',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 15),
                              const Text(
                                'Join Kisan Dost and get daily mandi updates',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Green container with form
                  Expanded(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(48),
                          topRight: Radius.circular(48),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24.0,
                          vertical: 20.0,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Indicator bar
                            Container(
                              width: 60,
                              height: 5,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),

                            const SizedBox(height: 18),

                            // Full Name field
                            RoundedTextField(
                              controller: _nameController,
                              hintText: 'Full Name',
                              prefixIcon: Icons.person_outline,
                              keyboardType: TextInputType.name,
                              showPrefixCircle: false,
                            ),

                            const SizedBox(height: 12),

                            // Email Address field
                            RoundedTextField(
                              controller: _emailController,
                              hintText: 'Email Address',
                              prefixIcon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              showPrefixCircle: false,
                            ),

                            const SizedBox(height: 12),

                            // Phone Number field
                            RoundedTextField(
                              controller: _phoneController,
                              hintText: 'Phone Number',
                              prefixIcon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                              showPrefixCircle: false,
                            ),

                            const SizedBox(height: 12),

                            // Enter New Password field
                            RoundedTextField(
                              controller: _passwordController,
                              hintText: 'Enter New Password',
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              showPrefixCircle: false,
                            ),

                            const SizedBox(height: 12),

                            // Confirm New Password field
                            RoundedTextField(
                              controller: _confirmController,
                              hintText: 'Confirm New Password',
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              showPrefixCircle: false,
                            ),

                            const SizedBox(height: 18),

                            // Sign Up button
                            ReusableOutlinedButton(
                              text: 'Sign Up',
                              onPressed: () {
                                // Handle sign up
                                // After successful signup, clear auth stack and go to Home
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  AppRoutes.home,
                                  (route) => false,
                                );
                              },
                              borderColor: Colors.white,
                              textColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              fontSize: 18,
                            ),

                            const SizedBox(height: 14),

                            // Social login buttons
                            SocialLoginRow(
                              buttonSize: 50,
                              spacing: 35,
                              onGooglePressed: () {
                                // TODO: Implement Google sign in
                                // Example: authService.signInWithGoogle();
                              },
                              onFacebookPressed: () {
                                // TODO: Implement Facebook sign in
                                // Example: authService.signInWithFacebook();
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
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
