import 'package:flutter/material.dart';

/// Centralized color palette for the app.
/// Adjust these values to match the design system.
class AppColors {
  AppColors._();

  /// Primary brand green (used for buttons, accents)
  static const Color primary = Color(0xFF4CAF50);

  /// Darker variant of primary for elevated surfaces
  static const Color primaryDark = Color(0xFF1E7F34);

  /// Background used on most screens (splash in design looks mostly white)
  static const Color background = Color(0xFFFFFFFF);

  /// Text color that sits on top of primary
  static const Color onPrimary = Color(0xFFFFFFFF);

  /// Neutral text color for dark text on light backgrounds
  static const Color textPrimary = Color(0xFF222222);

  /// Light grey for subtle separators and backgrounds
  static const Color lightGrey = Color(0xFFF2F2F2);

  /// A dedicated light background used for some onboarding screens
  static const Color backgroundLight = Color(0xFFF2F2F2);

  /// Button color alias (usually same as primary but kept explicit)
  static const Color button = primary;
}
