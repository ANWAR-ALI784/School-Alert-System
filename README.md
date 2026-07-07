# College Alert App

A Flutter application that helps college students stay updated with campus events in real time.

## Overview
College Alert App solves a simple but common problem — students missing important campus events because announcements get lost in group chats or notice boards. This app centralizes event updates and pushes instant notifications, so nothing gets missed.

## Features
- 🔔 Real-time event notifications via Flutter Local Notifications
- 🗂️ Event categorization and date-based filtering
- 🚫 Duplicate-event prevention — no repeated alerts for the same event
- ☁️ Cloud-based event storage using Firebase Firestore
- 🎨 Clean, responsive UI for quick scanning of upcoming events

## Tech Stack
- **Framework:** Flutter (Dart)
- **Backend/Storage:** Firebase Firestore
- **Notifications:** Flutter Local Notifications

## How It Works
1. Event organizers/admins add events to Firestore.
2. The app listens for new event entries in real time.
3. Students receive an instant local notification when a new event is posted.
4. Duplicate-check logic ensures the same event never triggers multiple alerts.

## Getting Started
```bash
git clone <your-repo-url>
cd college-alert-app
flutter pub get
flutter run
```

## Author
**Anwar Ali**
Flutter Developer | [GitHub](https://github.com/ANWAR-ALI784) | [LinkedIn](https://www.linkedin.com/in/anwar-ali-flutterdev)


## Author
**Anwar Ali**
Flutter Developer | [GitHub](https://github.com/ANWAR-ALI784) | [LinkedIn](https://www.linkedin.com/in/anwar-ali-flutterdev)
