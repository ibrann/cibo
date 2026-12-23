import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Displays an expedition photo from local assets with a clean atmospheric
/// gradient fallback so widget tests or missing files never crash rendering.
class ExpeditionImage extends StatelessWidget {
  const ExpeditionImage({
    super.key,
    required this.assetPath,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius,
  });

  final String assetPath;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.forestOlive,
                AppColors.obsidianSurface,
              ],
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.terrain_rounded,
              color: Colors.white54,
              size: 36,
            ),
          ),
        );
      },
    );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }
}
