# Brewora v2.0 — Specialty Coffee & Beverage Ordering Application

> **Tagline:** Good days begin with a better brew.  
> **Currency:** PKR (Pakistani Rupees - `Rs.`)  
> **Target Platform:** Android (Flutter SDK & Firebase)

---

## 📱 Application Screenshots

### Authentication

| Login | Signup |
|:---:|:---:|
| <img src="docs/screenshots/login.png" width="250"> | <img src="docs/screenshots/signup.png" width="250"> |

### Customer Experience

| Beverage Menu | Shopping Cart | Order Confirmation |
|:---:|:---:|:---:|
| <img src="docs/screenshots/menu.png" width="230"> | <img src="docs/screenshots/cart.png" width="230"> | <img src="docs/screenshots/order_confirmation.png" width="230"> |

### Administration & Notifications

| Admin Dashboard | Push Notification |
|:---:|:---:|
| <img src="docs/screenshots/admin_dashboard.png" width="250"> | <img src="docs/screenshots/notification.png" width="250"> |


## 1. Project Overview

Brewora is a production-ready specialty coffee and beverage ordering mobile application built with Flutter and Firebase. Developed as a comprehensive university Mobile Application Development (MAD) project across two assignments, Brewora integrates customer authentication, live Firebase Realtime Database menu synchronization, an interactive shopping cart with instant total calculation in PKR, order persistence, administrative business analytics, and Firebase Cloud Messaging (FCM) notifications.

---

## 2. Technology Stack

- **Framework:** Flutter (Stable Channel, Dart SDK)
- **IDE:** Android Studio
- **Native Configuration:** Kotlin for Android (Core library desugaring enabled)
- **Backend / Authentication:** Firebase Core (`firebase_core`), Firebase Authentication (`firebase_auth`)
- **Database:** Firebase Realtime Database (`firebase_database`)
- **Messaging & Notifications:** Firebase Messaging (`firebase_messaging`), Flutter Local Notifications (`flutter_local_notifications`)
- **Design System:** Material 3 with centralized coffee color palette
- **State Management:** `StatefulWidget` and `setState`
- **Navigation:** Flutter built-in `Navigator`
- **Photography & Attribution:** Unsplash API imagery with photographer attribution and caching (`cached_network_image`, `url_launcher`)

---

## 3. Project Directory Structure

```text
mad_assignment_01_coffee/
├── android/                   # Native Android configuration & Manifest
├── assets/                    # Static branding & icon assets
│   ├── branding/
│   ├── images/
│   │   └── placeholders/
│   └── icons/
├── lib/
│   ├── main.dart              # Entry point & Firebase/FCM initialization
│   ├── app.dart               # Root MaterialApp & auth-state routing
│   ├── firebase_options.dart  # FlutterFire generated configuration
│   ├── core/
│   │   ├── constants/
│   │   │   └── app_constants.dart  # Palette, PKR currency formatting, spacing
│   │   ├── theme/
│   │   │   └── app_theme.dart      # Material 3 centralized ThemeData
│   │   └── utils/
│   │       └── validators.dart     # Form input validators
│   ├── models/                # Immutable data models
│   │   ├── beverage.dart
│   │   ├── cart_item.dart
│   │   └── order.dart
│   ├── data/                  # Category definitions
│   │   └── menu_data.dart
│   ├── services/              # Business logic & Firebase wrappers
│   │   ├── auth_service.dart
│   │   ├── menu_service.dart
│   │   ├── order_service.dart
│   │   ├── admin_service.dart
│   │   └── notification_service.dart
│   ├── screens/               # Feature screen widgets
│   │   ├── auth/              # LoginScreen & SignupScreen
│   │   ├── menu/              # MenuScreen
│   │   ├── cart/              # CartScreen
│   │   ├── orders/            # ConfirmationScreen
│   │   └── admin/             # AdminDashboard
│   └── widgets/               # Reusable UI components
├── scripts/                   # Development utilities & menu_seed.json
├── test/                      # Unit & widget test suites
├── docs/                      # Technical & submission documentation
│   ├── REQUIREMENTS.md        # Feature requirements & acceptance criteria
│   ├── ROADMAP.md             # Development phase breakdown
│   ├── PROJECT_STATUS.md      # Progress & health report
│   ├── VIVA_GUIDE.md          # Oral examination viva preparation guide
│   ├── ASSIGNMENT_02_CHECKLIST.md # Marking compliance checklist
│   ├── FIREBASE_DATABASE_SETUP.md # Database setup & JSON import guide
│   └── FCM_SETUP.md           # Cloud Messaging & notifications guide
├── database.rules.json        # Restrictive Realtime Database security rules
├── GEMINI.md                  # Persistent AI developer guidelines
├── README.md                  # Project overview and guide
├── pubspec.yaml               # Package dependencies & assets
└── analysis_options.yaml      # Dart linter configuration
```

---

## 4. Architecture & Firebase Schema

### 4.1 Realtime Database Schema (`coffeeapp-7bb33`)
```text
{
  "dishes": {
    "bev_hot_01": {
      "id": "bev_hot_01",
      "name": "Classic Espresso",
      "category": "Hot Coffee",
      "description": "Rich, concentrated shot of espresso crafted from finely ground Arabica beans.",
      "price": 320,
      "imageUrl": "https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04...",
      "photographerName": "Demi DeHerrera",
      "photographerProfileUrl": "https://unsplash.com/@demideherrera",
      "available": true
    }
  },
  "orders": {
    "order_id": {
      "userId": "uid",
      "customerName": "Ali Khan",
      "customerEmail": "ali@example.com",
      "items": {
        "bev_hot_01": {
          "beverageId": "bev_hot_01",
          "name": "Classic Espresso",
          "unitPrice": 320,
          "quantity": 2,
          "subtotal": 640
        }
      },
      "total": 640,
      "createdAt": 1700000000000
    }
  },
  "admins": {
    "admin_user_uid": true
  }
}
```

### 4.2 Security Rules Summary
- **Dishes:** Readable by any authenticated user; writable only by verified administrators.
- **Orders:** Collection read restricted to administrators; individual order reads allowed for owners and admins; order creation restricted to the order owner with strict server timestamp and catalog price validation.
- **Admins:** Readable by authenticated user for their own UID; client writes disallowed.

---

## 5. Notification Architecture
- **Firebase Cloud Messaging (FCM):** Handles remote push notifications from Firebase Console (foreground messaging via `FirebaseMessaging.onMessage` and background messaging via top-level entry point handler).
- **Local Order Notifications:** Automatically triggers an immediate local confirmation notification via `flutter_local_notifications` upon successful database order persistence, confirming the order number and actual total in PKR.

---

## 6. Setup & Execution Commands

```bash
# Fetch dependencies
flutter pub get

# Format code
dart format lib test

# Static analysis
flutter analyze

# Run unit tests
flutter test test/unit/

# Build debug APK
flutter build apk --debug
```

