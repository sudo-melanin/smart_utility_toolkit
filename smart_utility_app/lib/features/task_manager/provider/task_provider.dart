import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  static const String _boxName = 'task_box';
  static const String _tasksKey = 'tasks';

  final List<Task> _tasks = [];
  bool _isLoaded = false;

  List<Task> get tasks => List.unmodifiable(_tasks);
  bool get hasTasks => _tasks.isNotEmpty;
  bool get isLoaded => _isLoaded;

  Future<void> init() async {
    if (!Hive.isBoxOpen(_boxName)) {
      await Hive.openBox(_boxName);
    }

    await loadTasks();
  }

  Future<void> loadTasks() async {
    final box = Hive.box(_boxName);
    final rawTasks = box.get(_tasksKey, defaultValue: <dynamic>[]) as List<dynamic>;

    _tasks
      ..clear()
      ..addAll(
        rawTasks.map(
          (item) => Task.fromMap(Map<dynamic, dynamic>.from(item as Map)),
        ),
      );

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> addTask({
    required String title,
    String description = '',
    required String id,
    required DateTime createdAt,
  }) async {
    final trimmedTitle = title.trim();
    final trimmedDescription = description.trim();

    if (trimmedTitle.isEmpty) return;

    final task = Task(
      id: id,
      title: trimmedTitle,
      description: trimmedDescription,
      createdAt: createdAt,
    );

    _tasks.insert(0, task);
    await _saveTasks();
    notifyListeners();
  }

  Future<void> toggleTask(String id) async {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;

    final currentTask = _tasks[index];
    _tasks[index] = currentTask.copyWith(
      isCompleted: !currentTask.isCompleted,
    );

    await _saveTasks();
    notifyListeners();
  }

  Future<void> editTask({
    required String id,
    required String title,
    String? description,
  }) async {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index == -1) return;

    final trimmedTitle = title.trim();
    final trimmedDescription = description?.trim();

    if (trimmedTitle.isEmpty) return;

    final currentTask = _tasks[index];
    _tasks[index] = currentTask.copyWith(
      title: trimmedTitle,
      description: trimmedDescription ?? currentTask.description,
    );

    await _saveTasks();
    notifyListeners();
  }

  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((task) => task.id == id);
    await _saveTasks();
    notifyListeners();
  }

  Future<void> _saveTasks() async {
    final box = Hive.box(_boxName);
    final data = _tasks.map((task) => task.toMap()).toList();
    await box.put(_tasksKey, data);
  }
}