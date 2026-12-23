<p align="center">
  <img src="assets/Portfolio.png" alt="Hayzok app icon" width="96" />
</p>

<h1 align="center">Hayzok · Portfolio App</h1>

<p align="center">
  A dark-themed Flutter portfolio app that presents a personal profile, grouped info cards and a sketch gallery.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/UI-VelocityX-FF8A3D?style=flat-square" alt="VelocityX" />
  <img src="https://img.shields.io/badge/Status-Complete-0A0A0B?style=flat-square" alt="Status: complete" />
</p>

---

## Overview

My fourth Flutter app: a personal portfolio you can carry on a phone. All profile content comes from one data file (`lib/backend/my_info.dart`), so the same app can be reused for anyone by editing that file. Private details in this public copy are masked.

## Features

- **Home**: a profile header with photo and a quick summary (name, status, email, contact).
- **Profile**: info cards for personal details, home, education, hobbies and participations, each opening a detail dialog.
- **Sketches**: a gallery of artwork with a full-screen detail page for each piece.
- **Bottom navigation**: custom icons for Home, Profile and Sketches.
- **Dark theme** with Google Fonts, plus a custom launcher icon and native splash screen.

## Tech stack

| Layer | Technology |
| :--- | :--- |
| Framework | Flutter (Dart SDK `^3.8.1`) |
| Data | Single Dart map in `lib/backend/my_info.dart` |
| UI | `velocity_x`, `google_fonts` |
| Branding | `flutter_launcher_icons`, `flutter_native_splash` |

## Project structure

```text
lib/
├── backend/     # Profile data shown across the app
├── pages/       # Home, Profile, Sketches and sketch detail screens
├── utils/       # Routes and dark theme
└── widgets/     # Info card, info dialog and image card
```

## Run it locally

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.32 or later) and an emulator or a connected device.

```bash
git clone https://github.com/MrHaseebKhalid/hayzok_app.git
cd hayzok_app
flutter pub get
flutter run
```

To make it your own, edit the map in `lib/backend/my_info.dart` and replace the images in `assets/images` and `assets/sketches`.

## Status

Complete. Built in 2025 while learning Flutter layouts and navigation.

## Author

**Haseeb Khalid** · [mrhaseebkhalid.com](https://mrhaseebkhalid.com) · [GitHub](https://github.com/MrHaseebKhalid) · [LinkedIn](https://linkedin.com/in/mrhaseebkhalid)
