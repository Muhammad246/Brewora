# Brewora — Firebase Cloud Messaging (FCM) & Notifications Guide

This document details the architecture, configuration, and testing procedures for Firebase Cloud Messaging (FCM) and local notifications in Brewora v2.0.

---

## 1. Overview of FCM & Local Notifications

- **Firebase Cloud Messaging (FCM):** A cross-platform messaging solution that reliably delivers messages and notifications over the cloud from Firebase Console to Android devices.
- **Local Notifications (`flutter_local_notifications`):** Used to display high-priority push notifications locally while the app is in the foreground, or to confirm successful order placements immediately upon database write confirmation.
- **Background Messaging:** Handled via a registered top-level handler (`firebaseMessagingBackgroundHandler`) annotated with `@pragma('vm:entry-point')` so notifications can be received when the app is in the background or terminated.

---

## 2. Android Configuration

1. **Permissions:** Added `android.permission.POST_NOTIFICATIONS` to [AndroidManifest.xml](../android/app/src/main/AndroidManifest.xml) for Android 13+.
2. **Notification Channel:** Configured high-importance channel `brewora_high_importance_channel` with default app launcher icon (`@mipmap/ic_launcher`).

---

## 3. Local Order Confirmation Notifications

Upon successful order placement in `CartScreen`, Brewora immediately triggers a local notification confirming the order number and actual total (e.g., *"Your Brewora order of Rs. 2,220 has been received"*). If order placement fails, no notification is sent.

---

## 4. Testing via Firebase Console

1. Launch the app on a device or emulator and allow notification permissions when prompted.
2. Retrieve the device's FCM registration token via debug console output logged by `NotificationService`.
3. Go to the [Firebase Console](https://console.firebase.google.com/) > **Engage** > **Cloud Messaging**.
4. Click **Create your first campaign** > **Firebase Notification message**.
5. Enter notification **Notification title** (e.g., *"Fresh Brew Ready!"*) and **Notification text** (e.g., *"Your caramel latte is prepared for pickup."*).
6. Click **Send test message**, paste the device FCM registration token, and click **Test**.

---

## 5. Security & Cost Limitations
- Implemented entirely within the **Firebase Spark free plan** (no Cloud Functions or paid tiers required).
- Device tokens are retrieved locally and never stored in publicly readable database nodes.
- No server-side credentials or HTTP v1 authorization keys are embedded in client source code.
