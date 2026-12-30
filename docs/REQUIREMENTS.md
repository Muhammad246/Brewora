# Brewora — Application Requirements & Acceptance Criteria

This document details the functional and non-functional requirements implemented in Brewora v2.0.

---

## 1. Assignment 01 Requirements (Customer Side)
- [x] Original coffeehouse branding (*Brewora*), custom Material 3 palette, and generated app icon.
- [x] Signup and Login screens with full name, email, password, and confirm password validation.
- [x] Firebase Email/Password authentication.
- [x] Scrollable menu with category filtering using `setState` and personalized user greeting.

---

## 2. Assignment 02 Requirements (Cart, Orders & Realtime DB)
- [x] Firebase Realtime Database menu synchronization (`dishes` node) with JSON seed support (`scripts/menu_seed.json`).
- [x] Functional shopping cart with item addition, quantity increments/decrements, item removal, and instant PKR total calculation.
- [x] Order placement and persistence to `orders` node with unique ID and server timestamp (`ServerValue.timestamp`).
- [x] Order confirmation screen displaying unique order number and summary.
- [x] Admin dashboard displaying live business analytics (*Total Beverages*, *Total Orders*, *Total Revenue*) and customer orders sorted newest first.
- [x] Restrictive security rules in `database.rules.json`.

---

## 3. FCM Bonus Requirements
- [x] Firebase Cloud Messaging integration (`NotificationService`) handling foreground and background push messages.
- [x] Immediate local order confirmation notifications upon successful order persistence.
