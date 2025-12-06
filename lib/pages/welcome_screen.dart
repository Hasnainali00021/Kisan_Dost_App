import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';
import 'package:kisan_dost_app/routes/app_routes.dart';
import 'package:kisan_dost_app/widgets/green_medium_container.dart';
import 'package:kisan_dost_app/widgets/reusable_outlined_button.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  // 0 = Urdu (disabled), 1 = English (selectable)
  int _selectedLanguage = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),
            // Logo
            Center(
              child: Image.asset(
                'assets/images/Kisan-Dost.png',
                width: 180,
                height: 120,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 70),

            // Title
            Text(
              'Welcome to Kisan Dost',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 60),
            Text(
              'Your mandi rates companion',
              style: TextStyle(fontSize: 14, color: Colors.black45),
            ),

            const Spacer(),

            // Language row (icon + radios)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Row(
                children: [
                  const Icon(Icons.language, color: Colors.black54),
                  const SizedBox(width: 10),
                  const Text(
                    'Language',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Text(
                        'Urdu',
                        style: TextStyle(color: Colors.black54),
                      ),
                      const SizedBox(width: 6),
                      // Urdu is intentionally disabled / unselectable
                      Radio<int>(
                        value: 0,
                        groupValue: _selectedLanguage,
                        onChanged: null,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'English',
                        style: TextStyle(color: Colors.black54),
                      ),
                      const SizedBox(width: 6),
                      Radio<int>(
                        value: 1,
                        groupValue: _selectedLanguage,
                        activeColor: AppColors.primary,
                        onChanged: (val) {
                          if (val == null) return;
                          setState(() {
                            _selectedLanguage = val;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Green bottom container
            GreenMediumContainer(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Login (reusable outlined)
                  ReusableOutlinedButton(
                    text: 'Login',
                    onPressed: () => Navigator.of(
                      context,
                    ).pushReplacementNamed(AppRoutes.login),
                    borderColor: AppColors.background,
                    textColor: AppColors.background,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    fontSize: 18,
                  ),

                  const SizedBox(height: 14),

                  // Create Account (white pill)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.signup),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.background,
                        foregroundColor: AppColors.primaryDark,
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Create Account',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Continue as Guest
                  GestureDetector(
                    onTap: () => Navigator.of(
                      context,
                    ).pushReplacementNamed(AppRoutes.login),
                    child: Text(
                      'Continue as Guest',
                      style: TextStyle(
                        color: AppColors.background.withOpacity(0.95),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
