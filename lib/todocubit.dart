import 'Todostates.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Cubit responsible for managing all todo operations
class Todocubit extends Cubit<Todostate> {
  // Initial state of the application
  Todocubit() : super(Todointail());

  // List to store task titles
  List<String> tasks = [];

  // List to store completion status for each task
  List<bool> completed = [];

  // Add a new task
  void addTask(String title) {
    tasks.add(title);
    completed.add(false);
    emit(Todoupdate());
  }

  // Delete a task by its index
  void deleteTask(int index) {
    tasks.removeAt(index);
    completed.removeAt(index);
    emit(Todoupdate());
  }

  // Mark a task as completed or not completed
  void toggleComplete(int index) {
    completed[index] = !completed[index];
    emit(Todoupdate());
  }

  // Edit the title of an existing task
  void editTask(int index, String newTitle) {
    tasks[index] = newTitle;
    emit(Todoupdate());
  }

  // Remove all tasks from the list
  void clearAllTasks() {
    tasks.clear();
    completed.clear();
    emit(Todoupdate());
  }
}