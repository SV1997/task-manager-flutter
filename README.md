# Task Manager App – Flutter CRUD Application Using Back4App

## Project Overview

This project is a Flutter-based Task Manager Application that uses Back4App as Backend-as-a-Service. The app allows users to register, login, create tasks, view tasks, update tasks, delete tasks, and logout securely.

## Technology Stack

- Frontend: Flutter
- Programming Language: Dart
- Backend: Back4App
- Server: Parse Server
- Database: Back4App Cloud Database
- Version Control: GitHub
- Hosting/Execution: Local device or emulator

## Features

- User registration using student email ID
- User login and session handling
- Create new tasks
- Read/view task list
- Update task title, description, and completion status
- Delete tasks
- Secure logout
- Back4App cloud database integration

## Back4App Database Design

### Class: `_User`

This class is automatically created by Back4App for user authentication.

### Class: `Task`

| Field | Type | Description |
|---|---|---|
| title | String | Stores the task title |
| description | String | Stores the task description |
| isCompleted | Boolean | Stores whether the task is completed |
| user | Pointer<_User> | Stores the task owner |

## Project Flow

1. User registers using student email ID and password.
2. User logs in using valid credentials.
3. User reaches the task dashboard.
4. User creates a task by entering title and description.
5. Task is saved in Back4App Cloud Database.
6. User can update, mark complete, or delete the task.
7. User logs out securely.

## How to Run the Project

### 1. Install Flutter dependencies

```bash
flutter pub get
```

### 2. Configure Back4App Keys

Open:

```txt
lib/back4app_config.dart
```

Replace these values with your Back4App keys:

```dart
static const String applicationId = 'PASTE_YOUR_APPLICATION_ID_HERE';
static const String clientKey = 'PASTE_YOUR_CLIENT_KEY_HERE';
static const String serverUrl = 'https://parseapi.back4app.com';
```

### 3. Run the app

```bash
flutter run
```

## Screenshots to Add

Add your screenshots inside the `screenshots` folder:

- Login screen
- Register screen
- Task list screen
- Add task screen
- Edit task screen
- Back4App `_User` class
- Back4App `Task` class

## Learning Outcomes

Through this project, I learned:

- How to integrate Flutter with Back4App.
- How to use Backend-as-a-Service instead of building a custom backend.
- How to implement authentication using Parse Server.
- How to perform CRUD operations using cloud database storage.
- How to manage app session and logout flow.
- How to organize and submit a Flutter project using GitHub.
