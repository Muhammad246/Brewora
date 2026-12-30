# Brewora — Assignment 01 Instructor Marking Checklist & Compliance

This checklist documents marking criteria compliance and verification status for Assignment 01.

---

## Marking Criteria & Verification Status

| Marking Criterion | Status | Verification Method |
| :--- | :---: | :--- |
| **Original Branding & Theme** | **PASSED** | Visual inspection of Material 3 palette and generated launcher icon. |
| **Signup Screen & Validation** | **PASSED** | Unit tests (`validators_test.dart`) & widget inspection. |
| **Login Screen & Validation** | **PASSED** | Unit tests & widget inspection. |
| **Firebase Email/Password Auth** | **PASSED** | `AuthService` integration with `FirebaseAuth` (Unit tested / ready for live test). |
| **Successful Auth Routing** | **PASSED** | StreamBuilder auth state routing in `app.dart`. |
| **Personalized User Greeting** | **PASSED** | Dynamic greeting header rendering user name and email in `MenuScreen`. |
| **Local Menu (16 Beverages, 4 Categories)** | **PASSED** | Unit tests (`menu_data_test.dart`) confirming exactly 16 items and 4 distinct categories. |
| **Scrolling Beverage Cards** | **PASSED** | `ListView.builder` rendering `BeverageCard` items with images and PKR prices. |
| **Category Filtering via `setState`** | **PASSED** | Interactive filter chips using `StatefulWidget` and `setState`. |
| **Unsplash Image Integration** | **PASSED** | Verified image URLs, photographer attribution metadata, and error fallbacks. |
| **Logout & Navigation Security** | **PASSED** | `Navigator.pushAndRemoveUntil` preventing back navigation after logout. |
| **Automated Testing Suite** | **PASSED** | `flutter test test/unit/` reports **All 10 tests passed**. |
| **Static Code Analysis** | **PASSED** | `flutter analyze` reports **0 issues found**. |
| **Android APK Build** | **PASSED** | `flutter build apk --debug` built successfully. |

---

## Summary of Verification
- All automated checks (`flutter analyze`, unit tests, debug APK build) have passed successfully with zero errors.
- Documentation suite (`README.md`, `GEMINI.md`, `REQUIREMENTS.md`, `ROADMAP.md`, `PROJECT_STATUS.md`, `VIVA_GUIDE.md`, `ASSIGNMENT_01_CHECKLIST.md`) is fully updated.
