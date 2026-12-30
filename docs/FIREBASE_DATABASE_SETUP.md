# Brewora — Firebase Realtime Database Setup & Security Guide

This document outlines instructions for configuring Firebase Realtime Database for Brewora Assignment 02.

---

## 1. Enabling Realtime Database in Firebase Console

1. Navigate to the [Firebase Console](https://console.firebase.google.com/).
2. Select the Brewora project (`coffeeapp-7bb33`).
3. In the left navigation menu, select **Realtime Database**.
4. Click **Create Database**, choose your location, and click **Enable**.

---

## 2. Seeding the Menu Catalog (JSON Import)

1. Locate the generated seed file at [scripts/menu_seed.json](../scripts/menu_seed.json).
2. In the Firebase Console Realtime Database tab, click the three-dot menu at the root level (`/`).
3. Select **Import JSON**.
4. Upload `scripts/menu_seed.json` to seed all 16 beverages under the `dishes` node.

---

## 3. Deploying Firebase Security Rules

1. In the Firebase Console, go to **Realtime Database** > **Rules**.
2. Paste the contents of [database.rules.json](../database.rules.json).
3. Click **Publish**.

### Security Rules Summary:
- **Dishes:** Readable by any authenticated user; writable only by verified administrators (`admins/[uid] === true`).
- **Orders:** Users can create orders for their own `userId`. Customers can read their own orders. Administrators can read all orders.
- **Admins:** Readable by authenticated users; writable by nobody via client SDK.

---

## 4. Configuring Administrator Access

1. Go to Firebase Console > Authentication > Users and copy the admin user's **UID**.
2. In Realtime Database Data tab, add under `admins`:
   ```json
   "admins": {
     "YOUR_ADMIN_UID": true
   }
   ```
