# CIBO & Semut Hitam — Expedition Gear & Basecamp App (Flutter)

> *Gear Up. Tread Lightly.* · `6.9175° S · 107.6191° E · EXPEDITION OS`

Aplikasi mobile Flutter untuk **CIBO & Semut Hitam**, platform penyewaan/pembelian perlengkapan ekspedisi gunung, penemuan basecamp di sekitar Bandung, perencanaan trip & pickup locker, serta live chat dengan Trail Guide Specialist.

Seluruh layar diimplementasikan mengikuti spesifikasi desain UI/UX asli yang terdiri dari **10 layar** dalam 2 alur utama.

---

## Fitur & Layar

### 1. Entry & Authentication Flow
| No | Layar | Fitur Utama |
|---|---|---|
| 01 | **Splash Screen** | Latar gelap topografi (`CustomPainter`), emblem gunung + semut, koordinat Bandung, auto-navigasi & tap-to-skip |
| 02 | **Onboarding** | Carousel 3 slide dengan fotografi hutan berkabut, indikator halaman animasi, tombol *Skip* & *Start Exploring* |
| 03 | **Sign In** | Validasi email/password, toggle lihat password, bottom sheet *Forgot Password*, tombol social login (Google & Apple) |
| 04 | **Create Account** | Registrasi nama lengkap, email, dan password (min. 8 karakter) yang langsung sinkron ke state aplikasi |
| 05 | **OTP Verification** | Input 4 digit interaktif (auto-advance fokus), highlight oranye pada kotak aktif, timer hitung mundur *Resend* `00:42` |

### 2. Core Product Experience
| No | Layar | Fitur Utama |
|---|---|---|
| 06 | **Home Discovery** | Sapaan personal, pemilih lokasi Bandung, filter kategori (*Tents*, *Cooking Gear*, *Backpacks*, *Camp*, *Lighting*), shelf gear & basecamp populer |
| 07 | **Explore Map & List** | Pencarian live, peta topografi gelap **18 Outposts · Bandung Basin** dengan pin interaktif, quick tags (*Ultralight*, *Family Camp*, *Trail Run*, *Survival*) |
| 08 | **My Gear Kit & Wishlists** | Buat folder kit baru (`+ New Kit`), kalkulasi item & berat otomatis, booking satuan maupun *Book All* yang langsung masuk ke Trip Planner |
| 09 | **Trip & Gear Planner** | Strip kalender 7 hari dengan indikator titik trip, timeline pickup berstatus `READY` / `SCHEDULED`, form `+ Add Expedition` |
| 10 | **Community & Support Chat** | Header status online Bandung, bubble pesan dengan kartu foto basecamp, picker tag katalog gear, kirim foto simulasi, dan balasan otomatis |

---

## Preview Desain UI/UX

### Entry & Authentication Flow
| 01 · Splash | 02 · Onboarding | 03 · Login | 04 · Sign Up | 05 · OTP |
| :---: | :---: | :---: | :---: | :---: |
| <img src="docs/mockups/01_splash.png" width="150" /> | <img src="docs/mockups/02_onboarding.png" width="150" /> | <img src="docs/mockups/03_login.png" width="150" /> | <img src="docs/mockups/04_sign_up.png" width="150" /> | <img src="docs/mockups/05_otp.png" width="150" /> |

### Core Product Experience
| 06 · Home Discovery | 07 · Explore Map | 08 · My Gear Kit | 09 · Trip Planner | 10 · Support Chat |
| :---: | :---: | :---: | :---: | :---: |
| <img src="docs/mockups/06_home_discovery.png" width="150" /> | <img src="docs/mockups/07_explore_map.png" width="150" /> | <img src="docs/mockups/08_my_gear_kit.png" width="150" /> | <img src="docs/mockups/09_trip_planner.png" width="150" /> | <img src="docs/mockups/10_support_chat.png" width="150" /> |

---

