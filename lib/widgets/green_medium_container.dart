import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';

/// A reusable green rounded top container used on welcome/onboarding screens.
class GreenMediumContainer extends StatelessWidget {
  const GreenMediumContainer({super.key, this.child, this.height});

  final Widget? child;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final double containerHeight =
        height ?? MediaQuery.of(context).size.height * 0.38;
    return Container(
      height: containerHeight,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(48),
          topRight: Radius.circular(48),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 18.0),
        child: Column(
          children: [
            // small indicator bar
            Container(
              width: 70,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(height: 14),
            // content
            if (child != null) Expanded(child: child!),
          ],
        ),
      ),
    );
  }
}
