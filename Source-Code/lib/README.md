# Project Architecture (`lib/`)

Clean architecture layout for the Dog Adoption Flutter project. All existing template files (`main.dart`, `app.dart`, `theme/app_theme.dart`, and existing screens) have been preserved.

```text
lib/
├── main.dart            # App entry point
├── app.dart             # Root MaterialApp, navigation shell & theming
├── core/                # App-wide constants, configs & base classes
├── routes/              # Named routes & navigation helpers
├── theme/               # Light/dark Material 3 themes (app_theme.dart)
├── models/              # Data models (Dog, User, AdoptionRequest, etc.)
├── providers/           # State management (ChangeNotifier / Provider)
├── services/            # Local storage, API & business logic services
├── firebase/            # Firebase initialization & Firestore/Storage helpers
├── auth/                # Authentication module
│   ├── screens/         # Login, register & password reset screens
│   └── services/        # Auth service & session handling
├── admin/               # Admin dashboard module
│   ├── screens/         # Manage dogs, adoption requests & users
│   └── widgets/         # Admin-specific reusable UI components
├── screens/             # User-facing app screens
├── widgets/             # Shared reusable UI widgets
└── utils/               # Formatters, validators & helper functions
```
