# Northstar Identity — Enterprise Authentication UI

A responsive Flutter and Dart demonstration of a corporate sign-in and account registration experience. It uses Material 3, reusable authentication widgets, client-side form validation, and adaptive desktop and mobile layouts.

## Technologies
- Flutter and Dart
- Material 3 widgets and theme
- Native Navigator route navigation

## Features
- Sign in with corporate email and password
- Account creation with names, company, email, password, and confirmation
- Email and required-field validation
- Password visibility controls and strength feedback
- Terms acceptance and remember-me controls
- SSO demonstration button with explicit demo feedback
- Responsive split-screen desktop layout and compact mobile layout
- Loading states; submissions are demonstrations and do not authenticate or create accounts

## Requirements
Install the Flutter SDK and ensure flutter and dart are available on your PATH. Flutter supports Android, iOS, desktop, and web targets when their platform toolchains are installed.

## Run
    flutter pub get
    flutter run -d chrome

Choose another configured device with flutter devices and pass its id to flutter run -d <device-id>.

## Project structure
    lib/
      app.dart
      main.dart
      core/theme/app_theme.dart
      features/authentication/
        screens/login_screen.dart
        screens/signup_screen.dart
        validators/auth_validators.dart
        widgets/auth_widgets.dart
    screenshots/
    README.md

## Application screenshots
Screenshots are not included yet. They must be captured from a running Flutter app; no screenshots have been fabricated.
