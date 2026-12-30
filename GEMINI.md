# GEMINI.md — Persistent Developer & AI Guidelines

## 1. Project Context & Identity
- **Application Name:** Brewora v2.0
- **Niche:** Specialty Coffee & Beverage Ordering Application
- **Tagline:** Good days begin with a better brew.
- **Currency:** Pakistani Rupees (`PKR` / `Rs.`)
- **Target Platform:** Android (Android Studio / Flutter SDK)
- **Course Context:** University Mobile Application Development (MAD) Assignment 01, Assignment 02, and FCM Bonus.

## 2. Architecture & Technical Conventions
- **State Management:** Use `StatefulWidget` and `setState` exclusively. No BLoC, Riverpod, Provider, GetX, or MobX.
- **Navigation:** Use Flutter's built-in `Navigator`. No GoRouter or auto_route.
- **Backend:** Firebase Authentication, Realtime Database, and Firebase Cloud Messaging. No custom backend servers.
- **Design System:** Material 3 with centralized `AppTheme` and `AppConstants` palette (`Espresso`, `Mocha`, `Caramel`, `Cream`, `Sage Green`).

## 3. Completed Phases
- **Phase 0:** Environment setup, project structure, branding, constants, theme, and documentation.
- **Phase 1 & 1.1:** Customer authentication, form validation, menu catalog, Unsplash integration, automated tests, and debug APK build.
- **Phase 2 & 2.1:** Firebase Realtime DB migration (`dishes` node), live menu sync, shopping cart (`CartScreen`, quantity management with `setState`), order persistence (`orders` node), confirmation screen, admin dashboard and business analytics (`AdminDashboard`), and restrictive security rules (`database.rules.json`).
- **Phase 2.2 (Bonus):** Firebase Cloud Messaging (FCM) push notifications and local order confirmation notifications.

## 4. Coding Standards & Conventions
- Write clean, well-commented Dart code with descriptive variable and method names.
- Provide user-friendly error messages for input validation and Firebase failures.
- Follow standard Dart naming conventions.

## 5. Verification Expectations
Before marking any task complete, verify:
1. `flutter pub get` completes cleanly.
2. `dart format lib test` produces clean formatting.
3. `flutter analyze` reports zero errors.
4. `flutter test test/unit/` passes all unit tests.
5. `flutter build apk --debug` succeeds.
