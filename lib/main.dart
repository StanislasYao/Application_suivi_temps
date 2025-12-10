// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/time_entry_provider.dart';
import 'screens/time_tracking_home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final provider = TimeEntryProvider();
  // Chargement des données avant de lancer l'app (important pour la persistance)
  await provider.loadFromStorage();

  runApp(MyApp(initialProvider: provider));
}

class MyApp extends StatelessWidget {
  final TimeEntryProvider initialProvider;
  const MyApp({super.key, required this.initialProvider});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: initialProvider,
      child: MaterialApp(
        title: 'Application Suivi Temps',
        // 🌟 STYLE : Définition du thème
        theme: ThemeData(
          // La couleur principale est Teal, proche de votre Vert Canard
          primarySwatch: Colors.teal,
          // Rendre l'AppBar cohérente (fond et texte)
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white, // Couleur du texte/icônes
          ),
          useMaterial3: false, // Utilisation de Material 2 pour le style classique
        ),
        home: const TimeTrackingHomeScreen(),
      ),
    );
  }
}