import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/cibo_logo.dart';
import '../../core/widgets/cibo_primary_button.dart';
import '../../core/widgets/expedition_image.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const _slides = [
    _OnboardingSlide(
      eyebrow: 'EXPEDITION GEAR & BASECAMP',
      title: 'Equip Your Next\nExpedition',
      description:
          'Rent alpine-grade tents, ultralight stoves, and curated basecamp kits built for rugged Indonesian trails.',
      imageAsset: 'assets/images/onboarding_forest.png',
      cta: 'Start Exploring',
    ),
    _OnboardingSlide(
      eyebrow: 'OUTPOST NETWORK · BANDUNG',
      title: 'Pickup Right at\nthe Trailhead',
      description:
          'Reserve online and grab sanitized kits from 18 smart lockers across Dago, Lembang, and Ciwidey.',
      imageAsset: 'assets/images/basecamp_cikole.png',
      cta: 'Next',
    ),
    _OnboardingSlide(
      eyebrow: 'COMMUNITY & TRAIL GUIDES',
      title: 'Plan Smarter with\nField Specialists',
      description:
          'Track pack weight, coordinate weather windows, and chat live with Bandung trail guides anytime.',
      imageAsset: 'assets/images/basecamp_ranca.png',
      cta: 'Start Exploring',
    ),
  ];

  void _onPrimaryPressed() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    } else {
      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_currentPage];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.obsidian,
        body: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: _slides.length,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemBuilder: (context, index) {
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    ExpeditionImage(assetPath: _slides[index].imageAsset),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.obsidian.withOpacity(0.32),
                            Colors.transparent,
                            AppColors.obsidian.withOpacity(0.78),
                            AppColors.obsidian,
                          ],
                          stops: const [0.0, 0.35, 0.68, 1.0],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.fromLTRB(8, 6, 14, 6),
                          decoration: BoxDecoration(
                            color: AppColors.obsidian.withOpacity(0.58),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.14),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const CiboLogo(size: 24, darkSurface: true),
                              const SizedBox(width: 8),
                              Text(
                                'CIBO & SEMUT HITAM',
                                style: AppTextStyles.label(
                                  10.5,
                                  weight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 0.9,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context)
                              .pushReplacementNamed(AppRoutes.login),
                          child: Text(
                            'Skip',
                            style: AppTextStyles.body(
                              13,
                              weight: FontWeight.w600,
                              color: Colors.white.withOpacity(0.85),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
                      decoration: BoxDecoration(
                        color: AppColors.obsidianSurface.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: AppColors.obsidianBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            slide.eyebrow,
                            style: AppTextStyles.label(
                              11,
                              weight: FontWeight.w700,
                              color: AppColors.primaryOrange,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            slide.title,
                            style: AppTextStyles.display(
                              30,
                              weight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.12,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            slide.description,
                            style: AppTextStyles.body(
                              14,
                              color: AppColors.textOnDarkMuted,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: List.generate(_slides.length, (i) {
                              final active = i == _currentPage;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                margin: const EdgeInsets.only(right: 6),
                                width: active ? 26 : 9,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: active
                                      ? AppColors.primaryOrange
                                      : AppColors.obsidianBorder,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 22),
                          CiboPrimaryButton(
                            label: slide.cta,
                            onPressed: _onPrimaryPressed,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.cta,
  });

  final String eyebrow;
  final String title;
  final String description;
  final String imageAsset;
  final String cta;
}
