<<<<<<< HEAD
# flutter_application_1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
=======
# Todoapp-statemanagement
# To Do App 📝

A simple To Do application built with **Flutter** using **Cubit (flutter_bloc)** for state management.
---

# Features
- Add Task
- Delete Task
- Display Tasks
- Automatic UI Update using Cubit
- Mark Task as Completed
- Edit Existing Task
- Clear All Tasks
- Display "No Tasks Yet" message when the task list is empty
---

# State Management

This project uses **Cubit** from the **flutter_bloc** package.

Whenever the user performs an action such as:

- Adding a task
- Deleting a task
- Editing a task
- Completing a task
- Clearing all tasks

The Cubit emits a new state, causing the UI to rebuild automatically using `BlocBuilder`.

---

# Application Flow

1. The user enters a task in the text field.
2. The user presses the **Add** button.
3. The task is added to the task list.
4. Cubit emits a new state.
5. BlocBuilder rebuilds the UI automatically.
6. The user can:
   - Mark a task as completed.
   - Edit a task.
   - Delete a task.
   - Clear all tasks.

If there are no tasks, a message saying **"No Tasks Yet"** is displayed.

---

# Project Structure

```
lib
│
├── main.dart
├── todoscreen.dart
├── todocubit.dart
└── Todostates.dart
```

---

# Screens

### Home Screen

Contains:

- AppBar
- TextField for entering tasks
- Add button
- Task List
- Edit button
- Delete button
- Checkbox for completed tasks
- FloatingActionButton to clear all tasks

---

# Cubit Functions

The Cubit contains the following methods:

- addTask()
- deleteTask()
- toggleComplete()
- editTask()
- clearAllTasks()

---

# Technologies Used

- Flutter
- Dart
- flutter_bloc

---
>>>>>>> 19c97e52e0aba64fb7d9747cfb335718b36edb2b
