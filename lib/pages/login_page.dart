import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';
import 'package:kisan_dost_app/routes/app_routes.dart';
import 'package:kisan_dost_app/widgets/rounded_text_field.dart';
import 'package:kisan_dost_app/widgets/reusable_outlined_button.dart';
import 'package:kisan_dost_app/widgets/social_login_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  // Password toggle moved into `RoundedTextField`; remove local state.

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          // let the page still expand to full screen when content is small
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.vertical,
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  const SizedBox(height: 18),
                  // back arrow
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: Icon(Icons.arrow_back, color: AppColors.primary),
                    ),
                  ),

                  // Logo
                  Center(
                    child: Image.asset(
                      'assets/images/Kisan-Dost.png',
                      width: 140,
                      height: 90,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Title
                  Text(
                    'Login to Continue',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 8),
                  Text(
                    'Access your mandi rates and alerts anytime.',
                    style: TextStyle(fontSize: 13, color: Colors.black45),
                  ),

                  const Spacer(),

                  // Green bottom container (inline; not reused)
                  Container(
                    width: double.infinity,
                    height: size.height * 0.55,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(48),
                        topRight: Radius.circular(48),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22.0,
                        vertical: 18.0,
                      ),
                      child: Column(
                        children: [
                          // indicator
                          Container(
                            width: 60,
                            height: 5,
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          const SizedBox(height: 18),

                          // Email field (reusable)
                          RoundedTextField(
                            controller: _emailController,
                            hintText: 'Email Address',
                            prefixIcon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            showPrefixCircle: true,
                          ),

                          const SizedBox(height: 14),

                          // Password field (reusable)
                          RoundedTextField(
                            controller: _passwordController,
                            hintText: 'Password',
                            prefixIcon: Icons.lock_outline,
                            isPassword: true,
                            showPrefixCircle: true,
                          ),

                          const SizedBox(height: 20),

                          // Log In button (reusable)
                          ReusableOutlinedButton(
                            text: 'Log In',
                            onPressed: () => Navigator.of(
                              context,
                            ).pushReplacementNamed(AppRoutes.home),
                            borderColor: AppColors.background.withOpacity(0.9),
                            textColor: AppColors.background,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            fontSize: 18,
                          ),

                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: () => Navigator.of(
                              context,
                            ).pushNamed(AppRoutes.forgetPassword),
                            child: const Text(
                              'Forgot Password',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),

                          const SizedBox(height: 6),

                          // Social login buttons
                          SocialLoginRow(
                            buttonSize: 54,
                            spacing: 30,
                            onGooglePressed: () {
                              // TODO: Implement Google sign in
                              // Example: authService.signInWithGoogle();
                            },
                            onFacebookPressed: () {
                              // TODO: Implement Facebook sign in
                              // Example: authService.signInWithFacebook();
                            },
                          ),

                          const Spacer(),

                          // Create account text
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Don't Have an Account? ",
                                  style: TextStyle(color: Colors.white70),
                                ),
                                GestureDetector(
                                  onTap: () => Navigator.of(
                                    context,
                                  ).pushNamed(AppRoutes.signup),
                                  child: const Text(
                                    'Create Account',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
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
