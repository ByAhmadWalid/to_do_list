import 'package:flutter/material.dart';
import '../models/task.dart';

enum FilterOption { all, completed, incomplete }

class TaskProvider with ChangeNotifier {
  List<Task> tasks = [];
  FilterOption filter = FilterOption.all;
  bool isDark = false;

  void addTask(String title) {
    tasks.add(Task(title: title));
    notifyListeners();
  }

  void toggleTask(int index) {
    tasks[index].isCompleted = !tasks[index].isCompleted;
    notifyListeners();
  }

  void deleteTask(int index) {
    tasks.removeAt(index);
    notifyListeners();
  }

  void clearCompleted() {
    tasks.removeWhere((task) => task.isCompleted);
    notifyListeners();
  }

  void changeFilter(FilterOption newFilter) {
    filter = newFilter;
    notifyListeners();
  }

  List<Task> get filteredTasks {
    switch (filter) {
      case FilterOption.completed:
        return tasks.where((t) => t.isCompleted).toList();
      case FilterOption.incomplete:
        return tasks.where((t) => !t.isCompleted).toList();
      default:
        return tasks;
    }
  }

  void toggleTheme() {
    isDark = !isDark;
    notifyListeners();
  }
}
