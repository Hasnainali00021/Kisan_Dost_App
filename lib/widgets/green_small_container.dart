import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';

class GreenSmallContainer extends StatelessWidget {
  final Widget child;

  const GreenSmallContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Color(0xFF4CAF50),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          // Small indicator bar at top
          Container(
            width: 60,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 20),
          // Original child content
          child,
        ],
      ),
    );
  }
}
