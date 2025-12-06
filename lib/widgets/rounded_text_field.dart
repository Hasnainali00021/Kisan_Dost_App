import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kisan_dost_app/theme/app_colors.dart';

/// Rounded text field styled as a white pill with an optional circular icon on the left.
class RoundedTextField extends StatefulWidget {
  const RoundedTextField({
    super.key,
    this.controller,
    this.hintText,
    this.prefixIcon,
    this.keyboardType,
    this.isPassword = false,
    this.onChanged,
    this.showPrefixCircle = true,
  });

  final TextEditingController? controller;
  final String? hintText;
  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final bool isPassword;
  final ValueChanged<String>? onChanged;
  final bool showPrefixCircle;

  @override
  State<RoundedTextField> createState() => _RoundedTextFieldState();
}

class _RoundedTextFieldState extends State<RoundedTextField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Row(
        children: [
          if (widget.prefixIcon != null) ...[
            const SizedBox(width: 16),
            Icon(widget.prefixIcon, color: Colors.black54, size: 20),
            const SizedBox(width: 12),
          ] else
            const SizedBox(width: 16),

          Expanded(
            child: TextField(
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              obscureText: _obscure,
              onChanged: widget.onChanged,
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: TextStyle(fontSize: 12),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
              ),
            ),
          ),

          if (widget.isPassword)
            GestureDetector(
              onTap: () => setState(() => _obscure = !_obscure),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: SvgPicture.asset(
                  'assets/icons/eye.svg',
                  width: 15,
                  height: 15,
                  color: Colors.black45,
                ),
              ),
            )
          else
            const SizedBox(width: 12),
        ],
      ),
    );
  }
}
