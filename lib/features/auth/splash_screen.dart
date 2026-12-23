import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/cibo_logo.dart';
import '../../core/widgets/topo_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late final AnimationController _controller;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);

    _timer = Timer(const Duration(milliseconds: 2400), _goToOnboarding);
  }

  void _goToOnboarding() {
    if (!mounted) return;
    _timer?.cancel();
    Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: GestureDetector(
        onTap: _goToOnboarding,
        child: Scaffold(
          backgroundColor: AppColors.obsidian,
          body: Stack(
            fit: StackFit.expand,
            children: [
              const CustomPaint(
                painter: TopoBackgroundPainter(),
              ),
              SafeArea(
                child: FadeTransition(
                  opacity: _fade,
                  child: Column(
                    children: [
                      const Spacer(flex: 5),
                      const CiboLogo(size: 86, darkSurface: true),
                      const SizedBox(height: 26),
                      Text(
                        'CIBO & SEMUT HITAM',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.display(
                          21,
                          weight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 1.6,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: 34,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppColors.primaryOrange,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Gear Up. Tread Lightly.',
                        style: AppTextStyles.body(
                          14,
                          weight: FontWeight.w500,
                          color: AppColors.textOnDarkMuted,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const Spacer(flex: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.obsidianSurface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.obsidianBorder),
                        ),
                        child: Text(
                          '6.9175° S · 107.6191° E · EXPEDITION OS',
                          style: AppTextStyles.label(
                            10,
                            weight: FontWeight.w500,
                            color: AppColors.textOnDarkMuted,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
