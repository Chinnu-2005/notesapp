# Flutter Notes App with Appwrite

A complete notes and todos app built with Flutter and Appwrite backend.

## Features

- 📝 Create, edit, and delete notes
- ✅ Add and manage todos
- 🔐 User authentication (sign up/login)
- 🎨 Clean yellow/cream theme UI
- 📱 Cross-platform (Web, Android, iOS, Desktop)
- ☁️ Cloud storage with Appwrite

## Screenshots

*Add screenshots of your app here*

## Setup

### 1. Clone Repository
```bash
git clone <your-repo-url>
cd NotesApp
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Configure Appwrite

1. Create an Appwrite project at [cloud.appwrite.io](https://cloud.appwrite.io)
2. Update `lib/config/environment.dart` with your credentials:
   ```dart
   class Environment {
     static const String appwriteProjectId = 'your-project-id';
     static const String appwriteProjectName = 'Your Project Name';
     static const String appwritePublicEndpoint = 'https://your-endpoint/v1';
   }
   ```

### 4. Setup Database

1. Create a database in your Appwrite console
2. Create two collections:
   - **notes**: attributes `title` (string), `content` (string), `userId` (string)
   - **todos**: attributes `task` (string), `isDone` (boolean), `userId` (string)
3. Set permissions for both collections to `users` for Create, Read, Update, Delete

### 5. Add Platforms

In your Appwrite console, add platforms:
- **Android**: Package name `io.appwrite.flutter`
- **Web**: Hostname `localhost`
- **Windows**: Package name `io.appwrite.flutter`

### 6. Run the App

```bash
# Web
flutter run -d chrome

# Android
flutter run -d android

# Windows
flutter run -d windows
```

## Tech Stack

- **Frontend**: Flutter
- **Backend**: Appwrite
- **State Management**: Provider
- **Authentication**: Appwrite Auth
- **Database**: Appwrite Database

## Project Structure

```
lib/
├── config/
│   └── environment.dart
├── models/
│   ├── note_model.dart
│   └── todo_model.dart
├── providers/
│   ├── auth_provider.dart
│   └── data_provider.dart
├── screens/
│   ├── tabs/
│   │   ├── notes_tab.dart
│   │   └── todos_tab.dart
│   ├── auth_wrapper.dart
│   ├── create_note_screen.dart
│   ├── home_screen.dart
│   ├── login_screen.dart
│   └── register_screen.dart
├── services/
│   ├── appwrite_client.dart
│   ├── auth_service.dart
│   └── database_service.dart
└── main.dart
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.