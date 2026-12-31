# FurryAdopt — Dog Adoption Application

> **Developer:** Rithanya  
> **Platform:** Android & Web (Flutter / Material 3)  
> **Repository:** https://github.com/rithanyasenthilkumar22k24-boop/furry-adopt.git  

---

## Overview

**FurryAdopt** is a cross-platform Dog Adoption application built with Flutter and a clean, modular architecture designed for **Android** and **Chrome Web**. It supports multi-user authentication, profile management, dynamic dog listings, search and filtering, per-user favorites, adoption applications with unique request IDs, notifications, and a role-verified admin dashboard backed by Firebase-ready services and strict security rules.

---

## Key Features

- **Welcome & Responsive Shell:** Attractive Material 3 light/dark theme (`#E07A5F` terracotta & `#3D8B85` teal) using `NavigationBar` on mobile and `NavigationRail` on Chrome desktop.
- **User Authentication:** Registration (full name, email, phone, password, confirm password), login, forgot password, logout, and session management.
- **User Profile:** Profile photo, name, email, phone number, address, and edit profile flow backed by `UserProfileService`.
- **Dynamic Dog Listings & Details:** Multi-image carousel, breed, age, gender, size, location, vaccination/health info, availability badge, loading, error, and empty states.
- **Search & Filters:** Search by name, breed, and location; filter by age, gender, breed, and availability; one-tap clear filters.
- **Favorites:** Per-user favorites scoped by authenticated UID (`FavoritesService`).
- **Adoption Applications & Tracking:** Validated adoption form, unique request IDs (`FA-YYYY-XXXX`), `Pending` / `Approved` / `Rejected` status tracking, and duplicate active request prevention.
- **Admin Dashboard:** Administrator verification gate, live statistics, add/edit/remove dogs, toggle availability, and approve/reject requests.
- **Notifications:** In-app notification center with unread tracking and Android/Web permission request flow.
- **Firebase Security:** Strict Firestore (`firestore.rules`) and Storage (`storage.rules`) rules with default-deny access control.

---

## Technologies Used

| Category | Technology |
| :--- | :--- |
| **Framework & Language** | Flutter, Dart |
| **UI System** | Material 3 (`material_ui`), Responsive Layouts (`NavigationBar` / `NavigationRail`) |
| **Backend (Ready to Connect)** | Firebase Authentication, Cloud Firestore, Firebase Storage, Firebase Cloud Messaging |
| **Local Storage** | `shared_preferences` |
| **Testing** | `flutter_test` (`test/auth_service_test.dart`) |
| **Version Control** | Git & GitHub |

---

## Application Flowchart

```mermaid
flowchart LR
    Welcome["Welcome Screen"] --> Login["Login / Register"]
    Welcome --> Home["Home Screen"]
    Login --> Home
    Home --> Details["Dog Details"]
    Home --> Explore["Explore & Filters"]
    Home --> Favorites["Favorites"]
    Home --> Requests["Adoption Requests"]
    Home --> Profile["Profile & Settings"]
    Details --> Apply["Adoption Application"]
    Apply --> Requests
    Profile --> Admin["Admin Dashboard"]
    Admin --> Requests
```

---

## Firebase Configuration & Collections

Configured via `Source-Code/firebase.json`:
- **Rules:** `Source-Code/firestore.rules` (strict owner/admin isolation + default deny) and `Source-Code/storage.rules` (public read / admin write for dog images, owner-only profile photos).
- **Collections:** `users`, `dogs`, `favorites`, `adoption-requests`, `notifications`.

To connect your live Firebase project once tools are installed:
```bash
cd Source-Code
flutterfire configure
```

---

## Installation & Build Instructions

### Prerequisites
- Flutter SDK & Dart SDK
- Android Studio / Android SDK & Java JDK (for Android APK)
- Firebase CLI & FlutterFire CLI (for live Firebase connectivity)

### Run & Build
```bash
cd Source-Code
flutter pub get
dart run flutter_launcher_icons

# Run locally
flutter run                 # Android
flutter run -d chrome       # Web

# Tests & analysis
flutter analyze
flutter test

# Production builds
flutter build apk --release # Output: Source-Code/build/app/outputs/flutter-apk/app-release.apk
flutter build web --release # Output: Source-Code/build/web/
```

> **Build Verification Note:** The Flutter/Dart SDK, Android SDK, JDK, and Firebase CLI are not installed in the build environment used to generate this repository, so `app-release.apk` and `build/web/` have not yet been compiled locally. All 37 Dart source files pass relative import verification with zero broken paths.
