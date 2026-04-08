# FCM Notifications

A Flutter app that receives push notifications
using Firebase Cloud Messaging (FCM).

## Features
- Request notification permission
- Display FCM device token on screen
- Copy token to clipboard
- Receive notifications when app is open (foreground)
- Show popup dialog when notification arrives
- Display received notifications in a list
- Receive notifications in background (notification bar)

## Dependencies
- firebase_core: ^3.6.0
- firebase_messaging: ^15.1.3
- flutter_local_notifications: ^17.2.2

## Setup
1. Create a Firebase project at console.firebase.google.com
2. Run: flutterfire configure
3. Run: flutter pub get
4. Run: flutter run (on a real Android device)

## How to Test
1. Open the app on your Android phone
2. Copy the FCM token shown on screen
3. Go to Firebase Console → Messaging
4. Create a new message and send it to the device token
5. Observe the notification appear in the app

## Screenshots

### App Home Screen
![Home](screenshots/1_home_screen.png)

### Notification Received
![Notification](screenshots/2_notification_received.png)

### Popup Dialog
![Popup](screenshots/3_popup_dialog.png)

### Background Notification
![Background](screenshots/4_background_notification.png)

### Firebase Console
![Firebase](screenshots/5_firebase_console.png)

## Project Structure
lib/
├── main.dart
├── firebase_options.dart (auto-generated)
├── services/
│   └── notification_service.dart
└── screens/
    └── home_screen.dart