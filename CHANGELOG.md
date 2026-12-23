# Changelog

All notable changes to **CIBO & Semut Hitam** are documented in this file.
Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and [Semantic Versioning](https://semver.org/).

## [1.0.0] - 2026-12-22

### Added
- **Entry & Authentication Flow (5 screens):**
  - Splash screen with custom-painted emblem, topographic contours, and Bandung coordinates.
  - 3-slide interactive Onboarding carousel with atmospheric forest photography.
  - Login screen with validation, password toggle, forgot-password sheet, and social buttons.
  - Sign Up screen with form validation and live user state sync.
  - 4-digit OTP verification screen with auto-focus navigation and resend countdown timer.
- **Core Product Experience (5 screens):**
  - Home Discovery with location picker, category filtering, gear shelf, and basecamp list.
  - Explore Map & List with live search, interactive topographic outpost markers, and quick tags.
  - My Gear Kit & Wishlists with custom kit creation, weight tracking, and batch booking.
  - Trip & Gear Planner with 7-day calendar strip, timeline cards, and expedition creator.
  - Community & Support Chat with photo cards, gear tagging sheet, and auto-reply simulation.
- **Design System & Tooling:**
  - `AppColors`, `AppTextStyles`, and `AppTheme` matching the UI/UX design tokens.
  - Offline-ready local expedition photography assets in `assets/images/`.
  - Widget tests, GitHub Actions CI (`flutter analyze` & `flutter test`), issue/PR templates, and full documentation.
