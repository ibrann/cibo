# Contributing to CIBO & Semut Hitam

Terima kasih sudah tertarik berkontribusi! Berikut panduan singkat alur kerja repositori ini.

## Branching & Commit Convention

Gunakan format **Conventional Commits**:
- `feat:` fitur atau layar baru (contoh: `feat(explore): add outpost locker filter sheet`)
- `fix:` perbaikan bug (contoh: `fix(otp): handle backspace focus transition`)
- `ui:` penyesuaian layout, warna, atau tipografi agar sesuai mockup
- `docs:` pembaruan dokumentasi atau README
- `test:` penambahan/perbaikan widget atau unit test
- `chore:` konfigurasi build, CI, atau dependencies

## Pull Request Checklist

1. Pastikan branch dibuat dari `main` (`feat/...` atau `fix/...`).
2. Jalankan `flutter format --set-exit-if-changed .`.
3. Jalankan `flutter analyze` tanpa error atau warning baru.
4. Jalankan `flutter test` dan pastikan seluruh test lulus.
5. Lampirkan screenshot jika ada perubahan UI/UX.
