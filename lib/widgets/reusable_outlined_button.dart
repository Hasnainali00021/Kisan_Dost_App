import 'package:flutter/material.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';

class ReusableOutlinedButton extends StatelessWidget {
  const ReusableOutlinedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.borderColor = AppColors.background,
    this.textColor = AppColors.background,
    this.padding = const EdgeInsets.symmetric(vertical: 16),
    this.fontSize = 18,
    this.filled = false,
    this.filledColor = AppColors.background,
    this.filledTextColor = AppColors.primary,
  });

  final String text;
  final VoidCallback? onPressed;
  final Color borderColor;
  final Color textColor;
  final EdgeInsetsGeometry padding;
  final double fontSize;
  final bool filled;
  final Color filledColor;
  final Color filledTextColor;

  @override
  Widget build(BuildContext context) {
    if (filled) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: filledColor,
            foregroundColor: filledTextColor,
            padding: padding,
            shape: const StadiumBorder(),
            elevation: 0,
          ),
          child: Text(text, style: TextStyle(fontSize: fontSize)),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: borderColor, width: 2),
          backgroundColor: Colors.transparent,
          foregroundColor: textColor,
          padding: padding,
          shape: const StadiumBorder(),
        ),
        child: Text(text, style: TextStyle(fontSize: fontSize)),
      ),
    );
  }
}
