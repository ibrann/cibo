import 'package:flutter/material.dart';

/// Design tokens extracted from the CIBO & Semut Hitam UI/UX specification.
abstract final class AppColors {
  // Brand & Accents
  static const Color primaryOrange = Color(0xFFD95A21);
  static const Color primaryOrangeDark = Color(0xFFB84716);
  static const Color primaryOrangeSoft = Color(0xFFFBE9DF);

  // Dark Expedition Palette
  static const Color obsidian = Color(0xFF141412);
  static const Color obsidianSurface = Color(0xFF1C1C19);
  static const Color obsidianCard = Color(0xFF22221F);
  static const Color obsidianBorder = Color(0xFF2E2E2A);
  static const Color topoLine = Color(0xFF2C2F28);
  static const Color topoLineGreen = Color(0xFF394432);

  // Light Warm Canvas Palette
  static const Color canvas = Color(0xFFF5F2EC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFECE9E1);
  static const Color border = Color(0xFFE6E2DA);
  static const Color borderStrong = Color(0xFFD6D0C5);

  // Forest Olive Accents
  static const Color forestOlive = Color(0xFF3B4431);
  static const Color forestOliveSoft = Color(0xFFE6EAE1);
  static const Color forestOliveText = Color(0xFF2F3A26);

  // Chat Surfaces
  static const Color chatIncoming = Color(0xFFE8E5DC);
  static const Color chatOutgoing = Color(0xFF3B4431);

  // Typography
  static const Color textPrimary = Color(0xFF181816);
  static const Color textSecondary = Color(0xFF6B6860);
  static const Color textMuted = Color(0xFF96928A);
  static const Color textOnDark = Color(0xFFF5F2EC);
  static const Color textOnDarkMuted = Color(0xFFA09C94);

  // Status
  static const Color starAmber = Color(0xFFD96B27);
  static const Color statusReadyBg = Color(0xFFFBE7DC);
  static const Color statusReadyText = Color(0xFFC84E17);
  static const Color statusScheduledBg = Color(0xFFE4E8E0);
  static const Color statusScheduledText = Color(0xFF3B4431);
  static const Color onlineGreen = Color(0xFF4F7942);
  static const Color error = Color(0xFFC53929);
}
