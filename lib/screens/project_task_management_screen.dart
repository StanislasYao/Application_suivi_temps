import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/project.dart';
import '../models/task.dart';
import '../providers/time_entry_provider.dart';

class ProjectTaskManagementScreen extends StatefulWidget {
  const ProjectTaskManagementScreen({super.key});

  @override
  State<ProjectTaskManagementScreen> createState() =>
      _ProjectTaskManagementScreenState();
}

class _ProjectTaskManagementScreenState
    extends State<ProjectTaskManagementScreen> {
  final _projectController = TextEditingController();
  final _taskController = TextEditingController();
  String? _selectedProjectIdForTask;

  @override
  void dispose() {
    _projectController.dispose();
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);
    final projects = provider.projects;
    final tasks = provider.tasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Projets & Tâches'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Projets',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...projects.map((p) {
            return ListTile(
              title: Text(p.name),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  provider.removeProject(p.id);
                },
              ),
            );
          }).toList(),
          TextField(
            controller: _projectController,
            decoration: InputDecoration(
              labelText: 'Nouveau projet',
              suffixIcon: IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  if (_projectController.text.trim().isEmpty) return;
                  final id = DateTime.now().microsecondsSinceEpoch.toString();
                  provider.addProject(
                    Project(id: id, name: _projectController.text.trim()),
                  );
                  _projectController.clear();
                },
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Tâches',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...tasks.map((t) {
            final project =
            projects.firstWhere((p) => p.id == t.projectId, orElse: () {
              return Project(id: t.projectId, name: t.projectId);
            });
            return ListTile(
              title: Text(t.name),
              subtitle: Text('Projet : ${project.name}'),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  provider.removeTask(t.id);
                },
              ),
            );
          }).toList(),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Projet pour la tâche'),
            value: _selectedProjectIdForTask,
            items: projects
                .map(
                  (p) => DropdownMenuItem(
                value: p.id,
                child: Text(p.name),
              ),
            )
                .toList(),
            onChanged: (value) {
              setState(() {
                _selectedProjectIdForTask = value;
              });
            },
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _taskController,
            decoration: InputDecoration(
              labelText: 'Nouvelle tâche',
              suffixIcon: IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  if (_taskController.text.trim().isEmpty ||
                      _selectedProjectIdForTask == null) {
                    return;
                  }
                  final id = DateTime.now().microsecondsSinceEpoch.toString();
                  provider.addTask(
                    Task(
                      id: id,
                      projectId: _selectedProjectIdForTask!,
                      name: _taskController.text.trim(),
                    ),
                  );
                  _taskController.clear();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
