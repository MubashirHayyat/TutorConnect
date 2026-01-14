# Flutter Code Instructions

This project contains the Flutter source code for the "TutorConnect" alpha application.

## 📂 Folder Structure
The code follows a feature-based Clean Architecture:

```
lib/
 ├── core/              # Shared logic (Theme, Constants)
 ├── features/          # Feature modules
 │    ├── auth/         # Login & Splash
 │    ├── student/      # Student Home & Search
 │    ├── tutor/        # Tutor Details & Teacher Dashboard
 │    ├── chat/         # Messaging & Custom Offers
 │    └── ...           # Other feature folders
 └── main.dart          # App Entry & Routing
```

## 🚀 How to Run
Since this is a web environment, you cannot run Flutter code directly here.
To run this app:

1.  **Install Flutter**: Ensure you have the Flutter SDK installed on your machine.
2.  **Create a New Project**: Run `flutter create tutor_connect`.
3.  **Add Dependencies**: Add the following to your `pubspec.yaml`:
    ```yaml
    dependencies:
      flutter:
        sdk: flutter
      flutter_riverpod: ^2.4.9
      go_router: ^12.1.0
    ```
4.  **Copy Code**:
    - Delete the `lib/` folder in your new project.
    - Copy the `lib/` folder from this environment into your project.
5.  **Run**: `flutter run`

## 🖼️ Branding Assets
The following AI-generated branding assets are included in `assets/branding/`:
- `logo.png`: Modern, minimal logo for the app.
- `splash.png`: Illustrative splash screen.
- `hero.png`: Premium hero image for marketing.

To use these in Flutter, add them to your `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/branding/
```

## 📱 Features Implemented (Alpha UI)
- **Splash Screen**: Branded entry point.
- **Login**: Role selection (Student/Teacher).
- **Student Home**: Tutor discovery grid with mock location.
- **Tutor Details**: Profile view with subjects and bio.
- **Chat**: Messaging interface with **Custom Offer** bubble.
- **Teacher Dashboard**: Wallet balance and quick actions.

## ⚠️ Note on Data
This alpha version uses **mock data** directly in the UI widgets for demonstration purposes. In a real production app, you would implement the `domain` and `data` layers (Repositories) to fetch this data from a backend API.
