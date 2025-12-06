import 'package:flutter/material.dart';
import 'package:kisan_dost_app/pages/forget_password_screen.dart';
import 'package:kisan_dost_app/pages/home_page.dart';
import 'package:kisan_dost_app/pages/verify_code_screen.dart';
import 'package:kisan_dost_app/pages/set_new_password_screen.dart';
import 'package:kisan_dost_app/pages/success_screen.dart';
import 'package:kisan_dost_app/pages/login_page.dart';
import 'package:kisan_dost_app/pages/on_boarding_screen_one.dart';
import 'package:kisan_dost_app/pages/on_boarding_screen_two.dart';
import 'package:kisan_dost_app/pages/signup_page.dart';
import 'package:kisan_dost_app/pages/welcome_screen.dart';
import 'package:kisan_dost_app/pages/splash_screen.dart';
import 'package:kisan_dost_app/routes/app_routes.dart';

/// Route generator class to handle all app navigation
class RouteGenerator {
  // Private constructor to prevent instantiation
  RouteGenerator._();

  /// Generates routes based on route settings
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );

      case AppRoutes.onboardingOne:
        return MaterialPageRoute(
          builder: (_) => const OnBoardingScreenOne(),
          settings: settings,
        );

      case AppRoutes.onboardingTwo:
        return MaterialPageRoute(
          builder: (_) => const OnBoardingScreenTwo(),
          settings: settings,
        );

      case AppRoutes.welcome:
        return MaterialPageRoute(
          builder: (_) => const WelcomeScreen(),
          settings: settings,
        );

      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
          settings: settings,
        );

      case AppRoutes.signup:
        return MaterialPageRoute(
          builder: (_) => const SignupPage(),
          settings: settings,
        );

      case AppRoutes.forgetPassword:
        return MaterialPageRoute(
          builder: (_) => const ForgetPasswordScreen(),
          settings: settings,
        );

      case AppRoutes.verifyCode:
        return MaterialPageRoute(
          builder: (_) => const VerifyCodeScreen(),
          settings: settings,
        );

      case AppRoutes.setNewPassword:
        return MaterialPageRoute(
          builder: (_) => const SetNewPasswordScreen(),
          settings: settings,
        );

      case AppRoutes.success:
        return MaterialPageRoute(
          builder: (_) => const SuccessScreen(),
          settings: settings,
        );

      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const HomePage(),
          settings: settings,
        );

      default:
        // Return error page if route is not found
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
