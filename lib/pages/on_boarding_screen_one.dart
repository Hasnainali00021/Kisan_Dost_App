import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';
import 'package:kisan_dost_app/routes/app_routes.dart';
import 'package:lottie/lottie.dart';

class OnBoardingScreenOne extends StatelessWidget {
  const OnBoardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
          child: Column(
            children: [
              // Large illustration / image placeholder
              // Lottie animation from assets
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.42,
                width: double.infinity,
                child: Center(
                  child: Lottie.asset(
                    'assets/animations/agriculture.json',
                    width: MediaQuery.of(context).size.width * 0.7,
                    fit: BoxFit.contain,
                    repeat: true,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // Title
              Text(
                'Latest Mandi Rates',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 8),

              // Subtitle
              Text(
                'Stay updated with daily crop and commodity prices.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black45),
              ),

              const SizedBox(height: 100),

              // Progress indicator (small pill + dot)
              _OnboardingProgress(primary: AppColors.primary),

              const SizedBox(height: 100),

              // Bottom actions: Skip + Next FAB
              Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(
                      context,
                    ).pushReplacementNamed(AppRoutes.welcome),
                    child: const Text(
                      'Skip',
                      style: TextStyle(fontSize: 14, color: Colors.black45),
                    ),
                  ),
                  const Spacer(),
                  FloatingActionButton(
                    backgroundColor: AppColors.primary,
                    onPressed: () => Navigator.of(
                      context,
                    ).pushReplacementNamed(AppRoutes.onboardingTwo),
                    child: const Icon(Icons.arrow_forward, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingProgress extends StatelessWidget {
  const _OnboardingProgress({required this.primary});

  final Color primary;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // pill
          Container(
            width: 38,
            height: 7,
            decoration: BoxDecoration(
              color: primary,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(width: 8),
          // inactive dot
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: Colors.black12,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
