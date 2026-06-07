# 🍃 Flutter Recipe App

A clean and minimal recipe discovery app built with Flutter. Supports both light and dark themes with green as the primary color.

---

## 📱 Screenshots

> _Add your screenshots here_

---

## ✨ Features

- 🔐 Email & Password Authentication (Firebase)
- 🏠 Home screen with recipe listing
- 🔍 Search recipes in real-time
- 📄 Recipe detail view with ingredients & stats
- 🌙 Light & Dark theme support
- 🎨 Green-themed UI with Lottie animations
- ⚡ State management with Provider

---

## 🛠 Tech Stack

| Tool | Purpose |
|------|---------|
| Flutter | UI Framework |
| Firebase Auth | Authentication |
| Provider | State Management |
| Lottie | Animations |
| Spoonacular API | Recipe Data |

---

## 📂 Project Structure

```
lib/
├── main.dart
├── Provider/
│   └── recipe_provider.dart
├── screens/
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── home_screen.dart
│   └── recipe_detail_screen.dart
├── services/
│   └── auth_service.dart
└── app_theme.dart

assets/
└── animations/
    └── login.json
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.0.0`
- Dart `>=3.0.0`
- Firebase project set up

### Installation

1. **Clone the repo**
   ```bash
   git clone https://github.com/your-username/flutter-recipe-app.git
   cd flutter-recipe-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up Firebase**
    - Create a project at [console.firebase.google.com](https://console.firebase.google.com)
    - Add Android/iOS app and download `google-services.json` / `GoogleService-Info.plist`
    - Place them in the respective platform folders

4. **Add your API key**
    - Get a free key from [spoonacular.com](https://spoonacular.com/food-api)
    - Add it to your provider or `.env` file

5. **Run the app**
   ```bash
   flutter run
   ```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.0
  firebase_core: ^2.0.0
  firebase_auth: ^4.0.0
  lottie: ^3.1.0
  http: ^1.0.0
```

---

## 🎨 Theme

The app uses a single `kGreen` color constant (`#2E9E50`) across all screens and automatically adapts to the system's light/dark mode.

```dart
// Set in main.dart
MaterialApp(
  theme: lightTheme,
  darkTheme: darkTheme,
  themeMode: ThemeMode.system,
)
```

---

## 🤝 Contributing

Pull requests are welcome! For major changes, please open an issue first.

---

## 📄 License

[MIT](LICENSE)
