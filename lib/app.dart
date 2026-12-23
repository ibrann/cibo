import 'package:flutter/material.dart';

import 'core/router/app_routes.dart';
import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/onboarding_screen.dart';
import 'features/auth/otp_verification_screen.dart';
import 'features/auth/sign_up_screen.dart';
import 'features/auth/splash_screen.dart';
import 'features/shell/main_shell.dart';

class CiboApp extends StatefulWidget {
  const CiboApp({super.key, this.initialRoute = AppRoutes.splash});

  final String initialRoute;

  @override
  State<CiboApp> createState() => _CiboAppState();
}

class _CiboAppState extends State<CiboApp> {
  final AppState _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: _appState,
      child: MaterialApp(
        title: 'CIBO & Semut Hitam',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        initialRoute: widget.initialRoute,
        routes: {
          AppRoutes.splash: (_) => const SplashScreen(),
          AppRoutes.onboarding: (_) => const OnboardingScreen(),
          AppRoutes.login: (_) => const LoginScreen(),
          AppRoutes.signUp: (_) => const SignUpScreen(),
          AppRoutes.otp: (_) => const OtpVerificationScreen(),
          AppRoutes.main: (_) => const MainShell(),
        },
      ),
    );
  }
}
