// lib/screens/time_tracking_home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/time_entry_provider.dart';
import 'add_time_entry_screen.dart';
import 'project_task_management_screen.dart';

class TimeTrackingHomeScreen extends StatefulWidget {
  const TimeTrackingHomeScreen({super.key});

  @override
  State<TimeTrackingHomeScreen> createState() => _TimeTrackingHomeScreenState();
}

class _TimeTrackingHomeScreenState extends State<TimeTrackingHomeScreen>
    with SingleTickerProviderStateMixin {

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TimeEntryProvider>(context);
    final entries = provider.entries;
    final grouped = provider.entriesGroupedByProject();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('MENU'),
          // Utilise le Drawer icon par défaut de Scaffold si 'leading' est laissé null
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Color.fromRGBO(255, 255, 255, 0.7),
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'All Entries'),
              Tab(text: 'Grouped by Projects'),
            ],
          ),
          actions: const [
            // Pas d'actions ici, tout est dans le Drawer
          ],
        ),
        // 🌟 STYLE : Implémentation du Drawer (Menu latéral)
        drawer: Drawer(
          child: Container(
            color: Colors.white, // Fond du tiroir
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                // Header (Vert Canard)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16.0),
                  color: Colors.teal.shade700,
                  child: const Text(
                    'Menu',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32, // Taille du texte comme dans l'image
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                // Élément 1 : Projets
                ListTile(
                  leading: const Icon(Icons.folder, color: Colors.black), // Icône noire selon le design
                  title: const Text('Projects', style: TextStyle(color: Colors.black, fontSize: 18)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const ProjectTaskManagementScreen(),
                      ),
                    );
                  },
                ),
                // Élément 2 : Tâches
                ListTile(
                  leading: const Icon(Icons.assignment, color: Colors.black), // Icône noire
                  title: const Text('Tasks', style: TextStyle(color: Colors.black, fontSize: 18)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const ProjectTaskManagementScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        // ... (TabBarView inchangé)
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const AddTimeEntryScreen(),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}