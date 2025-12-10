import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/time_entry.dart';
import '../providers/time_entry_provider.dart';

class AddTimeEntryScreen extends StatefulWidget {
  const AddTimeEntryScreen({super.key});

  @override
  State<AddTimeEntryScreen> createState() => _AddTimeEntryScreenState();
}

class _AddTimeEntryScreenState extends State<AddTimeEntryScreen> {
  final _formKey = GlobalKey<FormState>();

  String _projectId = '';
  String _taskId = '';
  int _totalMinutes = 0;
  DateTime _date = DateTime.now();
  String _notes = '';

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);
    final projects = provider.projects;
    final filteredTasks = provider.tasks
        .where((t) =>
    t.projectId ==
        (_projectId.isEmpty && projects.isNotEmpty
            ? projects.first.id
            : _projectId))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter une entrée'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Projet
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Projet'),
                value: _projectId.isEmpty && projects.isNotEmpty
                    ? projects.first.id
                    : (_projectId.isEmpty ? null : _projectId),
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
                    _projectId = value ?? '';
                    _taskId = '';
                  });
                },
                validator: (value) =>
                (value == null || value.isEmpty) ? 'Choisir un projet' : null,
              ),
              const SizedBox(height: 12),

              // Tâche
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Tâche'),
                value: _taskId.isEmpty && filteredTasks.isNotEmpty
                    ? filteredTasks.first.id
                    : (_taskId.isEmpty ? null : _taskId),
                items: filteredTasks
                    .map(
                      (t) => DropdownMenuItem(
                    value: t.id,
                    child: Text(t.name),
                  ),
                )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _taskId = value ?? '';
                  });
                },
                validator: (value) =>
                (value == null || value.isEmpty) ? 'Choisir une tâche' : null,
              ),
              const SizedBox(height: 12),

              // Durée (minutes)
              TextFormField(
                decoration:
                const InputDecoration(labelText: 'Durée totale (minutes)'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Entrer une durée';
                  }
                  final n = int.tryParse(value);
                  if (n == null || n <= 0) {
                    return 'Entrer un nombre > 0';
                  }
                  return null;
                },
                onSaved: (value) {
                  _totalMinutes = int.parse(value!);
                },
              ),
              const SizedBox(height: 12),

              // Date
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Date'),
                subtitle: Text(
                    '${_date.day}/${_date.month}/${_date.year}'),
                trailing: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _date,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setState(() {
                        _date = picked;
                      });
                    }
                  },
                ),
              ),
              const SizedBox(height: 12),

              // Notes
              TextFormField(
                decoration: const InputDecoration(labelText: 'Notes'),
                maxLines: 3,
                onSaved: (value) {
                  _notes = value ?? '';
                },
              ),
              const SizedBox(height: 20),

              // Bouton Enregistrer
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    _formKey.currentState!.save();

                    final now = DateTime.now();
                    final entry = TimeEntry(
                      id: now.microsecondsSinceEpoch.toString(),
                      projectId: _projectId.isEmpty && projects.isNotEmpty
                          ? projects.first.id
                          : _projectId,
                      taskId: _taskId.isEmpty && filteredTasks.isNotEmpty
                          ? filteredTasks.first.id
                          : _taskId,
                      totalMinutes: _totalMinutes,
                      date: _date,
                      notes: _notes,
                    );

                    provider.addEntry(entry);
                    Navigator.of(context).pop();
                  },
                  child: const Text('Enregistrer'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
