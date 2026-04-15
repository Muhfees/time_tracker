import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import '../models/time_entry.dart';
import '../models/project.dart';
import '../models/task.dart';

class TimeEntryProvider with ChangeNotifier {
  final LocalStorage _storage = LocalStorage('time_tracker_storage');

  List<TimeEntry> _entries = [];
  List<Project> _projects = [];
  List<Task> _tasks = [];
  bool _initialized = false;

  List<TimeEntry> get entries => _entries;
  List<Project> get projects => _projects;
  List<Task> get tasks => _tasks;

  Future<void> init() async {
    if (_initialized) return;
    await _storage.ready;

    // Load projects
    final projectsData = _storage.getItem('projects');
    if (projectsData != null) {
      final List<dynamic> decoded = jsonDecode(projectsData);
      _projects = decoded.map((e) => Project.fromJson(e)).toList();
    } else {
      // Default projects
      _projects = [
        Project(id: '1', name: 'Project Alpha'),
        Project(id: '2', name: 'Project Beta'),
        Project(id: '3', name: 'Project Gamma'),
      ];
      await _saveProjects();
    }

    // Load tasks
    final tasksData = _storage.getItem('tasks');
    if (tasksData != null) {
      final List<dynamic> decoded = jsonDecode(tasksData);
      _tasks = decoded.map((e) => Task.fromJson(e)).toList();
    } else {
      // Default tasks
      _tasks = [
        Task(id: '1', name: 'Task A'),
        Task(id: '2', name: 'Task B'),
        Task(id: '3', name: 'Task C'),
      ];
      await _saveTasks();
    }

    // Load time entries
    final entriesData = _storage.getItem('timeEntries');
    if (entriesData != null) {
      final List<dynamic> decoded = jsonDecode(entriesData);
      _entries = decoded.map((e) => TimeEntry.fromJson(e)).toList();
    } else {
      _entries = [];
      await _saveEntries();
    }

    _initialized = true;
    notifyListeners();
  }

  // ─── Time Entries ────────────────────────────────────────────────────────────

  void addTimeEntry(TimeEntry entry) {
    _entries.add(entry);
    _saveEntries();
    notifyListeners();
  }

  void deleteTimeEntry(String id) {
    _entries.removeWhere((entry) => entry.id == id);
    _saveEntries();
    notifyListeners();
  }

  Future<void> _saveEntries() async {
    await _storage.ready;
    _storage.setItem('timeEntries', jsonEncode(_entries.map((e) => e.toJson()).toList()));
  }

  // ─── Projects ────────────────────────────────────────────────────────────────

  void addProject(Project project) {
    _projects.add(project);
    _saveProjects();
    notifyListeners();
  }

  void deleteProject(String id) {
    _projects.removeWhere((p) => p.id == id);
    _saveProjects();
    notifyListeners();
  }

  Future<void> _saveProjects() async {
    await _storage.ready;
    _storage.setItem('projects', jsonEncode(_projects.map((p) => p.toJson()).toList()));
  }

  // ─── Tasks ───────────────────────────────────────────────────────────────────

  void addTask(Task task) {
    _tasks.add(task);
    _saveTasks();
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _saveTasks();
    notifyListeners();
  }

  Future<void> _saveTasks() async {
    await _storage.ready;
    _storage.setItem('tasks', jsonEncode(_tasks.map((t) => t.toJson()).toList()));
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────────

  String getProjectName(String projectId) {
    final project = _projects.firstWhere(
      (p) => p.id == projectId,
      orElse: () => Project(id: '', name: 'Unknown'),
    );
    return project.name;
  }

  String getTaskName(String taskId) {
    final task = _tasks.firstWhere(
      (t) => t.id == taskId,
      orElse: () => Task(id: '', name: 'Unknown'),
    );
    return task.name;
  }

  Map<String, List<TimeEntry>> getEntriesGroupedByProject() {
    final Map<String, List<TimeEntry>> grouped = {};
    for (final entry in _entries) {
      final projectName = getProjectName(entry.projectId);
      grouped.putIfAbsent(projectName, () => []).add(entry);
    }
    return grouped;
  }
}