## Design Tokens

| Token | Hex | Kegunaan |
|---|---|---|
| `primaryOrange` | `#D95A21` | CTA utama, indikator aktif, harga & aksen |
| `obsidian` | `#141412` | Latar Splash, floating bottom nav, chip aktif |
| `canvas` | `#F5F2EC` | Latar utama layar terang (03–10) |
| `surface` | `#FFFFFF` | Kartu gear, basecamp, input field |
| `forestOlive` | `#3B4431` | Bubble chat keluar, badge status sekunder |
| `chatIncoming` | `#E8E5DC` | Bubble chat dari CIBO Gear Specialist |

Tipografi menggunakan **Space Grotesk** (judul/display) dan **Plus Jakarta Sans** (body/label) melalui paket `google_fonts`.

---

## Struktur Proyek

```text
cibo_semut_hitam/
├── .github/
│   ├── workflows/flutter_ci.yml      # CI: format, analyze & widget test
│   ├── ISSUE_TEMPLATE/               # Template bug & feature request
│   └── PULL_REQUEST_TEMPLATE.md
├── assets/images/                    # Fotografi lokal offline-ready (PNG)
├── docs/mockups/                     # 10 referensi desain UI/UX asli
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── core/
│   │   ├── router/app_routes.dart
│   │   ├── state/app_state.dart      # ChangeNotifier + InheritedNotifier (AppScope)
│   │   ├── theme/                    # AppColors, AppTextStyles, AppTheme
│   │   └── widgets/                  # Logo CustomPainter, Topo map, NavBar, Buttons
│   ├── data/
│   │   ├── models/                   # GearItem, Basecamp, GearKit, TripEvent, ChatMessage
│   │   └── mock/mock_data.dart       # Data katalog Bandung & basecamp
│   └── features/
│       ├── auth/                     # Splash, Onboarding, Login, SignUp, OTP
│       ├── shell/                    # MainShell (IndexedStack + FloatingNavBar)
│       ├── home/                     # Home Discovery + Gear Detail Sheet
│       ├── explore/                  # Explore Map & List
│       ├── gear_kit/                 # My Gear Kit & Wishlists
│       ├── trips/                    # Trip & Gear Planner
│       └── chat/                     # Community & Support Chat
├── test/widget_test.dart             # Smoke & navigation widget tests
├── analysis_options.yaml
├── CHANGELOG.md
├── CONTRIBUTING.md
├── LICENSE
└── pubspec.yaml
```

---

## Cara Menjalankan Secara Lokal

> Catatan: Folder runner platform (`android/`, `ios/`, `web/`) belum digenerate otomatis di lingkungan awal. Jalankan perintah berikut sekali setelah clone/download:

```bash
# 1. Generate file platform Flutter (tidak menimpa lib/, assets/, atau test/)
flutter create --org com.cibo.semuthitam --project-name cibo_semut_hitam .

# 2. Unduh dependencies
flutter pub get

# 3. Cek lint & jalankan test
flutter analyze
flutter test

# 4. Jalankan di emulator / perangkat / Chrome
flutter run
```

---

## Panduan Commit ke GitHub

```bash
git init
git branch -M main
git add .
git commit -m "feat: initial Flutter implementation of CIBO & Semut Hitam (10 UI screens)"
git remote add origin https://github.com/<USERNAME>/<REPO_NAME>.git
git push -u origin main
```

---

## Roadmap Berikutnya
- [ ] Integrasi autentikasi & database real-time (Firebase / Supabase)
- [ ] Peta interaktif berbasis GPS & ketersediaan locker real-time
- [ ] Pembayaran sewa gear (QRIS / Virtual Account)
- [ ] Mode gelap penuh & lokalisasi Bahasa Indonesia / English
- [ ] Upload foto asli dari kamera & galeri pada fitur Chat

---

## Lisensi
Didistribusikan di bawah lisensi [MIT](LICENSE).
