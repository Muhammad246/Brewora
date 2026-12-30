# Brewora — Student Viva Guide

This guide provides clear, beginner-friendly explanations of key Flutter, Firebase, and Messaging concepts used in Brewora v2.0 for oral viva examination.

---

## 1. Core Flutter Concepts

### 1.1 StatelessWidget vs. StatefulWidget
- **StatelessWidget:** A widget whose state cannot change over time once built (immutable).
- **StatefulWidget:** A widget holding mutable state that triggers UI updates via `setState` (e.g., cart items, category filters).

### 1.2 Form, TextFormField & TextEditingController
- Used across authentication and input forms for capturing and validating user input.

### 1.3 Navigator.push, pop & pushAndRemoveUntil
- Manages screen transitions. `pushAndRemoveUntil` clears the navigation history so users cannot return to authentication screens after logout or login.

---

## 2. Firebase & Database Concepts

### 2.1 Firebase Authentication
- Secure email/password user authentication maintaining session persistence across app launches via `FirebaseAuth.instance.authStateChanges()`.

### 2.2 Firebase Realtime Database
- NoSQL cloud database syncing menu items (`dishes`) and customer orders (`orders`) in real-time using event listeners (`onValue`).

### 2.3 Database Security Rules
- Restrictive rules in `database.rules.json` enforcing that only authenticated users can read dishes, only administrators can modify dishes or view all orders, and customers can create only their own orders.

---

## 3. Firebase Cloud Messaging (FCM) & Notifications

### 3.1 Firebase Cloud Messaging
- Google's cloud service enabling remote message delivery to Android devices.

### 3.2 Foreground vs. Background Messages
- **Foreground:** Handled via `FirebaseMessaging.onMessage` and displayed locally using `flutter_local_notifications`.
- **Background / Terminated:** Handled via top-level background function annotated with `@pragma('vm:entry-point')`.

### 3.3 Local Order Notifications
- Immediate confirmation notification triggered locally upon successful database order write confirmation.
