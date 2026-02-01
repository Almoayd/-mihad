# Mihad — Multilingual Flutter Platform

[![CI · deploy to GitHub Pages](https://github.com/Almoayd/-mihad/actions/workflows/deploy_github_pages.yml/badge.svg)](https://github.com/Almoayd/-mihad/actions/workflows/deploy_github_pages.yml)

A production-friendly Flutter starter tailored for business demos and rapid scaling.

Overview
- Single Dart codebase for Web, Android, and iOS
- Multilingual (English, Arabic RTL, Hindi) with runtime switching and persistence
- Responsive layout: AppBar + side navigation (web) and bottom navigation (mobile)
- Role-based dashboard (Contractor / Client) and registration forms with primary identifiers ready for backend keys

Quick demo
1. flutter create .
2. Replace the `lib/` folder and `pubspec.yaml` with the contents in this repository.
3. flutter pub get
4. flutter run -d chrome

Files (key)
- `lib/main.dart` — app bootstrap
- `lib/app.dart` — MaterialApp, localization & routing
- `lib/core/localization/` — i18n loader + JSON files (`en.json`, `ar.json`, `hi.json`)
- `lib/features/` — `landing`, `auth`, `dashboard` pages
- `lib/shared/widgets/` — reusable UI (language switcher, responsive scaffold, AI FAB)

How this repo helps you
- Ready for Firebase: registration models include primary identifiers (CRN / Civil ID) for easy mapping to Firestore keys
- Investor-ready: clean UI, responsive, multilingual
- Developer-friendly: Provider for state, SharedPreferences for settings, clear folder structure

See CONTRIBUTING.md (optional) for recommended next steps.

## CI / نشر تلقائي — GitHub Pages (مُعدّ)

لقد ضَمَنتُ ملف GitHub Actions يقوم ببناء واجهة الويب ونشرها إلى GitHub Pages عند كل دفع إلى `main` أو عند التشغيل اليدوي (`workflow_dispatch`). بعد نجاح الـ workflow ستجد الموقع متاحًا عبر: `https://<your-github-username>.github.io/-mihad` (قد يستغرق بضعة دقائق لأول نشر).

أوامر مفيدة:
- تشغيل الـ workflow يدوياً من تبويب **Actions → CI · build & deploy (web)** أو دفع فرع إلى `main`.
- عرض سجلات البناء: من صفحة الـ workflow في GitHub اضغط على run ثم راجع الخطوات.

ماذا أفعل بعد النشر:
1. افتح `Settings → Pages` في مستودع GitHub وتأكد أن مصدر النشر هو `gh-pages` branch (root). GitHub عادة يفعّل ذلك تلقائياً بعد أول نشر.
2. (اختياري) ربط اسم نطاق مخصّص من خلال نفس صفحة Pages.

إذا رغبت بنشر إنتاجي أكثر تقدماً (rewrites، SSR، وظائف server-side) أنا أوصي بـ Firebase Hosting — أستطيع إعداد ذلك كخيار تالي.
