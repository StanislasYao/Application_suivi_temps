import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:localstorage/localstorage.dart';


import '../models/project.dart';
import '../models/task.dart';
import '../models/time_entry.dart';

class TimeEntryProvider extends ChangeNotifier {
  final LocalStorage _storage = LocalStorage('time_tracker_storage.json');

  final List<Project> _projects = [];
  final List<Task> _tasks = [];
  final List<TimeEntry> _entries = [];

  List<Project> get projects => List.unmodifiable(_projects);
  List<Task> get tasks => List.unmodifiable(_tasks);
  List<TimeEntry> get entries => List.unmodifiable(_entries);

  // ----------------- Gestion des entrées -----------------

  void addEntry(TimeEntry entry) {
    _entries.add(entry);
    _saveToStorage();
    notifyListeners();
  }

  void removeEntry(String id) {
    _entries.removeWhere((e) => e.id == id);
    _saveToStorage();
    notifyListeners();
  }

  // Regrouper par projet (pour l’onglet "Grouped by Projects")
  Map<Project, List<TimeEntry>> entriesGroupedByProject() {
    final Map<Project, List<TimeEntry>> result = {};
    for (final entry in _entries) {
      final project =
      _projects.firstWhere((p) => p.id == entry.projectId, orElse: () => Project(id: entry.projectId, name: entry.projectId));
      result.putIfAbsent(project, () => []);
      result[project]!.add(entry);
    }
    return result;
  }

  // ----------------- Gestion des projets / tâches -----------------

  void addProject(Project project) {
    _projects.add(project);
    _saveToStorage();
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    _saveToStorage();
    notifyListeners();
  }

  void removeProject(String id) {
    _projects.removeWhere((p) => p.id == id);
    _tasks.removeWhere((t) => t.projectId == id);
    _entries.removeWhere((e) => e.projectId == id);
    _saveToStorage();
    notifyListeners();
  }

  void removeTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _entries.removeWhere((e) => e.taskId == id);
    _saveToStorage();
    notifyListeners();
  }

  // ----------------- Stockage local -----------------

  Future<void> loadFromStorage() async {
    await _storage.ready;
    final String? raw = _storage.getItem('data');
    if (raw == null) return;

    final Map<String, dynamic> data = jsonDecode(raw);

    _projects
      ..clear()
      ..addAll((data['projects'] as List<dynamic>).map(
            (e) => Project.fromJson(e as Map<String, dynamic>),
      ));

    _tasks
      ..clear()
      ..addAll((data['tasks'] as List<dynamic>).map(
            (e) => Task.fromJson(e as Map<String, dynamic>),
      ));

    _entries
      ..clear()
      ..addAll((data['entries'] as List<dynamic>).map(
            (e) => TimeEntry.fromJson(e as Map<String, dynamic>),
      ));

    notifyListeners();
  }

  void _saveToStorage() {
    final data = {
      'projects': _projects.map((p) => p.toJson()).toList(),
      'tasks': _tasks.map((t) => t.toJson()).toList(),
      'entries': _entries.map((e) => e.toJson()).toList(),
    };
    _storage.setItem('data', jsonEncode(data));
  }
}
