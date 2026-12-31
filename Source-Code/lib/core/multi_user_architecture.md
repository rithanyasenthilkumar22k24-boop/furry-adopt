# Multi-User & Cross-Platform Architecture

Both **Android** and **Web (Chrome)** share the same Firebase project configured in `lib/firebase/firebase_config.dart` (`firebase_options.dart` once generated with `flutterfire configure`).

| Domain | Scope | Storage / Collection |
| :--- | :--- | :--- |
| **Accounts** | Independent per user (`uid`) | Firebase Auth + `users/{uid}` |
| **User Profiles** | Individual per user (`uid`) | `users/{uid}` |
| **Favorites** | Individual per user (`uid`) | `users/{uid}/favorites/{dogId}` |
| **Dog Listings** | Shared across all users | `dogs/{dogId}` |
| **Adoption Requests** | Created per `userId`, visible to owner & admin | `adoption-requests/{requestId}` |
| **Notifications** | Targeted per `userId` | `notifications/{notificationId}` |
