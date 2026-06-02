# 🚀 Flutter Pro Practice: E-Commerce Store

[![Flutter Version](https://img.shields.io/badge/Flutter-%5E3.0.0-blue.svg)](https://flutter.dev)
[![GetX](https://img.shields.io/badge/State%20Management-GetX-purple.svg)](https://pub.dev/packages/get)
[![Persistence](https://img.shields.io/badge/Storage-Hive-orange.svg)](https://pub.dev/packages/hive)

A high-performance, modular Flutter application demonstrating professional development standards. This project showcases a real-world implementation of a product store with a focus on **clean architecture**, **reactive state management**, and **local data persistence**.

---

## 🌟 Features

### 🛒 Product Management
- **Live API Integration**: Fetches real-time data from [FakeStoreAPI](https://fakestoreapi.com/).
- **Smart Search**: High-speed, case-insensitive local search filtering.
- **Pull-to-Refresh**: Intuitive data synchronization.

### ❤️ User Experience
- **Persistent Favorites**: A robust "like" system powered by **Hive NoSQL**, ensuring favorites survive app restarts.
- **Dynamic Theming**: Instant toggle between Light and Dark modes with automatic system detection.
- **Pro Navigation**: Clean data passing using GetX arguments (no constructor bloating).

### 🛠️ Technical Excellence
- **Cached Networking**: Optimized image loading with `CachedNetworkImage` to reduce data usage.
- **Dependency Injection**: Memory-efficient lifecycle management using GetX Bindings.
- **Layered Architecture**: Strict separation between Data, Business Logic (Controllers), and UI.

---

## 🏗️ Project Architecture

The project follows a **Feature-First / Layered** hybrid approach:

```bash
lib/
├── app/
│   ├── component/       # Atoms: Reusable UI elements (ProductCard)
│   ├── modules/         # Molecules/Features: (Home, Details)
│   │   ├── bindings/    # Dependency Injection
│   │   ├── controllers/ # Reactive Business Logic
│   │   └── views/       # Declarative UI
│   └── routes/          # Centralized Route Management
├── core/
│   ├── services/        # Singleton Services (Theme, Storage)
│   └── theme/           # Design System (Colors, Typography)
└── data/
    ├── models/          # Data Transfer Objects (DTOs)
    ├── repositories/    # Data Source abstraction
    └── services/        # External API communication (Dio)
```

---

## 🚀 Setup & Installation

### Prerequisites
- Flutter SDK (^3.0.0)
- Android Studio / VS Code

### 1. Clone the Project
```bash
git clone https://github.com/yourusername/flutter_practice.git
cd flutter_practice
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run the App
```bash
flutter run
```

---

## 🛠️ Development "Like a Pro"

### Reactive Theme Toggling
Unlike standard implementations, this app uses a reactive `.obs` variable to track theme state, allowing the UI (icons/colors) to update instantly across the entire app without complex state lifting.

### Clean Data Passing
```dart
// To Navigate
Get.toNamed(Routes.DETAILS, arguments: product);

// To Retrieve (in Controller)
product = Get.arguments as ProductModel;
```

### Fast Persistence
Favorites are stored as a `Set<int>` of IDs in a Hive box. This ensures $O(1)$ lookup time and lightning-fast writes compared to traditional SQL databases.

---

