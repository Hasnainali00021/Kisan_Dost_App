import 'package:flutter/material.dart';

/// Social login provider types
enum SocialProvider { google, facebook }

/// Reusable social login button widget
///
/// This widget provides a consistent UI for social login buttons
/// and makes it easy to integrate backend authentication later.
///
/// Usage:
/// ```dart
/// SocialLoginButton(
///   provider: SocialProvider.google,
///   onPressed: () async {
///     // Call your backend authentication service
///     await authService.signInWithGoogle();
///   },
/// )
/// ```
class SocialLoginButton extends StatelessWidget {
  /// The social provider (Google or Facebook)
  final SocialProvider provider;

  /// Callback function when button is pressed
  /// Use this to handle authentication with your backend
  final VoidCallback onPressed;

  /// Size of the button (width and height)
  final double size;

  /// Padding inside the button
  final double padding;

  /// Whether the button is in loading state
  final bool isLoading;

  const SocialLoginButton({
    super.key,
    required this.provider,
    required this.onPressed,
    this.size = 50,
    this.padding = 12.0,
    this.isLoading = false,
  });

  /// Get the asset path based on provider
  String get _assetPath {
    switch (provider) {
      case SocialProvider.google:
        return 'assets/images/google.png';
      case SocialProvider.facebook:
        return 'assets/images/facebook.png';
    }
  }

  /// Get the provider name for accessibility
  String get _providerName {
    switch (provider) {
      case SocialProvider.google:
        return 'Google';
      case SocialProvider.facebook:
        return 'Facebook';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: isLoading
              ? []
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: isLoading
            ? Padding(
                padding: EdgeInsets.all(padding + 4),
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    provider == SocialProvider.google
                        ? const Color(0xFF4285F4)
                        : const Color(0xFF1877F2),
                  ),
                ),
              )
            : Padding(
                padding: EdgeInsets.all(padding),
                child: Image.asset(
                  _assetPath,
                  fit: BoxFit.contain,
                  semanticLabel: 'Sign in with $_providerName',
                ),
              ),
      ),
    );
  }
}

/// Row widget containing both Google and Facebook login buttons
///
/// This is a convenience widget that displays both social login options
/// with consistent spacing and alignment.
///
/// Usage:
/// ```dart
/// SocialLoginRow(
///   onGooglePressed: () async {
///     await authService.signInWithGoogle();
///   },
///   onFacebookPressed: () async {
///     await authService.signInWithFacebook();
///   },
/// )
/// ```
class SocialLoginRow extends StatelessWidget {
  /// Callback for Google login
  final VoidCallback onGooglePressed;

  /// Callback for Facebook login
  final VoidCallback onFacebookPressed;

  /// Size of each button
  final double buttonSize;

  /// Spacing between buttons
  final double spacing;

  /// Whether buttons are in loading state
  final bool isLoading;

  const SocialLoginRow({
    super.key,
    required this.onGooglePressed,
    required this.onFacebookPressed,
    this.buttonSize = 50,
    this.spacing = 20,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SocialLoginButton(
          provider: SocialProvider.google,
          onPressed: onGooglePressed,
          size: buttonSize,
          isLoading: isLoading,
        ),
        SizedBox(width: spacing),
        SocialLoginButton(
          provider: SocialProvider.facebook,
          onPressed: onFacebookPressed,
          size: buttonSize,
          isLoading: isLoading,
        ),
      ],
    );
  }
}
