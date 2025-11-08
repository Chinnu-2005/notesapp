# Appwrite Database Setup Instructions

Before running the app, you need to create the database and collections in your Appwrite console.

## 1. Create Database
1. Go to your Appwrite console: https://nyc.cloud.appwrite.io/console
2. Navigate to "Databases"
3. Create a new database with ID: `notes_db`

## 2. Create Collections

### Notes Collection
1. Create a collection with ID: `notes`
2. Add the following attributes:
   - `title` (String, required)
   - `content` (String, required)  
   - `userId` (String, required)

### Todos Collection
1. Create a collection with ID: `todos`
2. Add the following attributes:
   - `task` (String, required)
   - `isDone` (Boolean, required, default: false)
   - `userId` (String, required)

## 3. Set Permissions
For both collections, set the following permissions:
- Create: Users
- Read: Users  
- Update: Users
- Delete: Users

## 4. Run the App
```bash
flutter run
```

The app will now work with user authentication and data persistence!